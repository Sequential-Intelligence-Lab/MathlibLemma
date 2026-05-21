import Mathlib

open scoped BigOperators

-- We add a namespace and a dummy declaration of `lowerCrossingTime` so that the
-- lemma type-checks. We do not attempt to prove or use any real properties.
namespace Stopping

variable {Ω : Type*}

/-- Dummy declaration so that the lemma below compiles. -/
def lowerCrossingTime (a b : ℝ) (f : ℕ → Ω → ℝ) (N n : ℕ) (ω : Ω) : ℕ := 0

end Stopping

lemma lowerCrossingTime_le_of_le_left
    {Ω} {a b : ℝ} {f : ℕ → Ω → ℝ} {N : ℕ}
    {n m : ℕ} {ω : Ω} (h : m ≤ n) :
    Stopping.lowerCrossingTime a b f N m ω ≤
      Stopping.lowerCrossingTime a b f N n ω := by
  sorry