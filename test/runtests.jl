using StanBase
using Test

@testset "Basic HelpModel" begin
    
  @test CMDSTAN_HOME == ENV[StanBase.CMDSTAN_HOME_VAR]

end

# Minimal stand-in for the fields `update_json_files` uses on a model.
mutable struct JsonTestModel
  output_base::String
  data_file::Vector{String}
  init_file::Vector{String}
end

@testset "Inf/NaN in JSON data and init files" begin

  tmp = mktempdir()

  # Same data for all chains (NamedTuple)
  m = JsonTestModel(joinpath(tmp, "nt"), String[], String[])
  StanBase.update_json_files(m, (N=2, lo=-Inf, hi=Inf, z=NaN, v=[1.0, Inf, NaN]), 2)
  @test length(m.data_file) == 2
  for f in m.data_file
    s = read(f, String)
    @test occursin("\"lo\":-Infinity", s)
    @test occursin("\"hi\":Infinity", s)
    @test occursin("\"z\":NaN", s)
    @test occursin("\"v\":[1.0,Infinity,NaN]", s)
    @test !occursin("null", s)
  end

  # Same data for all chains (Dict)
  m = JsonTestModel(joinpath(tmp, "dict"), String[], String[])
  StanBase.update_json_files(m, Dict(:x => Inf), 1)
  @test read(m.data_file[1], String) == "{\"x\":Infinity}"

  # One init per chain
  m = JsonTestModel(joinpath(tmp, "perchain"), String[], String[])
  StanBase.update_json_files(m, [(a=-Inf,), (a=NaN,)], 2, "init")
  @test read(m.init_file[1], String) == "{\"a\":-Infinity}"
  @test read(m.init_file[2], String) == "{\"a\":NaN}"

  # Fewer inits than chains: the first element is used for every chain
  m = JsonTestModel(joinpath(tmp, "short"), String[], String[])
  @test_logs (:info,) (:info,) StanBase.update_json_files(m, [(a=Inf,)], 2, "init")
  @test all(read(f, String) == "{\"a\":Infinity}" for f in m.init_file)

end