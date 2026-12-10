-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.Quantum.GeorgeTomamichelMaximalCorrelation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  unfold wishpool_target_prop
  rintro ⟨dA, dB, ρ, hpos, htrace, ham, hgm⟩
  change D5.S3.Quantum.GeorgeTomamichelMaximalCorrelation.muAM ρ < 1 at ham
  change D5.S3.Quantum.GeorgeTomamichelMaximalCorrelation.muGM ρ = 1 at hgm
  have endpoint := D5.S3.Quantum.GeorgeTomamichelMaximalCorrelation.result
  unfold D5.S3.Quantum.GeorgeTomamichelMaximalCorrelation.claim at endpoint
  exact (ne_of_lt ham) (endpoint (Fin dA) (Fin dB) ρ hpos htrace hgm)
