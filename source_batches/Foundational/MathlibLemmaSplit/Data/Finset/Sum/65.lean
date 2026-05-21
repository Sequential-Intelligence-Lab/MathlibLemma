import Mathlib

lemma disjSum_image_sumCongr {α α' β β'}
    (e₁ : α ≃ α') (e₂ : β ≃ β')
    (s : Finset α) (t : Finset β) :
    (s.disjSum t).map (Sum.map e₁ e₂).toEmbedding =
      (s.map e₁.toEmbedding).disjSum (t.map e₂.toEmbedding) := by
  sorry
