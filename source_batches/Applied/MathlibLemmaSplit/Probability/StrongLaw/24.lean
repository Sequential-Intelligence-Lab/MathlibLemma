
-/

/-! #### Measure / probability / truncation / integrability -/
lemma IndepFun.norm {Ω E} [MeasureSpace Ω] [NormedAddCommGroup E]
    {X Y : Ω → E} (h : IndepFun X Y) :
    IndepFun (fun ω => ‖X ω‖) (fun ω => ‖Y ω‖) := by
  sorry
