
-/

/-! #### Measure / probability / truncation / integrability -/
lemma IndepFun.add_const_right {Ω E} [MeasureSpace Ω]
    [AddCommGroup E] [MeasurableSpace E]
    {X Y : Ω → E} (h : IndepFun X Y) (c : E) :
    IndepFun X (fun ω => Y ω + c) := by
  sorry
