import Mathlib

open scoped Topology

/-
  Lemmas related to L'Hôpital-style statements and derivatives
  (extensions, variations, and interaction with other calculus notions)
-/
lemma nhdsWithin_Ioc_eq_nhdsWithin_Icc_of_mem
    {a b x : ℝ} (hx : x ∈ Set.Ioc a b) (hx' : x ≠ a) :
    nhdsWithin x (Set.Ioc a b) = nhdsWithin x (Set.Icc a b) := by
  have hxlt : a < x := hx.1
  have hEq : (Set.Ioc a b : Set ℝ) =ᶠ[𝓝 x] (Set.Icc a b : Set ℝ) := by
    have hIoi : ∀ᶠ y in 𝓝 x, y ∈ Set.Ioi a :=
      (isOpen_Ioi : IsOpen (Set.Ioi a)).mem_nhds hxlt
    filter_upwards [hIoi] with y hy
    apply propext
    constructor
    · intro hyIoc
      exact ⟨le_of_lt hyIoc.1, hyIoc.2⟩
    · intro hyIcc
      exact ⟨hy, hyIcc.2⟩
  exact (nhdsWithin_eq_iff_eventuallyEq (s := Set.Ioc a b) (t := Set.Icc a b) (x := x)).2 hEq
