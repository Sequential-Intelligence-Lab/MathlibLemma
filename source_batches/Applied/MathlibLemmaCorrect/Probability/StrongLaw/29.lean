
-/

/-! #### Measure / probability / truncation / integrability -/
lemma IdentDistrib.neg
    {α β E} [MeasurableSpace α] [MeasurableSpace β] [AddGroup E] [MeasurableSpace E]
    {μ : Measure α} {ν : Measure β} {X : α → E} {Y : β → E}
    (h : IdentDistrib X Y μ ν) :
    IdentDistrib (fun x => -X x) (fun y => -Y y) μ ν := by
  sorry
