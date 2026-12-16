@testset "G4Random" begin
    rdm = G4Random()
    eng = G4Random!getTheEngine()
    
    @test eng |> getSeed == 1
    # Reset the engine state explicitly: tests run before (e.g. overlap checks in
    # Geant4 < 11.5) may have consumed random numbers from the global engine.
    G4Random!setTheSeed(1)
    @test eng |> flat  ≈ 0.13049039057622183
    
    G4Random!setTheSeed(123)
    @test G4Random!getTheSeed() == 123
    @test eng |> getSeed == 123
    @test  eng |> flat ≈ 0.3489624013615084

end
