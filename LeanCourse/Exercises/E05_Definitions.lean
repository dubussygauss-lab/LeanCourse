import Mathlib

/-!
# Exercise 5: writing a definition (exercises)

A paper's theorem is only as good as its definitions. Here we define
"f solves the first-order equation f' = c f on all of ℝ" and check the
definition on examples before using it.
-/

open Real

/-- `SolvesFirstOrder c f`: at every point t, f has derivative c * f t. -/
def SolvesFirstOrder (c : ℝ) (f : ℝ → ℝ) : Prop :=
  ∀ t : ℝ, HasDerivAt f (c * f t) t

-- sanity check 1: the zero function solves every such equation
theorem e5a (c : ℝ) : SolvesFirstOrder c (fun _ => 0) := by
  sorry

-- sanity check 2: exp(c t) solves f' = c f
theorem e5b (c : ℝ) : SolvesFirstOrder c (fun t => exp (c * t)) := by
  sorry

-- sanity check 3: the definition can FAIL, so it is not trivially true.
-- The constant function 1 does not solve f' = f.
theorem e5c : ¬ SolvesFirstOrder 1 (fun _ => 1) := by
  sorry
