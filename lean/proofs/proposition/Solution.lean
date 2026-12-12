-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.Dynamics.StronglyCospectralTwinAmplitudeBound

open D5.S3.Quantum.Dynamics.ProjectionProbabilityFlow
  (hamiltonianPropagator hamiltonianGenerator)

theorem wishpool_solution : wishpool_target_prop := by
  intro n G decAdj u v huv htwin hc
  have bound :=
    D5.S3.Quantum.Dynamics.StronglyCospectralTwinAmplitudeBound.result G u v huv htwin hc
  -- Use default transparency to match the target's spectral definitions with the upstream ones.
  simpa only [MeagherMonterdeNguyenTwinBound.walk, hamiltonianPropagator,
    hamiltonianGenerator, neg_smul, smul_neg, neg_neg] using! bound.2.2.2.2
