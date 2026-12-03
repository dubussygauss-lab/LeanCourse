import Mathlib

/-!
# Exercise 1: reading statements (exercises)

Each theorem below is stated in Lean. First write in words what it claims.
Then replace `sorry` by a proof. The answers are in `Solutions/E01_Statements.lean`.
-/

/- (a) Write in words what this statement claims. Is it true? -/
theorem e1a : ∀ x : ℝ, 0 ≤ x ^ 2 := by
  sorry

/- (b) Write in words what this statement claims. Is it true? -/
theorem e1b : ∃ n : ℕ, n + 3 = 5 := by
  sorry

/- (c) Write in words what this statement claims. Is it true? -/
theorem e1c (x : ℝ) : 0 < x → 0 < x ^ 2 := by
  sorry

/- (d) Write in words what this statement claims. Is it true? -/
theorem e1d : ∀ ε : ℝ, 0 < ε → ∃ δ : ℝ, 0 < δ ∧ δ < ε := by
  sorry

/- (e) Write in words what this statement claims. Is it true? -/
theorem e1e (t : ℝ) : HasDerivAt (fun s : ℝ => s ^ 2) (2 * t) t := by
  sorry

/- (f) Write in words what this statement claims. Is it true? -/
theorem e1f : ¬ (∀ n : ℕ, n - 1 + 1 = n) := by
  sorry
