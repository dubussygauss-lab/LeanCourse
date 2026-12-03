import Mathlib

/-!
# Exercise 2: first tactics (solutions)
-/

-- norm_num: arithmetic with explicit numbers
theorem e2a : (3 : ℝ) * 4 - 2 = 10 := by
  norm_num

-- ring: identities that hold in every commutative ring
theorem e2b (a b : ℝ) : (a + b) ^ 2 = a ^ 2 + 2 * a * b + b ^ 2 := by
  ring

-- linarith: linear inequalities from hypotheses
theorem e2c (x y : ℝ) (h1 : x ≤ 3) (h2 : y ≤ 2 * x) : x + y ≤ 9 := by
  linarith

-- positivity: goals of the form 0 < e or 0 ≤ e
theorem e2d (x : ℝ) : 0 < x ^ 2 + 1 := by
  positivity

-- nlinarith: inequalities that need products of hypotheses
-- The hint (sq_nonneg (a - b)) tells it to use (a - b)^2 ≥ 0.
theorem e2e (a b : ℝ) : 2 * a * b ≤ a ^ 2 + b ^ 2 := by
  nlinarith [sq_nonneg (a - b)]

-- field_simp then ring: identities with division
theorem e2f (x : ℝ) (hx : x ≠ 0) : x / x + 1 / x * x = 2 := by
  field_simp
  ring

-- rw: rewrite with an equation
theorem e2g (a b c : ℝ) (h : a = b + c) : a - c = b := by
  rw [h]
  ring
