import Mathlib

/- The coefficient definitions follow the TrureTuring formalization
   D5/S3/Quantum/GeorgeTomamichelMaximalCorrelation.lean, lines 412–418,
   at revision 60e05b8f00446405fcf3d4251896a4c004852ef7.
   The question is from George and Tomamichel, arXiv:2505.15281v3, VII, p. 66. -/

open Matrix
open scoped BigOperators MatrixOrder ComplexOrder

def GeorgeTomamichelMaximalCorrelationTarget.correlationValues
    {a b : Type} [Fintype a] [DecidableEq a] [Fintype b] [DecidableEq b]
    (J : ∀ {c : Type} [Fintype c] [DecidableEq c],
      Matrix c c ℂ → Matrix c c ℂ → Matrix c c ℂ)
    (ρ : Matrix (a × b) (a × b) ℂ) : Set ℝ :=
  {r | ∃ X : Matrix a a ℂ, ∃ Y : Matrix b b ℂ,
    X.IsHermitian ∧ Y.IsHermitian ∧
    (Matrix.of (fun i j => ∑ k, ρ (i, k) (j, k)) * X).trace = 0 ∧
    (Matrix.of (fun k l => ∑ i, ρ (i, k) (i, l)) * Y).trace = 0 ∧
    (Xᴴ * J (fun i j => ∑ k, ρ (i, k) (j, k)) X).trace = 1 ∧
    (Yᴴ * J (fun k l => ∑ i, ρ (i, k) (i, l)) Y).trace = 1 ∧
    r = ‖(kroneckerMap (· * ·) X Yᴴ * ρ).trace‖}

noncomputable def GeorgeTomamichelMaximalCorrelationTarget.muAM
    {a b : Type} [Fintype a] [DecidableEq a] [Fintype b] [DecidableEq b]
    (ρ : Matrix (a × b) (a × b) ℂ) : ℝ :=
  sSup (GeorgeTomamichelMaximalCorrelationTarget.correlationValues
    (fun {c : Type} [Fintype c] [DecidableEq c] (σ Z : Matrix c c ℂ) =>
      (1 / 2 : ℂ) • (σ * Z + Z * σ)) ρ)

noncomputable def GeorgeTomamichelMaximalCorrelationTarget.muGM
    {a b : Type} [Fintype a] [DecidableEq a] [Fintype b] [DecidableEq b]
    (ρ : Matrix (a × b) (a × b) ℂ) : ℝ :=
  sSup (GeorgeTomamichelMaximalCorrelationTarget.correlationValues
    (fun {c : Type} [Fintype c] [DecidableEq c] (σ Z : Matrix c c ℂ) =>
      CFC.sqrt σ * Z * CFC.sqrt σ) ρ)

/-- The first question in VII, p. 66, in its original existential direction. -/
def wishpool_target_prop : Prop :=
  ∃ dA dB : ℕ, ∃ ρ : Matrix (Fin dA × Fin dB) (Fin dA × Fin dB) ℂ,
    ρ.PosSemidef ∧ ρ.trace = 1 ∧
    GeorgeTomamichelMaximalCorrelationTarget.muAM ρ < 1 ∧
    GeorgeTomamichelMaximalCorrelationTarget.muGM ρ = 1
