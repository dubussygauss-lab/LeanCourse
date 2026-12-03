import Mathlib

/-!
# Exercise 6: a missing library fact as an explicit hypothesis (solutions)

Suppose a paper uses a classical fact that Mathlib does not contain. There are
two ways to bring it in. Only the first is acceptable.

Good: state the fact as a `Prop` and take it as an argument of the theorem.
The theorem then says "if the fact holds, the conclusion holds", and anyone
reading the statement sees the hypothesis.

Bad: declare the fact with `axiom`. The theorem then looks unconditional, and
only `#print axioms` reveals the extra assumption.
-/

/-- The fact we pretend Mathlib lacks: a bound on the sine. -/
def SineBound : Prop := ∀ x : ℝ, Real.sin x ≤ 1

-- good: the hypothesis is visible in the statement
theorem e6_good (h : SineBound) (x : ℝ) : Real.sin x ^ 3 ≤ 1 := by
  have h1 : Real.sin x ≤ 1 := h x
  have h2 : -1 ≤ Real.sin x := Real.neg_one_le_sin x
  nlinarith [sq_nonneg (Real.sin x), h1, h2]

-- the hypothesis is true, and here Mathlib can even prove it
theorem sineBound_holds : SineBound := fun x => Real.sin_le_one x

-- so the conditional theorem gives an unconditional one
theorem e6_final (x : ℝ) : Real.sin x ^ 3 ≤ 1 :=
  e6_good sineBound_holds x

-- bad: the same fact smuggled in as an axiom
axiom sineBound_ax : ∀ x : ℝ, Real.sin x ≤ 1

theorem e6_bad (x : ℝ) : Real.sin x ^ 3 ≤ 1 := by
  have h1 : Real.sin x ≤ 1 := sineBound_ax x
  have h2 : -1 ≤ Real.sin x := Real.neg_one_le_sin x
  nlinarith [sq_nonneg (Real.sin x), h1, h2]

-- the audit shows the difference
#print axioms e6_final   -- only propext, Classical.choice, Quot.sound
#print axioms e6_bad     -- also sineBound_ax
