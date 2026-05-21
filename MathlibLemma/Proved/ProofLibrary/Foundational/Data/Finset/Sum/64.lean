import Mathlib

lemma disjSum_image_sumComm {α β} (s : Finset α) (t : Finset β) :
    (s.disjSum t).map (Equiv.sumComm _ _).toEmbedding =
      t.disjSum s := by
  -- Let `e` be the embedding induced by `sumComm`.
  set e : α ⊕ β ↪ β ⊕ α := (Equiv.sumComm _ _).toEmbedding
  -- We prove equality of finsets by extensionality on membership.
  ext x
  constructor
  · intro hx
    -- Unfold membership in the mapped finset.
    rcases Finset.mem_map.1 hx with ⟨y, hy, rfl⟩
    -- `y` lies in `s.disjSum t`; analyze its form.
    -- Use the definition of `disjSum`.
    -- `disjSum` is `(s.image Sum.inl) ∪ (t.image Sum.inr)`.
    -- Simplify membership with `simp`.
    have hy' : y ∈ s.disjSum t := hy
    -- We now analyze `y` by cases.
    -- Either `y = Sum.inl a` with `a ∈ s` or `y = Sum.inr b` with `b ∈ t`.
    -- We can do this by cases on `y` and using `hy`.
    rcases y with a | b
    · -- Case `y = Sum.inl a`
      -- Show `e (Sum.inl a)` lies in `t.disjSum s`.
      -- By definition `s.disjSum t = (s.image Sum.inl) ∪ (t.image Sum.inr)`.
      -- From `hy : Sum.inl a ∈ s.disjSum t`, we get `a ∈ s`.
      -- Use `simp` to extract that.
      have : a ∈ s := by
        -- `simp` over the definition of `disjSum`.
        -- `disjSum` is `(s.image Sum.inl) ∪ (t.image Sum.inr)`.
        -- `Sum.inl a` can only lie in `s.image Sum.inl`.
        simpa [Finset.disjSum] using hy
      -- Now compute `e (Sum.inl a)` and show it lives in `t.disjSum s`.
      -- `e (Sum.inl a) = Sum.inr a` under `sumComm`.
      -- In `t.disjSum s = (t.image Sum.inl) ∪ (s.image Sum.inr)`,
      -- `Sum.inr a` is in `s.image Sum.inr`.
      simp [Finset.disjSum, e, this]
    · -- Case `y = Sum.inr b`
      -- Similar reasoning: `hy` implies `b ∈ t`.
      have : b ∈ t := by
        -- `Sum.inr b` can only lie in `t.image Sum.inr`.
        simpa [Finset.disjSum] using hy
      -- `e (Sum.inr b) = Sum.inl b`, and in `t.disjSum s`
      -- that lies in `t.image Sum.inl`.
      simp [Finset.disjSum, e, this]
  · intro hx
    -- Now start from `x ∈ t.disjSum s` and produce a preimage in `s.disjSum t`.
    -- Analyze `x` using the structure of `t.disjSum s`.
    -- `t.disjSum s = (t.image Sum.inl) ∪ (s.image Sum.inr)`.
    rcases x with b | a
    · -- Case `x = Sum.inl b`
      -- From membership, `b ∈ t`.
      have : b ∈ t := by
        simpa [Finset.disjSum] using hx
      -- We want `Sum.inl b ∈ (s.disjSum t).map e`.
      -- Provide the witness `y := Sum.inr b` in `s.disjSum t`,
      -- since `e (Sum.inr b) = Sum.inl b`.
      apply Finset.mem_map.2
      refine ⟨Sum.inr b, ?_, ?_⟩
      · -- Show `Sum.inr b ∈ s.disjSum t`.
        simpa [Finset.disjSum, this]
      · -- Show the image under `e` is `Sum.inl b`.
        simp [e]
    · -- Case `x = Sum.inr a`
      -- From membership, `a ∈ s`.
      have : a ∈ s := by
        simpa [Finset.disjSum] using hx
      -- Provide witness `y := Sum.inl a` with `e (Sum.inl a) = Sum.inr a`.
      apply Finset.mem_map.2
      refine ⟨Sum.inl a, ?_, ?_⟩
      · -- `Sum.inl a ∈ s.disjSum t`.
        simpa [Finset.disjSum, this]
      · -- Image is `Sum.inr a`.
        simp [e]
