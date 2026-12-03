import Mathlib

/-!
# Exercise 1: reading statements (solutions)

Each theorem below is stated in Lean. The exercise is to write in words what it
claims, before looking at the proof. The answers are in the comments.
-/

/- (a) "For every real number x, x² is not negative." -/
theorem e1a : ∀ x : ℝ, 0 ≤ x ^ 2 := by
  intro x
  positivity

/- (b) "There is a natural number n with n + 3 = 5."  (The witness is n = 2.) -/
theorem e1b : ∃ n : ℕ, n + 3 = 5 := by
  exact ⟨2, rfl⟩

/- (c) "If a real number is positive, its square is positive."
   The arrow `→` reads "implies". The hypothesis `0 < x` comes first. -/
theorem e1c (x : ℝ) : 0 < x → 0 < x ^ 2 := by
  intro hx
  positivity

/- (d) "For every positive ε there is a positive δ with δ < ε."
   Nested quantifiers are read from left to right. -/
theorem e1d : ∀ ε : ℝ, 0 < ε → ∃ δ : ℝ, 0 < δ ∧ δ < ε := by
  intro ε hε
  refine ⟨ε / 2, by linarith, by linarith⟩

/- (e) "The function t ↦ t² has derivative 2t at every point t."
   `HasDerivAt f f' t` means "f is differentiable at t with derivative f'". -/
theorem e1e (t : ℝ) : HasDerivAt (fun s : ℝ => s ^ 2) (2 * t) t := by
  simpa using hasDerivAt_pow 2 t

/- (f) A trap. The statement reads "for every natural number n, n - 1 + 1 = n".
   Subtraction on ℕ is truncated in Lean: 0 - 1 = 0. For n = 0 the left side
   is 0 + 1 = 1, so the statement is false and Lean cannot prove it.
   We prove its negation instead. -/
theorem e1f : ¬ (∀ n : ℕ, n - 1 + 1 = n) := by
  intro h
  have h0 := h 0
  norm_num at h0
