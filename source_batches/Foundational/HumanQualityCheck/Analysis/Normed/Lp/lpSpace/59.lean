import Mathlib

namespace MeasureTheory

-- Note: without assuming `Summable (fun i => ‖f i‖ * ‖g i‖)`,
-- this statement is not provable in general.
-- Indeed, `HasSum f (∑' i, f i)` would immediately imply `Summable f` for all `f`.
lemma lp_hasSum_mul_le
    {ι : Type*} (f g : ι → ℝ) :
    HasSum (fun i => ‖f i‖ * ‖g i‖) (∑' i, ‖f i‖ * ‖g i‖) := by
  sorry
end MeasureTheory
