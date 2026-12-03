import Mathlib

/-!
# Exercise 4: derivatives (exercises)

`HasDerivAt f f' t` says that f has derivative f' at the point t.
Mathlib proves such facts by combining rules: sums, products, chain rule.
-/

open Real

-- the derivative of t ↦ 3t + 1 is 3
theorem e4a (t : ℝ) : HasDerivAt (fun s : ℝ => 3 * s + 1) 3 t := by
  sorry

-- chain rule: the derivative of t ↦ cos (ω t) is -ω sin (ω t)
theorem e4b (ω t : ℝ) :
    HasDerivAt (fun s : ℝ => cos (ω * s)) (-(ω * sin (ω * t))) t := by
  sorry

-- the oscillator x(t) = A cos(ω t) has velocity -A ω sin(ω t)
theorem e4c (A ω t : ℝ) :
    HasDerivAt (fun s : ℝ => A * cos (ω * s)) (-(A * ω * sin (ω * t))) t := by
  sorry

-- from HasDerivAt to the value of `deriv`
theorem e4d (A ω t : ℝ) :
    deriv (fun s : ℝ => A * cos (ω * s)) t = -(A * ω * sin (ω * t)) := by
  sorry
