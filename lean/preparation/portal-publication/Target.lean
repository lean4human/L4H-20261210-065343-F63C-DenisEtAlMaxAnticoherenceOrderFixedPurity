import Mathlib

open scoped BigOperators Matrix ComplexOrder

/-- Split the normalized Dicke basis between the retained and traced qubits. -/
noncomputable def fixedPurityDickeSplit (n t : ℕ) :
    Matrix (Fin (t + 1) × Fin (n - t + 1)) (Fin (n + 1)) ℂ :=
  Matrix.of fun ab r =>
    if ab.1.val + ab.2.val = r.val then
      ((Real.sqrt ((t.choose ab.1.val : ℝ) * ((n - t).choose ab.2.val : ℝ)) /
        Real.sqrt (n.choose r.val : ℝ) : ℝ) : ℂ)
    else 0

/-- For t ≤ n, the partial trace over the last n − t qubits in Dicke coordinates. -/
noncomputable def fixedPurityReduction {n : ℕ} (t : ℕ)
    (ρ : Matrix (Fin (n + 1)) (Fin (n + 1)) ℂ) :
    Matrix (Fin (t + 1)) (Fin (t + 1)) ℂ :=
  let split := fixedPurityDickeSplit n t
  let splitState := split * ρ * split.conjTranspose
  Matrix.of fun a b => ∑ r : Fin (n - t + 1), splitState (a, r) (b, r)

/-- A state of purity exactly p attains total t-anticoherence. -/
def fixedPurityFeasible (n t : ℕ) (p : ℝ) : Prop :=
  ∃ ρ : Matrix (Fin (n + 1)) (Fin (n + 1)) ℂ,
    ρ.PosSemidef ∧ ρ.trace = 1 ∧ (ρ * ρ).trace.re = p ∧
      fixedPurityReduction t ρ =
        (1 / ((t : ℂ) + 1)) • (1 : Matrix (Fin (t + 1)) (Fin (t + 1)) ℂ)

/-- Polynomial coefficients in ascending degree, two endpoint numerators,
and their common denominator. -/
abbrev FixedPurityThresholdCode := List ℤ × ℤ × ℤ × ℕ

/-- The code specifies the unique real root in its rational open interval. -/
def fixedPurityIsolates (code : FixedPurityThresholdCode) (q : ℝ) : Prop :=
  let (coeffs, lower, upper, denom) := code
  let a : ℝ := (lower : ℝ) / (denom : ℝ)
  let b : ℝ := (upper : ℝ) / (denom : ℝ)
  let eval (x : ℝ) := coeffs.foldr (fun c acc => (c : ℝ) + x * acc) 0
  0 < denom ∧ a < q ∧ q < b ∧ eval q = 0 ∧
    ∀ x : ℝ, a < x → x < b → eval x = 0 → x = q

/-- Give the exact purity cutoff for every positive order at every spin n/2.
Take the largest feasible order, using zero when no positive order is feasible. -/
def wishpool_target_prop : Prop :=
  ∃ cutoff : ℕ → ℕ → FixedPurityThresholdCode,
    Computable₂ cutoff ∧
      ∀ n t : ℕ, 1 ≤ n → 1 ≤ t → t ≤ n →
        ∃ q : ℝ,
          fixedPurityIsolates (cutoff n t) q ∧
          1 / ((n : ℝ) + 1) ≤ q ∧ q ≤ 1 ∧
          ∀ p : ℝ, 1 / ((n : ℝ) + 1) ≤ p → p ≤ 1 →
            (fixedPurityFeasible n t p ↔ p ≤ q)
