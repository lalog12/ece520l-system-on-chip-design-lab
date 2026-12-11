.PHONY: test plots hardware
PYTHON ?= python3
test:
	$(PYTHON) python/verify.py
plots:
	$(PYTHON) python/plot_results.py results/rtl_capture.csv
hardware:
	vivado -mode batch -source vivado/build.tcl
