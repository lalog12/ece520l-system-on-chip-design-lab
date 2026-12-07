"""Integer reference for the exact Q1.15 hardware arithmetic."""
from pathlib import Path
import json

ROOT = Path(__file__).resolve().parents[1]
SCALE = 1 << 15


def coefficients():
    return json.loads((ROOT / 'data/design.json').read_text())['coefficients_q15']


def round_saturate(acc):
    """Nearest integer, ties away from zero, then signed 16-bit saturation."""
    magnitude = (abs(int(acc)) + (1 << 14)) // SCALE
    value = -magnitude if acc < 0 else magnitude
    return max(-32768, min(32767, value))


def filter_samples(samples, coeffs=None):
    coeffs = coefficients() if coeffs is None else coeffs
    history = [0] * len(coeffs)
    result = []
    for sample in samples:
        sample = int(sample)
        if not -32768 <= sample <= 32767:
            raise ValueError('Input sample exceeds signed 16-bit range')
        history = [sample] + history[:-1]
        acc = sum(c * x for c, x in zip(coeffs, history))
        result.append(round_saturate(acc))
    return result
