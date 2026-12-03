import Mathlib

/-!
# Exercise 7: red flags (solutions)

Every theorem below compiles. Each one has a problem. The audit with
`#print axioms` catches the first two. The last two pass the audit, and only
a human reading the statement catches them.
-/

-- Flag 1: `sorry`. The proof is missing. Lean only warns.
theorem flag1 : (2 : ℝ) ^ 10 = 1024 := by
  sorry

-- Flag 2: an axiom. Here the axiom is false, and it proves anything.
axiom bogus : (1 : ℝ) = 2

theorem flag2 : (0 : ℝ) = 1 := by
  linarith [bogus]

-- Flag 3: a vacuous hypothesis. No real x satisfies x² < 0, so the
-- statement is true for a silly reason and says nothing about x.
theorem flag3 (x : ℝ) (h : x ^ 2 < 0) : x = 42 := by
  nlinarith [sq_nonneg x]

-- Flag 4: a definition that does not mean what its name says.
-- "Bounded" should be ∃ M, ∀ x, |f x| ≤ M. Here the order of the
-- quantifiers is swapped, so every function is "bounded".
def WronglyBounded (f : ℝ → ℝ) : Prop := ∀ x, ∃ M, |f x| ≤ M

theorem flag4 : WronglyBounded (fun x => x) := by
  intro x
  exact ⟨|x|, le_refl _⟩

#print axioms flag1   -- contains sorryAx
#print axioms flag2   -- contains bogus
#print axioms flag3   -- clean, but the hypothesis is impossible
#print axioms flag4   -- clean, but the definition is wrong
