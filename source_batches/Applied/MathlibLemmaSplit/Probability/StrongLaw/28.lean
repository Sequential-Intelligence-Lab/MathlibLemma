
-/

/-! #### Measure / probability / truncation / integrability -/
lemma IdentDistrib.sub_const
    {α β E} [MeasurableSpace α] [MeasurableSpace β] [AddCommGroup E] [MeasurableSpace E]
    {μ : Measure α} {ν : Measure β} {X : α → E} {Y : β → E}
    (h : IdentDistrib X Y μ ν) (c : E) :
    IdentDistrib (fun x => X x - c) (fun y => Y y - c) μ ν := by
  sorry
