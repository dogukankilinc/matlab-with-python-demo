%% Using MATLAB with Python — Step-by-Step Practical Demo
% This Live Script demonstrates how to connect MATLAB to a Python environment,
% call built-in and third-party Python libraries, convert data types cleanly
% between both languages, and run existing `.py` files without modifying them.

%% Step 1: Check and Configure the Python Environment (pyenv)
% Display the Python environment currently linked to MATLAB.
pyenv

% Note: To select a different Python installation or virtual environment
% (venv / conda), run the command below ONCE before calling any Python code:
%   pyenv("Version", "C:\Python311\python.exe")

%% Step 2: Call Built-in Python Standard Libraries
% Access any standard Python module directly using the `py.` prefix:
% `py.<module_name>.<function_name>`

% Compute a square root using Python's `math` module:
sqrtResult = py.math.sqrt(25);
disp(sqrtResult);

% Retrieve today's date using Python's `datetime` module:
today_py = py.datetime.date.today();     % Returns a Python date object
today_ml = string(today_py.isoformat()); % Convert ISO string to MATLAB string
fprintf("Date from Python: %s\n", today_ml);

%% Step 3: Import External Python Packages as Variables
% `py.importlib.import_module` is MATLAB's equivalent of `import numpy as np`
% and `import cv2` in Python.

np  = py.importlib.import_module("numpy"); % Alias NumPy as `np`
cv2 = py.importlib.import_module("cv2");   % Alias OpenCV as `cv2`

%% Step 4: Data Type Conversion and NumPy Computation
% MATLAB and Python use different native types, and conversions are straightforward:

% Create a Python list and convert it to a MATLAB string array:
pyList = py.list({"apple", "pear", "banana"}); % Python list
mlArray = string(pyList);                      % MATLAB string array
disp(mlArray);

% Generate 50 points from 0 to 2*pi with NumPy:
% Note: Python expects an integer count, so wrap `50` with `int32(50)`.
x_py = np.linspace(0, 2*pi, int32(50)); % Returns a Python numpy.ndarray
y_py = np.sin(x_py);                    % Evaluate sine in Python

% Convert Python arrays to MATLAB `double` arrays for plotting:
x = double(x_py);
y = double(y_py);

figure("Name", "NumPy + MATLAB");
plot(x, y, "-o", "LineWidth", 1.5);     % Plot using MATLAB
grid on;                                % Enable grid lines
title("Sine Wave Computed in Python (NumPy) & Plotted in MATLAB");
xlabel("Angle (rad)");
ylabel("sin(x)");

%% Step 5: Image Processing with OpenCV (cv2)
% Call Python's OpenCV library directly on a MATLAB image with zero wrapper code.

% Load one of MATLAB's built-in sample images (uint8 RGB matrix):
img = imread("peppers.png");

% Convert RGB to grayscale in OpenCV:
% MATLAB matrices automatically pass to Python as NumPy-compatible arrays.
gray = cv2.cvtColor(img, cv2.COLOR_RGB2GRAY);

% Apply OpenCV Canny edge detection (100 and 200 are lower/upper thresholds):
edges = cv2.Canny(gray, 100, 200);

% Convert the returned NumPy array back to a MATLAB `uint8` matrix:
edges_ml = uint8(edges);

% Display both images side-by-side using Base MATLAB (no extra toolboxes needed):
figure("Name", "OpenCV + MATLAB");
tiledlayout(1, 2, "TileSpacing", "compact");
nexttile;
image(img);
axis image off;
title("Original Image (MATLAB)");

nexttile;
imagesc(edges_ml);
colormap(gca, "gray");
axis image off;
title("Canny Edge Detection (Python OpenCV)");

%% Step 6: Engineering Library Example (CoolProp)
% Call Python's `CoolProp` thermodynamic library directly from MATLAB.
% Note: Calling `py.CoolProp.CoolProp.PropsSI` directly avoids module-level
% nanobind wrapper lookup issues in newer CoolProp releases.

% Water density at 1 atm (101325 Pa) and 300 K (~27 degC):
rho_300 = py.CoolProp.CoolProp.PropsSI("D", "P", 101325, "T", 300, "Water");
fprintf("Water density at 300 K: %.2f kg/m^3\n", rho_300);

% Sweep temperature from 280 K to 370 K and plot the density curve in MATLAB:
T = 280:10:370;                         % Temperature vector in Kelvin
rho = zeros(size(T));                   % Preallocate MATLAB output array

for i = 1:numel(T)
    % Query CoolProp at each temperature step:
    rho(i) = py.CoolProp.CoolProp.PropsSI("D", "P", 101325, "T", T(i), "Water");
end

figure("Name", "CoolProp + MATLAB");
plot(T - 273.15, rho, "-s", "LineWidth", 1.6); % Plot in degrees Celsius
grid on;
xlabel("Temperature (°C)");
ylabel("Density (kg/m^3)");
title("Water Density vs. Temperature via CoolProp (Python) & MATLAB");

%% Step 7: Run Inline Python Snippets (pyrun)
% Execute short Python snippets directly inside MATLAB without creating a `.py` file:

textLength = pyrun([ ...
    "text = 'MATLAB and Python working together!'"; ... % Define a Python variable
    "length = len(text)"], ...                         % Compute string length
    "length");                                         % Return `length` to MATLAB

fprintf("Text length computed in Python: %d\n", textLength);

%% Step 8: Run an Existing `.py` File Without Modifying It
% Run existing Python code (`sample_algorithm.py`) untouched in two ways:

% --- Method A: Run the `.py` file end-to-end as a script (`pyrunfile`) ---
% 1) Run with the script's default values and fetch `mean_value` into MATLAB:
mean1 = pyrunfile("sample_algorithm.py", "mean_value");
fprintf("Python script mean (default data): %.2f\n", mean1);

% 2) Pass MATLAB data into the same `.py` script and retrieve `mean_value`:
myData = [10, 25, 40, 85];
mean2 = pyrunfile("sample_algorithm.py", "mean_value", data = myData);
fprintf("Python script mean (MATLAB data): %.2f\n", mean2);

% --- Method B: Call a specific function inside the `.py` file directly ---
% Disable `.pyc` bytecode generation (preventing `__pycache__` folders) and
% ensure the current folder is on Python's `sys.path`:
pyrun("import sys; sys.dont_write_bytecode = True");
if count(py.sys.path, pwd) == 0
    insert(py.sys.path, int32(0), pwd);
end

% Call `compute_stats` inside `sample_algorithm.py` and convert dict -> struct:
stats_py = py.sample_algorithm.compute_stats(myData);
stats_ml = struct(stats_py);
disp("Result returned from existing .py function:");
disp(stats_ml);
