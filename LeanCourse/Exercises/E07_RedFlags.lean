import Mathlib

/-!
# Exercise 7: red flags (exercises)

Every theorem below compiles. Each one has a problem. Find it.
Run the `#print axioms` lines at the bottom first, then read each statement.
-/

-- Theorem 1: does it prove what it seems to prove? Why?
theorem flag1 : (2 : ℝ) ^ 10 = 1024 := by
  sorry

-- Theorem 2: does it prove what it seems to prove? Why?
axiom bogus : (1 : ℝ) = 2

theorem flag2 : (0 : ℝ) = 1 := by
  linarith [bogus]

-- Theorem 3: does it prove what it seems to prove? Why?
theorem flag3 (x : ℝ) (h : x ^ 2 < 0) : x = 42 := by
  nlinarith [sq_nonneg x]

-- Theorem 4: does it prove what it seems to prove? Why?
def WronglyBounded (f : ℝ → ℝ) : Prop := ∀ x, ∃ M, |f x| ≤ M

theorem flag4 : WronglyBounded (fun x => x) := by
  intro x
  exact ⟨|x|, le_refl _⟩

#print axioms flag1
#print axioms flag2
#print axioms flag3
#print axioms flag4
