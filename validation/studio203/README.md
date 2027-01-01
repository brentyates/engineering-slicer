# Resolve local Studio profiles

The Blood helper in this folder reads the installed Bambu Studio preset hierarchy. It resolves the X1 Carbon 0.4 mm nozzle, 0.20 mm Standard, Generic PLA and SuperTack settings for independent offline comparisons. It omits M1006 lines before slicing. Generated profiles are local inputs and are not distributed here.

Build with `blood build --release -o /absolute/path/to/presets` in this directory. Invoke the executable with the installed `profiles/BBL` directory and a fresh output directory. The optional third argument is `--support` for automatic tree or `--normal-support` for automatic normal support. The default leaves support disabled. See [the fixed-placement capture](../plate206/README.md).
The third argument also accepts `--optimal` for 0.16 mm Optimal or `--draft` for 0.24 mm Draft on X1C. These two options leave supports off. See [the height comparison](../height212/README.md).
