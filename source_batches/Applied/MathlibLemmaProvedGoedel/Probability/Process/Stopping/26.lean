import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma stoppedProcess_at_top
  {Ω ι β : Type*} [LinearOrder ι] [Nonempty ι]
  (u : ι → Ω → β) :
  MeasureTheory.stoppedProcess u (fun _ => (⊤ : WithTop ι)) = u := by
  have h_main : MeasureTheory.stoppedProcess u (fun _ => (⊤ : WithTop ι)) = u := by
    -- Use function extensionality to compare the two functions pointwise.
    funext i ω
    -- Simplify the expression using the definition of stoppedProcess and properties of WithTop.
    <;> simp [MeasureTheory.stoppedProcess, WithTop.coe_min]
    <;>
    (try cases i <;> simp_all [WithTop.min_eq_left, WithTop.min_eq_right, le_top])
    <;>
    (try simp_all [WithTop.min_eq_left, WithTop.min_eq_right, le_top])
    <;>
    (try aesop)
    <;>
    (try
      {
        -- If the simplifications do not work, try to use the fact that the coercion from ι to WithTop ι is injective.
        cases i <;> simp_all [WithTop.min_eq_left, WithTop.min_eq_right, le_top]
        <;>
        (try aesop)
      })
    <;>
    (try
      {
        -- Handle any remaining cases or use additional lemmas to simplify.
        simp_all [WithTop.min_eq_left, WithTop.min_eq_right, le_top]
        <;>
        aesop
      })
  
  -- The main result follows directly from h_main.
  exact h_main