
-/

/-! #### Measure / probability / truncation / integrability -/
lemma IndepFun.add_const_left {Ω E} [MeasureSpace Ω]
    [AddCommGroup E] [MeasurableSpace E]
    {X Y : Ω → E} (h : IndepFun X Y) (c : E) :
    IndepFun (fun ω => X ω + c) Y := by
  sorry
