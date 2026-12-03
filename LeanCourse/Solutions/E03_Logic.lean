import Mathlib

/-!
# Exercise 3: logic (solutions)
-/

-- intro: prove "∀" or "→" by introducing the variable or hypothesis
theorem e3a : ∀ x : ℝ, x = x := by
  intro x
  rfl

-- use: prove "∃" by giving a witness
theorem e3b : ∃ x : ℝ, x ^ 2 = 4 := by
  use 2
  norm_num

-- constructor: prove "∧" by proving both parts
theorem e3c : (1 : ℝ) < 2 ∧ (2 : ℝ) < 3 := by
  constructor
  · norm_num
  · norm_num

-- obtain: take apart a hypothesis of the form "∃ ... , ... ∧ ..."
theorem e3d (h : ∃ x : ℝ, 0 < x ∧ x < 1) : ∃ y : ℝ, 0 < y := by
  obtain ⟨x, hx0, _hx1⟩ := h
  exact ⟨x, hx0⟩

-- ¬ P means P → False
theorem e3e : ¬ (∃ x : ℝ, x ^ 2 < 0) := by
  intro h
  obtain ⟨x, hx⟩ := h
  have : 0 ≤ x ^ 2 := sq_nonneg x
  linarith

-- specialize a "∀" hypothesis to a value
theorem e3f (f : ℝ → ℝ) (h : ∀ x, f x = 2 * x) : f 3 = 6 := by
  rw [h 3]
  norm_num
