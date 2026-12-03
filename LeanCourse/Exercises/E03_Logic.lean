import Mathlib

/-!
# Exercise 3: logic (exercises)
-/

-- intro: prove "∀" or "→" by introducing the variable or hypothesis
theorem e3a : ∀ x : ℝ, x = x := by
  sorry

-- use: prove "∃" by giving a witness
theorem e3b : ∃ x : ℝ, x ^ 2 = 4 := by
  sorry

-- constructor: prove "∧" by proving both parts
theorem e3c : (1 : ℝ) < 2 ∧ (2 : ℝ) < 3 := by
  sorry

-- obtain: take apart a hypothesis of the form "∃ ... , ... ∧ ..."
theorem e3d (h : ∃ x : ℝ, 0 < x ∧ x < 1) : ∃ y : ℝ, 0 < y := by
  sorry

-- ¬ P means P → False
theorem e3e : ¬ (∃ x : ℝ, x ^ 2 < 0) := by
  sorry

-- specialize a "∀" hypothesis to a value
theorem e3f (f : ℝ → ℝ) (h : ∀ x, f x = 2 * x) : f 3 = 6 := by
  sorry
