using Documenter, StanBase

makedocs(
    modules = [StanBase],
    format = Documenter.HTML(),
    checkdocs = :exports,
    sitename = "StanBase.jl",
    pages = Any["index.md"]
)

deploydocs(
    repo = "github.com/StanJulia/StanBase.jl.git",
    devbranch = "master",
    push_preview = true,
)
