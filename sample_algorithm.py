"""Example Python module designed to be called directly from MATLAB."""


def compute_stats(numbers):
    """Return mean, min, and max for a sequence of numeric values."""
    values = [float(x) for x in numbers]
    return {
        "mean": sum(values) / len(values),
        "min": min(values),
        "max": max(values),
    }


# Runs when executed directly as a script (for example, via MATLAB's pyrunfile).
# Uses default sample values if MATLAB does not pass a `data` variable.
if "data" not in globals():
    data = [12, 18, 25, 30, 45]

result = compute_stats(data)
mean_value = result["mean"]
