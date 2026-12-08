# StanBase

Common components for the StanJulia packages that wrap Stan's `cmdstan`
executable (StanSample.jl, StanOptimize.jl, StanVariational.jl,
StanDiagnose.jl, StanQuap.jl and StanPathfinder.jl). It is not really
intended to be called directly by a user.

`CMDSTAN_HOME` is taken from the environment variable `CMDSTAN` (or
`JULIA_CMDSTAN_HOME`); use `set_cmdstan_home!` to set it otherwise.

## API

```@autodocs
Modules = [StanBase]
```
