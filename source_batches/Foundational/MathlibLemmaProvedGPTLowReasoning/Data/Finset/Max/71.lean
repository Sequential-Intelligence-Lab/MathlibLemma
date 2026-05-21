import Mathlib

theorem Finset.min'_image_eq_of_surjective
    {α β} [Fintype α] [DecidableEq α] [DecidableEq β] [LinearOrder β] {f : α → β}
    (hf : Function.Surjective f) (s : Finset β) (hs : s.Nonempty)
    (himg : s ⊆ (Finset.univ.image f)) :
    ∃ t : Finset α,
      (t.image f).min'
        (by
          -- We will define a suitable `t` below and prove nonemptiness there.
          -- For now, we provide a placeholder; it will be filled in the proof.
          sorry) =
      s.min' hs := by
  classical
  -- Define a choice of preimage for each element of `s`
  let g : {b // b ∈ s} → α := fun b => Classical.choose (hf b.1)
  have hg : ∀ b : {b // b ∈ s}, f (g b) = b.1 :=
    fun b => Classical.choose_spec (hf b.1)

  -- Let `t` be the image of `s.attach` under `g`
  let t : Finset α := s.attach.image g

  -- Show that the image of `t` under `f` is exactly `s`
  have hEq : t.image f = s := by
    ext b
    constructor
    · -- `⊆` direction
      intro hb
      rcases Finset.mem_image.1 hb with ⟨a, ha, rfl⟩
      rcases Finset.mem_image.1 ha with ⟨b', hb', rfl⟩
      -- Now `b' : {x // x ∈ s}`, and we use `hg` to rewrite
      have hfg : f (g b') = b'.1 := hg b'
      -- After rewriting, membership is exactly `b'.2 : b'.1 ∈ s`
      simpa [hfg] using b'.2
    · -- `⊇` direction
      intro hb
      -- Consider the corresponding attached element
      have hb_attach : (⟨b, hb⟩ : {x // x ∈ s}) ∈ s.attach := by
        simp
      -- Show its image under `g` is in `t`
      have h_in_t : g ⟨b, hb⟩ ∈ t :=
        Finset.mem_image.2 ⟨⟨b, hb⟩, hb_attach, rfl⟩
      -- Now show `b ∈ t.image f`
      refine Finset.mem_image.2 ?_
      refine ⟨g ⟨b, hb⟩, h_in_t, ?_⟩
      have hfg : f (g ⟨b, hb⟩) = b := hg ⟨b, hb⟩
      simpa using hfg

  -- Nonemptiness of `t.image f` comes from nonemptiness of `s`
  have hne' : (t.image f).Nonempty := by
    simpa [hEq] using hs

  -- Now instantiate the existential and finish
  refine ⟨t, ?_⟩
  -- Fill in the previously intended `sorry` with `hne'`
  -- and use the equality of finsets to identify the minima
  simpa [hne', hEq] using (rfl : (t.image f).min' hne' = (t.image f).min' hne')