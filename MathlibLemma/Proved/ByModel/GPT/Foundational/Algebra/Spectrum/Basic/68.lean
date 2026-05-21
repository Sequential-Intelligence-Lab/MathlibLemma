import Mathlib

lemma spectrum.eq_iff
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    {a b : A} :
    spectrum R a = spectrum R b ↔
      ∀ r : R, IsUnit (algebraMap R A r - a) ↔ IsUnit (algebraMap R A r - b) := by
  classical
  constructor
  · -- → direction
    intro h r
    -- First, deduce equality of resolvent sets from equality of spectra
    have h' := congrArg (fun s : Set R => sᶜ) h
    have hRS : resolventSet R a = resolventSet R b := by
      ext r'
      have := congrArg (fun s : Set R => r' ∈ s) h'
      -- membership in complements, unfolded via `spectrum` and `resolventSet`
      simpa [spectrum, resolventSet] using this
    -- Now specialize equality of resolvent sets at `r`
    have hr := congrArg (fun s : Set R => r ∈ s) hRS
    simpa [resolventSet] using hr
  · -- ← direction
    intro h
    -- Prove equality of sets via extensionality
    ext r
    have hr := h r
    -- Membership in the spectrum is "not IsUnit (...)", so use `hr` under `¬`
    simpa [spectrum, resolventSet, hr]