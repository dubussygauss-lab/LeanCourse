import Mathlib

/-!
# Exercise 8: a small paper, verified (solutions)

Claim of the "paper". For the harmonic oscillator x(t) = A cos(ω t), the
energy E = (ẋ² + ω² x²)/2 equals ω² A²/2 at every time, and the action
I = E/ω equals ω A²/2 for ω > 0.

The workflow: (1) write the definitions, (2) write the statement and check
that it says what the paper says, (3) prove it, (4) audit the axioms.
-/

open Real

/-- position of the oscillator -/
noncomputable def pos (A ω : ℝ) (t : ℝ) : ℝ := A * cos (ω * t)

/-- velocity, defined as the derivative of the position -/
noncomputable def vel (A ω : ℝ) (t : ℝ) : ℝ := deriv (pos A ω) t

/-- energy per unit mass -/
noncomputable def energy (A ω : ℝ) (t : ℝ) : ℝ :=
  (vel A ω t ^ 2 + ω ^ 2 * pos A ω t ^ 2) / 2

-- step 3a: the velocity
theorem vel_eq (A ω t : ℝ) : vel A ω t = -(A * ω * sin (ω * t)) := by
  have hin : HasDerivAt (fun s : ℝ => ω * s) ω t := by
    simpa using (hasDerivAt_id t).const_mul ω
  have h := ((Real.hasDerivAt_cos (ω * t)).comp t hin).const_mul A
  have h' : HasDerivAt (pos A ω) (-(A * ω * sin (ω * t))) t := by
    unfold pos
    convert h using 1
    ring
  exact h'.deriv

-- step 3b: the energy is constant
theorem energy_const (A ω t : ℝ) : energy A ω t = ω ^ 2 * A ^ 2 / 2 := by
  unfold energy
  rw [vel_eq]
  unfold pos
  have hs := sin_sq_add_cos_sq (ω * t)
  have : (-(A * ω * sin (ω * t))) ^ 2 + ω ^ 2 * (A * cos (ω * t)) ^ 2
      = ω ^ 2 * A ^ 2 * (sin (ω * t) ^ 2 + cos (ω * t) ^ 2) := by ring
  rw [this, hs]
  ring

-- step 3c: the action
theorem action_eq (A ω t : ℝ) (hω : 0 < ω) : energy A ω t / ω = ω * A ^ 2 / 2 := by
  rw [energy_const]
  field_simp

-- step 4: audit
#print axioms energy_const
#print axioms action_eq
