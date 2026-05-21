import Mathlib


/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/
-- 10. Pulling back a subrepresentation along a linear isomorphism
lemma Representation.subrepresentation_congr
    {k G V W : Type*} [CommSemiring k] [Monoid G]
    [AddCommMonoid V] [Module k V] [AddCommMonoid W] [Module k W]
    (ρV : Representation k G V) (ρW : Representation k G W)
    (e : V ≃ₗ[k] W)
    (h : ∀ g, e ∘ₗ ρV g = ρW g ∘ₗ e)
    (U : Submodule k V)
    (hU : ∀ g, U ≤ U.comap (ρV g)) :
    ∃ U' : Submodule k W,
      (∀ g, U' ≤ U'.comap (ρW g)) ∧
      (U.map e = U') := by
  refine ⟨U.map (e : V →ₗ[k] W), ?_, rfl⟩
  -- Prove stability of U.map e under ρW
  intro g
  intro x hx
  -- Unpack membership in the map
  rcases hx with ⟨v, hvU, rfl⟩
  -- Goal: e v ∈ (U.map e).comap (ρW g), i.e. ρW g (e v) ∈ U.map e
  change ρW g (e v) ∈ U.map (e : V →ₗ[k] W)
  -- Use intertwining relation to rewrite ρW g (e v)
  have h_eq :
      ρW g (e v) = e (ρV g v) := by
    -- From h g : e ∘ₗ ρV g = ρW g ∘ₗ e
    -- apply both sides to v
    have := congrArg (fun f : V →ₗ[k] W => f v) (h g)
    -- this : (e ∘ₗ ρV g) v = (ρW g ∘ₗ e) v
    -- so e (ρV g v) = ρW g (e v)
    -- we want ρW g (e v) = e (ρV g v)
    simpa [LinearMap.comp_apply, Function.comp] using this.symm
  -- Use stability of U under ρV to show ρV g v ∈ U
  have hstab := hU g
  have hv_in_comap : v ∈ U.comap (ρV g) := hstab hvU
  have hmem : ρV g v ∈ U := by
    simpa [Submodule.mem_comap] using hv_in_comap
  -- Now show e (ρV g v) ∈ U.map e
  have : e (ρV g v) ∈ U.map (e : V →ₗ[k] W) := by
    refine ⟨ρV g v, hmem, rfl⟩
  -- Rewrite using h_eq
  simpa [h_eq] using this