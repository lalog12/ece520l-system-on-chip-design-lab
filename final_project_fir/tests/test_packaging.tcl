# Exercise the actual packaging script with an IPX object-model test double.
# This regression does not run Vivado or validate vendor command availability.
# Usage: tclsh tests/test_packaging.tcl ?path/to/package_ip.tcl?
namespace eval mock {
    variable objects [dict create]
    variable serial 0
    variable inferred_maps {}
    variable core {}
}
proc mock::new {kind name {parent {}}} {
    variable objects
    variable serial
    set id o[incr serial]
    dict set objects $id [dict create kind $kind name $name parent $parent]
    return $id
}
proc mock::select {kind parent} {
    variable objects
    set found {}
    dict for {id properties} $objects {
        if {[dict get $properties kind] eq $kind && [dict get $properties parent] eq $parent} {
            lappend found $id
        }
    }
    return $found
}
proc mock::remove {kind name parent} {
    variable objects
    foreach id [mock::select $kind $parent] {
        if {[dict get $objects $id name] eq $name} {dict unset objects $id}
    }
}
proc mock::property {id key} {
    variable objects
    set key [string tolower $key]
    if {![dict exists $objects $id $key]} {return {}}
    return [dict get $objects $id $key]
}
proc get_property {key id} {return [mock::property $id $key]}
proc set_property {key value id} {
    if {![dict exists $::mock::objects $id kind]} {return}
    dict set ::mock::objects $id [string tolower $key] $value
}
proc current_project {} {return project}
proc current_fileset {} {return sources}
foreach name {create_project add_files update_compile_order close_project} {
    proc $name {args} {}
}
namespace eval ipx {}
proc ipx::package_project {args} {
    set ::mock::core [mock::new core fir_axi]
    mock::new bus s_axi $::mock::core
    foreach name $::mock::inferred_maps {mock::new map $name $::mock::core}
}
proc ipx::current_core {} {return $::mock::core}
proc ipx::get_bus_interfaces {args} {return [mock::select bus [lindex $args end]]}
proc ipx::get_memory_maps {args} {return [mock::select map [lindex $args end]]}
proc ipx::remove_bus_interface {name core} {mock::remove bus $name $core}
proc ipx::remove_memory_map {name core} {mock::remove map $name $core}
foreach {command kind} {
    add_bus_interface bus add_memory_map map add_address_block block
    add_register register add_port_map port_map add_bus_parameter parameter
} {
    proc ipx::$command {name parent} [format {return [mock::new %s $name $parent]} $kind]
}
foreach name {create_xgui_files update_checksums save_core} {
    proc ipx::$name {args} {}
}
proc mock::require {condition message} {
    if {![uplevel 1 [list expr $condition]]} {error $message}
}
proc ipx::check_integrity {core} {
    set maps [mock::select map $core]
    set names {}
    foreach map $maps {lappend names [string tolower [get_property NAME $map]]}
    mock::require {[llength $names] == [llength [lsort -unique $names]]} {Duplicate memory map}
    mock::require {[llength $maps] == 1 && $names eq {s_axi}} {Orphaned or missing memory map}
    set map [lindex $maps 0]
    set blocks [mock::select block $map]
    mock::require {[llength $blocks] == 1} {Expected one address block}
    set block [lindex $blocks 0]
    mock::require {[get_property range $block] == 4096} {Incorrect aperture}
    mock::require {[get_property width $block] == 32} {Incorrect data width}
    set actual {}
    foreach reg [mock::select register $block] {
        lappend actual [get_property NAME $reg] [get_property address_offset $reg] [get_property access $reg]
        mock::require {[get_property size $reg] == 32} {Incorrect register width}
    }
    set expected {CONTROL 0 read-write STATUS 4 read-only INPUT_DATA 8 write-only OUTPUT_DATA 12 read-only SAMPLE_COUNT 16 read-only MAC_CYCLES 20 read-only ID 24 read-only}
    mock::require {$actual eq $expected} {Register map changed}
    set bus_names {}
    foreach bus [mock::select bus $core] {
        set name [get_property NAME $bus]
        lappend bus_names $name
        if {$name eq {S_AXI}} {
            mock::require {[get_property slave_memory_map_ref $bus] eq {S_AXI}} {Missing map reference}
            mock::require {[get_property interface_mode $bus] eq {slave}} {Incorrect AXI direction}
            mock::require {[llength [mock::select port_map $bus]] == 19} {Missing AXI port maps}
        }
        if {$name eq {s_axi_aclk}} {
            set parameters [dict create]
            foreach p [mock::select parameter $bus] {
                dict set parameters [get_property NAME $p] [get_property value $p]
            }
            mock::require {[dict exists $parameters FREQ_HZ] && [dict get $parameters FREQ_HZ] == 100000000} {Clock frequency metadata missing}
            mock::require {[dict get $parameters ASSOCIATED_BUSIF] eq {S_AXI}} {Clock association missing}
            mock::require {[dict get $parameters ASSOCIATED_RESET] eq {s_axi_aresetn}} {Reset association missing}
        }
    }
    mock::require {[lsort $bus_names] eq [lsort {S_AXI s_axi_aclk s_axi_aresetn}]} {Unexpected interface set}
}
set project_root [file normalize [file join [file dirname [info script]] ..]]
set packaging_script [file join $project_root vivado package_ip.tcl]
if {$argc == 1} {set packaging_script [file normalize [lindex $argv 0]]}
foreach inferred {{s_axi} {S_AXI} {s_axi legacy_data} {}} {
    set ::mock::objects [dict create]
    set ::mock::serial 0
    set ::mock::inferred_maps $inferred
    set root $project_root
    set build_dir [file join $root build regression_not_created]
    source $packaging_script
    puts "PASS: packaging metadata with inferred maps: [list $inferred]"
}
puts {PASS: 4 Tcl metadata regressions; mock IPX only, not a Vivado build}
