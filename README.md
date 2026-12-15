# Using MATLAB with Python — Practical Step-by-Step Demo

A clean, beginner-friendly walkthrough showing how to link Python to MATLAB, call built-in and third-party Python libraries (`numpy`, `cv2`, `CoolProp`), exchange data types cleanly, and run existing `.py` scripts or functions directly inside MATLAB **without rewriting your Python code**.

---

## Why Combine MATLAB and Python?

You don't have to choose one ecosystem over the other:
- Use **MATLAB** for interactive Live Scripts, rapid visualization, engineering workflows, and Simulink/app integration.
- Use **Python** for open-source scientific libraries (`NumPy`, `OpenCV`, `CoolProp`), AI/ML models, or existing scripts written by colleagues.

---

## Prerequisites

- **MATLAB:** R2022a or newer recommended (tested on **MATLAB R2026a**; uses **Base MATLAB only** — no extra MATLAB toolboxes or Add-Ons required).
- **Python:** 64-bit Python 3.9–3.12 (tested on **Python 3.11**).

---

## Quick Setup

1. **Clone this repository:**
   ```bash
   git clone https://github.com/dogukankilinc/matlab-with-python-demo.git
   cd matlab-with-python-demo
   ```

2. **Install the required Python packages:**
   ```bash
   pip install -r requirements.txt
   ```

3. **Link Python in MATLAB (only needed once if MATLAB doesn't detect your preferred Python):**
   ```matlab
   pyenv("Version", "C:\Path\To\Your\python.exe")
   ```

4. **Open and run the Live Script:**
   Open `matlab_with_python_demo.mlx` in MATLAB (or run `matlab_with_python_demo.m` section by section).

---

## Repository Contents

| File | Description |
| :--- | :--- |
| [`matlab_with_python_demo.mlx`](matlab_with_python_demo.mlx) | Interactive MATLAB Live Script containing all 8 steps with outputs and inline comments. |
| [`matlab_with_python_demo.m`](matlab_with_python_demo.m) | Plain-text MATLAB script equivalent (easy to diff and read on GitHub). |
| [`sample_algorithm.py`](sample_algorithm.py) | Standalone Python script/module executed untouched from MATLAB via `pyrunfile` and `py.`. |
| [`requirements.txt`](requirements.txt) | Python dependencies (`numpy`, `opencv-python`, `CoolProp`). |
| [`assets/`](assets/) | Sample output figures exported directly from MATLAB. |

---

## What the Demo Covers (8 Steps)

1. **Configure Python (`pyenv`):** Inspect or set the Python executable linked to MATLAB.
2. **Call Standard Libraries (`py.<module>`):** Call `py.math.sqrt` and `py.datetime.date.today` directly.
3. **Import Third-Party Packages:** Bind modules cleanly with `np = py.importlib.import_module("numpy")` and `cv2 = py.importlib.import_module("cv2")`.
4. **Data Type Conversion & NumPy:** Convert `py.list` → `string`, pass integers with `int32(...)`, compute `np.sin`, convert `numpy.ndarray` → `double`, and plot in MATLAB.
5. **Image Processing with OpenCV (`cv2`):** Pass `peppers.png` directly to `cv2.cvtColor` and `cv2.Canny`, then display side-by-side in Base MATLAB.
6. **Engineering Library Example (`CoolProp`):** Query water density (`py.CoolProp.CoolProp.PropsSI`) across 280–370 K at 1 atm and plot the curve.
7. **Inline Python Snippets (`pyrun`):** Run short multi-line Python snippets inside MATLAB and return variables back.
8. **Run Existing `.py` Files Untouched:**
   - **As a script (`pyrunfile`):** Run `sample_algorithm.py` with its default data or pass MATLAB variables directly into it.
   - **As a module (`py.`):** Call `py.sample_algorithm.compute_stats(...)` and convert the returned Python `dict` to a MATLAB `struct`.

---

## Preview Outputs

### 1. NumPy Computation + MATLAB Plotting
![NumPy Sine Wave plotted in MATLAB](assets/numpy_sine.png)

### 2. OpenCV Canny Edge Detection inside MATLAB
![Original Image vs OpenCV Canny Edge Detection](assets/opencv_edges.png)

### 3. CoolProp Water Density Sweep in MATLAB
![Water Density vs Temperature using CoolProp and MATLAB](assets/coolprop_density.png)

---

## Quick-Reference Cheat Sheet

| Use Case | MATLAB Syntax | When to Use |
| :--- | :--- | :--- |
| Check / set Python path | `pyenv` / `pyenv("Version", path)` | At startup, before calling any Python code |
| Call a Python function | `py.math.sqrt(25)` | Direct one-off calls to installed modules |
| Alias a Python package | `np = py.importlib.import_module("numpy")` | Cleaner syntax when calling a package repeatedly |
| Run inline Python code | `res = pyrun(code, "varName")` | Quick 2–5 line snippets without creating a `.py` file |
| Run an existing `.py` script | `out = pyrunfile("file.py", "var", x = val)` | Execute existing `.py` scripts end-to-end with optional inputs |
| Call a `.py` module function | `out = py.my_module.my_func(arg)` | Reuse functions inside existing `.py` files |

---

## Common Pitfalls & Tips

- **Pass integers explicitly with `int32(...)`:** MATLAB numeric literals default to `double`, whereas functions like `np.linspace(0, 2*pi, int32(50))` require an integer count.
- **Never assign `py.<something> = ...` in MATLAB:** Doing `py.sys.dont_write_bytecode = true` creates a local MATLAB `struct` named `py` that shadows Python's `py` package! Instead, set Python module attributes via `pyrun("import sys; sys.dont_write_bytecode = True")`.
- **Direct calls for `nanobind` libraries (e.g., CoolProp >= 6.6 / 8.x):** Calling `py.CoolProp.CoolProp.PropsSI(...)` directly works reliably, whereas aliasing `cp = py.importlib.import_module("CoolProp.CoolProp"); cp.PropsSI(...)` can raise `Cannot find class 'py.nanobind.nb_func'`.
- **Reload modified `.py` files without restarting MATLAB:** Use `py.importlib.reload(py.importlib.import_module("sample_algorithm"))`.
