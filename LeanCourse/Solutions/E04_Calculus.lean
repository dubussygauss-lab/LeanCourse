import Mathlib

/-!
# Exercise 4: derivatives (solutions)

`HasDerivAt f f' t` says that f has derivative f' at the point t.
Mathlib proves such facts by combining rules: sums, products, chain rule.
-/

open Real

-- the derivative of t ↦ 3t + 1 is 3
theorem e4a (t : ℝ) : HasDerivAt (fun s : ℝ => 3 * s + 1) 3 t := by
  have h := ((hasDerivAt_id t).const_mul 3).add_const 1
  simpa using h

-- chain rule: the derivative of t ↦ cos (ω t) is -ω sin (ω t)
theorem e4b (ω t : ℝ) :
    HasDerivAt (fun s : ℝ => cos (ω * s)) (-(ω * sin (ω * t))) t := by
  have hin : HasDerivAt (fun s : ℝ => ω * s) ω t := by
    simpa using (hasDerivAt_id t).const_mul ω
  have h := (Real.hasDerivAt_cos (ω * t)).comp t hin
  convert h using 1
  ring

-- the oscillator x(t) = A cos(ω t) has velocity -A ω sin(ω t)
theorem e4c (A ω t : ℝ) :
    HasDerivAt (fun s : ℝ => A * cos (ω * s)) (-(A * ω * sin (ω * t))) t := by
  have h := (e4b ω t).const_mul A
  convert h using 1
  ring

-- from HasDerivAt to the value of `deriv`
theorem e4d (A ω t : ℝ) :
    deriv (fun s : ℝ => A * cos (ω * s)) t = -(A * ω * sin (ω * t)) :=
  (e4c A ω t).deriv
