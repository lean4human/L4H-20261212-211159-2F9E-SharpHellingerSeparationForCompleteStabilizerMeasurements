import Mathlib

open Matrix
open scoped BigOperators

abbrev YangStabilizerBasis (n : ℕ) := Fin n → Fin 2
abbrev YangStabilizerKet (n : ℕ) := YangStabilizerBasis n → ℂ
abbrev YangStabilizerMatrix (n : ℕ) := Matrix (YangStabilizerBasis n) (YangStabilizerBasis n) ℂ
abbrev YangSignedPauliLabel (n : ℕ) := Bool × (Fin n → Fin 4)

/-- Matrix entries for the single-qubit Pauli representatives I, X, Y, and Z. -/
noncomputable def yangPauliEntry (label : Fin 4) (a b : Fin 2) : ℂ :=
  if label = 0 then
    if a = b then 1 else 0
  else if label = 1 then
    if a = b then 0 else 1
  else if label = 2 then
    if a = b then 0 else if a = 0 then -Complex.I else Complex.I
  else
    if a = b then (if a = 0 then 1 else -1) else 0

noncomputable def yangSignedPauli {n : ℕ} (label : YangSignedPauliLabel n) :
    YangStabilizerMatrix n :=
  Matrix.of fun a b =>
    (if label.1 = true then (-1 : ℂ) else 1) *
      (∏ j : Fin n, yangPauliEntry (label.2 j) (a j) (b j))

/-- For commuting generators, this product projects onto the common positive eigenspace. -/
noncomputable def yangJointPauliProjector {n : ℕ}
    (generators : Fin n → YangSignedPauliLabel n) : YangStabilizerMatrix n :=
  let factors : List (YangStabilizerMatrix n) :=
    List.ofFn fun i : Fin n => (1 / 2 : ℂ) • (1 + yangSignedPauli (generators i))
  factors.foldl (fun P Q => P * Q) 1

/-- All distinct rank-one joint eigenspace projectors of commuting signed Pauli generators. -/
noncomputable def yangStabilizerProjectors (n : ℕ) : Finset (YangStabilizerMatrix n) := by
  classical
  let allGenerators : Finset (Fin n → YangSignedPauliLabel n) := Finset.univ
  let validGenerators := allGenerators.filter fun generators =>
    (∀ i j : Fin n,
      yangSignedPauli (generators i) * yangSignedPauli (generators j) =
        yangSignedPauli (generators j) * yangSignedPauli (generators i)) ∧
      Matrix.trace (yangJointPauliProjector generators) = 1
  exact validGenerators.image (fun generators => yangJointPauliProjector generators)

noncomputable def yangStabilizerDensity {n : ℕ} (x : YangStabilizerKet n) :
    YangStabilizerMatrix n :=
  Matrix.vecMulVec x (star x)

noncomputable def yangStabilizerBorn {n : ℕ} (x : YangStabilizerKet n)
    (projector : YangStabilizerMatrix n) : ℝ :=
  ((2 : ℝ) ^ n / ((yangStabilizerProjectors n).card : ℝ)) *
    (Matrix.trace (projector * yangStabilizerDensity x)).re

noncomputable def yangStabilizerInfidelity {n : ℕ} (x y : YangStabilizerKet n) : ℝ :=
  1 - (Matrix.trace (yangStabilizerDensity x * yangStabilizerDensity y)).re

/-- Equation fifty uses the squared Hellinger distance without a factor of one half. -/
noncomputable def yangStabilizerHellingerSq {n : ℕ} (x y : YangStabilizerKet n) : ℝ :=
  ∑ projector ∈ yangStabilizerProjectors n,
    (Real.sqrt (yangStabilizerBorn x projector) - Real.sqrt (yangStabilizerBorn y projector)) ^ 2

/-- The ratios in equation fifty-six for distinct pure states of the fixed measurement. -/
def yangStabilizerRatios (n : ℕ) : Set ℝ :=
  {r | ∃ x y : YangStabilizerKet n,
    star x ⬝ᵥ x = 1 ∧ star y ⬝ᵥ y = 1 ∧ 0 < yangStabilizerInfidelity x y ∧
      r = yangStabilizerHellingerSq x y / yangStabilizerInfidelity x y}

/-- The complete multiqubit stabilizer POVM has separation coefficient one third. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 2 ≤ n → IsGLB (yangStabilizerRatios n) (1 / 3 : ℝ)
