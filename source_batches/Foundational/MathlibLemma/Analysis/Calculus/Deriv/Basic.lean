import Mathlib

lemma HasDerivAtFilter.comp_tendsto
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {F G : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {f : 𝕜 → F} {g : F → G} {f' : F} {g' : F →L[𝕜] G}
    {x : 𝕜} {L : Filter 𝕜}
    (hg : HasFDerivAt g g' (f x))
    (hf : HasDerivAtFilter f f' x L)
    (hL : Tendsto f L (𝓝 (f x))) :
    HasDerivAtFilter (fun y => g (f y)) (g' f') x L := by
  sorry

lemma HasDerivAt.comp_hasFDerivAt'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {F G : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {f : 𝕜 → F} {g : F → G} {f' : F} {g' : F →L[𝕜] G}
    {x : 𝕜}
    (hg : HasFDerivAt g g' (f x))
    (hf : HasDerivAt f f' x) :
    HasDerivAt (fun y => g (f y)) (g' f') x := by
  sorry

lemma HasDerivWithinAt.comp_hasFDerivWithinAt'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {F G : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {f : 𝕜 → F} {g : F → G} {f' : F} {g' : F →L[𝕜] G}
    {x : 𝕜} {s : Set 𝕜}
    (hg : HasFDerivWithinAt g g' (f '' s) (f x))
    (hf : HasDerivWithinAt f f' s x) :
    HasDerivWithinAt (fun y => g (f y)) (g' f') s x := by
  sorry

lemma HasDerivAt.comp_left
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {F G : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F] [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {f : 𝕜 → F} {g : 𝕜 → 𝕜} {x : 𝕜} {f' : F} {g' : 𝕜}
    (hf : HasDerivAt f f' (g x)) (hg : HasDerivAt g g' x) :
    HasDerivAt (fun y => f (g y)) (g' • f') x := by
  sorry

lemma HasDerivWithinAt.comp_left
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f g : 𝕜 → 𝕜} {x : 𝕜} {s : Set 𝕜} {f' g' : 𝕜}
    (hf : HasDerivWithinAt f f' (g ⁻¹' s) (g x))
    (hg : HasDerivWithinAt g g' s x) :
    HasDerivWithinAt (fun y => f (g y)) (g' * f') s x := by
  sorry

lemma HasDerivAt.comp_right'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f : F → 𝕜} {g : 𝕜 → F} {x : 𝕜} {f' : F →L[𝕜] 𝕜} {g' : F}
    (hf : HasFDerivAt f f' (g x))
    (hg : HasDerivAt g g' x) :
    HasDerivAt (fun y => f (g y)) (f' g') x := by
  sorry

lemma deriv_comp_left'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {f g : 𝕜 → 𝕜} {x : 𝕜}
    (hf : DifferentiableAt 𝕜 f (g x)) (hg : DifferentiableAt 𝕜 g x) :
    deriv (fun y => f (g y)) x = deriv f (g x) * deriv g x := by
  sorry

lemma deriv_comp_right'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f : F → 𝕜} {g : 𝕜 → F} {x : 𝕜}
    (hf : HasFDerivAt f (fderiv 𝕜 f (g x)) (g x))
    (hg : HasDerivAt g (deriv g x) x) :
    deriv (fun y => f (g y)) x = (fderiv 𝕜 f (g x)) (deriv g x) := by
  sorry

lemma HasDerivAtFilter.smul_const'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {x : 𝕜} {L : Filter 𝕜}
    {f : 𝕜 → 𝕜} {f' : 𝕜} (c : F)
    (hf : HasDerivAtFilter f f' x L) :
    HasDerivAtFilter (fun y => f y • c) (f' • c) x L := by
  sorry

lemma HasDerivAtFilter.const_smul'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {x : 𝕜} {L : Filter 𝕜}
    (c : 𝕜) {f : 𝕜 → F} {f' : F}
    (hf : HasDerivAtFilter f f' x L) :
    HasDerivAtFilter (fun y => c • f y) (c • f') x L := by
  sorry

lemma HasDerivAt.smul_const'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {x : 𝕜} {f : 𝕜 → 𝕜} {f' : 𝕜} (c : F)
    (hf : HasDerivAt f f' x) :
    HasDerivAt (fun y => f y • c) (f' • c) x := by
  sorry

lemma HasDerivAt.const_smul'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {x : 𝕜} (c : 𝕜) {f : 𝕜 → F} {f' : F}
    (hf : HasDerivAt f f' x) :
    HasDerivAt (fun y => c • f y) (c • f') x := by
  sorry

lemma HasDerivWithinAt.smul_const'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {s : Set 𝕜} {x : 𝕜}
    {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f : 𝕜 → 𝕜} {f' : 𝕜} (c : F)
    (hf : HasDerivWithinAt f f' s x) :
    HasDerivWithinAt (fun y => f y • c) (f' • c) s x := by
  sorry

lemma HasDerivWithinAt.const_smul'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {s : Set 𝕜} {x : 𝕜}
    {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (c : 𝕜) {f : 𝕜 → F} {f' : F}
    (hf : HasDerivWithinAt f f' s x) :
    HasDerivWithinAt (fun y => c • f y) (c • f') s x := by
  sorry

lemma deriv_smul_const'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (f : 𝕜 → 𝕜) (c : F) :
    deriv (fun x => f x • c) = fun x => deriv f x • c := by
  sorry

lemma deriv_const_smul'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (c : 𝕜) (f : 𝕜 → F) :
    deriv (fun x => c • f x) = fun x => c • deriv f x := by
  sorry

lemma derivWithin_smul_const'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {s : Set 𝕜}
    {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (f : 𝕜 → 𝕜) (c : F) :
    derivWithin (fun x => f x • c) s = fun x => derivWithin f s x • c := by
  sorry

lemma derivWithin_const_smul'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {s : Set 𝕜}
    {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (c : 𝕜) (f : 𝕜 → F) :
    derivWithin (fun x => c • f x) s = fun x => c • derivWithin f s x := by
  sorry

lemma HasDerivAtFilter.mul'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {x : 𝕜} {L : Filter 𝕜}
    {f g : 𝕜 → 𝕜} {f' g' : 𝕜}
    (hf : HasDerivAtFilter f f' x L)
    (hg : HasDerivAtFilter g g' x L) :
    HasDerivAtFilter (fun y => f y * g y) (f' * g x + f x * g') x L := by
  sorry

lemma HasDerivWithinAt.mul'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {s : Set 𝕜} {x : 𝕜}
    {f g : 𝕜 → 𝕜} {f' g' : 𝕜}
    (hf : HasDerivWithinAt f f' s x)
    (hg : HasDerivWithinAt g g' s x) :
    HasDerivWithinAt (fun y => f y * g y) (f' * g x + f x * g') s x := by
  sorry

lemma HasDerivAt.mul'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {x : 𝕜}
    {f g : 𝕜 → 𝕜} {f' g' : 𝕜}
    (hf : HasDerivAt f f' x)
    (hg : HasDerivAt g g' x) :
    HasDerivAt (fun y => f y * g y) (f' * g x + f x * g') x := by
  sorry

lemma deriv_mul'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    (f g : 𝕜 → 𝕜) (x : 𝕜) :
    deriv (fun y => f y * g y) x = deriv f x * g x + f x * deriv g x := by
  sorry

lemma derivWithin_mul'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    (f g : 𝕜 → 𝕜) (s : Set 𝕜) (x : 𝕜) :
    derivWithin (fun y => f y * g y) s x =
      derivWithin f s x * g x + f x * derivWithin g s x := by
  sorry

lemma HasDerivAtFilter.inv'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {x : 𝕜} {L : Filter 𝕜}
    {f : 𝕜 → 𝕜} {f' : 𝕜}
    (hf : HasDerivAtFilter f f' x L) (hx : f x ≠ 0) :
    HasDerivAtFilter (fun y => (f y)⁻¹) (- f' / (f x)^2) x L := by
  sorry

lemma HasDerivAt.inv'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {x : 𝕜}
    {f : 𝕜 → 𝕜} {f' : 𝕜}
    (hf : HasDerivAt f f' x) (hx : f x ≠ 0) :
    HasDerivAt (fun y => (f y)⁻¹) (- f' / (f x)^2) x := by
  sorry

lemma HasDerivWithinAt.inv'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {s : Set 𝕜} {x : 𝕜}
    {f : 𝕜 → 𝕜} {f' : 𝕜}
    (hf : HasDerivWithinAt f f' s x) (hx : f x ≠ 0) :
    HasDerivWithinAt (fun y => (f y)⁻¹) (- f' / (f x)^2) s x := by
  sorry

lemma deriv_inv'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) (x : 𝕜) (hx : f x ≠ 0) :
    deriv (fun y => (f y)⁻¹) x = - deriv f x / (f x)^2 := by
  sorry

lemma derivWithin_inv'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) (s : Set 𝕜) (x : 𝕜) (hx : f x ≠ 0) :
    derivWithin (fun y => (f y)⁻¹) s x =
      - derivWithin f s x / (f x)^2 := by
  sorry

lemma HasDerivAtFilter.div'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {x : 𝕜} {L : Filter 𝕜}
    {f g : 𝕜 → 𝕜} {f' g' : 𝕜}
    (hf : HasDerivAtFilter f f' x L)
    (hg : HasDerivAtFilter g g' x L)
    (hx : g x ≠ 0) :
    HasDerivAtFilter (fun y => f y / g y)
      ((f' * g x - f x * g') / (g x)^2) x L := by
  sorry

lemma HasDerivAt.div'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {x : 𝕜}
    {f g : 𝕜 → 𝕜} {f' g' : 𝕜}
    (hf : HasDerivAt f f' x)
    (hg : HasDerivAt g g' x)
    (hx : g x ≠ 0) :
    HasDerivAt (fun y => f y / g y)
      ((f' * g x - f x * g') / (g x)^2) x := by
  sorry

lemma HasDerivWithinAt.div'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {s : Set 𝕜} {x : 𝕜}
    {f g : 𝕜 → 𝕜} {f' g' : 𝕜}
    (hf : HasDerivWithinAt f f' s x)
    (hg : HasDerivWithinAt g g' s x)
    (hx : g x ≠ 0) :
    HasDerivWithinAt (fun y => f y / g y)
      ((f' * g x - f x * g') / (g x)^2) s x := by
  sorry

lemma deriv_div'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    (f g : 𝕜 → 𝕜) (x : 𝕜) (hx : g x ≠ 0) :
    deriv (fun y => f y / g y) x =
      (deriv f x * g x - f x * deriv g x) / (g x)^2 := by
  sorry

lemma derivWithin_div'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    (f g : 𝕜 → 𝕜) (s : Set 𝕜) (x : 𝕜) (hx : g x ≠ 0) :
    derivWithin (fun y => f y / g y) s x =
      (derivWithin f s x * g x - f x * derivWithin g s x) / (g x)^2 := by
  sorry

lemma HasDerivAtFilter.pow'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {x : 𝕜} {L : Filter 𝕜} {n : ℕ}
    {f : 𝕜 → 𝕜} {f' : 𝕜}
    (hf : HasDerivAtFilter f f' x L) :
    HasDerivAtFilter (fun y => (f y)^n) (n * (f x)^(n-1) * f') x L := by
  sorry

lemma HasDerivAt.pow'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {x : 𝕜} {n : ℕ}
    {f : 𝕜 → 𝕜} {f' : 𝕜}
    (hf : HasDerivAt f f' x) :
    HasDerivAt (fun y => (f y)^n) (n * (f x)^(n-1) * f') x := by
  sorry

lemma HasDerivWithinAt.pow'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {s : Set 𝕜} {x : 𝕜} {n : ℕ}
    {f : 𝕜 → 𝕜} {f' : 𝕜}
    (hf : HasDerivWithinAt f f' s x) :
    HasDerivWithinAt (fun y => (f y)^n) (n * (f x)^(n-1) * f') s x := by
  sorry

lemma deriv_pow'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) (n : ℕ) :
    deriv (fun x => (f x)^n) =
      fun x => n * (f x)^(n-1) * deriv f x := by
  sorry

lemma derivWithin_pow'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) (n : ℕ) (s : Set 𝕜) :
    derivWithin (fun x => (f x)^n) s =
      fun x => n * (f x)^(n-1) * derivWithin f s x := by
  sorry

lemma HasDerivAt.neg'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f : 𝕜 → F} {f' : F} {x : 𝕜}
    (hf : HasDerivAt f f' x) :
    HasDerivAt (fun y => - f y) (- f') x := by
  sorry

lemma HasDerivWithinAt.neg'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {s : Set 𝕜} {x : 𝕜} {f : 𝕜 → F} {f' : F}
    (hf : HasDerivWithinAt f f' s x) :
    HasDerivWithinAt (fun y => - f y) (- f') s x := by
  sorry

lemma deriv_neg'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (f : 𝕜 → F) :
    deriv (fun x => - f x) = fun x => - deriv f x := by
  sorry

lemma derivWithin_neg'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (f : 𝕜 → F) (s : Set 𝕜) :
    derivWithin (fun x => - f x) s = fun x => - derivWithin f s x := by
  sorry

lemma HasDerivAt.add_const'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f : 𝕜 → F} {f' : F} {x : 𝕜} (c : F)
    (hf : HasDerivAt f f' x) :
    HasDerivAt (fun y => f y + c) f' x := by
  sorry

lemma HasDerivWithinAt.add_const'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {s : Set 𝕜} {f : 𝕜 → F} {f' : F} {x : 𝕜} (c : F)
    (hf : HasDerivWithinAt f f' s x) :
    HasDerivWithinAt (fun y => f y + c) f' s x := by
  sorry

lemma deriv_add_const'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (f : 𝕜 → F) (c : F) :
    deriv (fun x => f x + c) = fun x => deriv f x := by
  sorry

lemma derivWithin_add_const'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (f : 𝕜 → F) (c : F) (s : Set 𝕜) :
    derivWithin (fun x => f x + c) s = fun x => derivWithin f s x := by
  sorry

lemma HasDerivAt.const_add'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (c : F) {f : 𝕜 → F} {f' : F} {x : 𝕜}
    (hf : HasDerivAt f f' x) :
    HasDerivAt (fun y => c + f y) f' x := by
  sorry

lemma deriv_const_add'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (c : F) (f : 𝕜 → F) :
    deriv (fun x => c + f x) = fun x => deriv f x := by
  sorry

lemma derivWithin_const_add'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (c : F) (f : 𝕜 → F) (s : Set 𝕜) :
    derivWithin (fun x => c + f x) s = fun x => derivWithin f s x := by
  sorry

lemma deriv_zero_iff_const_on_connected
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {s : Set 𝕜} (hs : IsConnected s) (hs' : IsOpen s)
    {f : 𝕜 → F}
    (hderiv : ∀ x ∈ s, derivWithin f s x = 0) :
    ∀ x y ∈ s, f x = f y := by
  sorry

lemma deriv_eq_zero_on_open_of_derivWithin_eq_zero_on_open
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {f : 𝕜 → 𝕜} {s : Set 𝕜}
    (hs : IsOpen s) (hderiv : ∀ x ∈ s, derivWithin f s x = 0) :
    ∀ x ∈ s, deriv f x = 0 := by
  sorry

lemma derivWithin_eq_deriv_of_subset_closure
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {f : 𝕜 → 𝕜} {s t : Set 𝕜} {x : 𝕜}
    (hst : s ⊆ closure t) (hx : x ∈ interior t)
    (h : DifferentiableAt 𝕜 f x) :
    derivWithin f s x = deriv f x := by
  sorry

lemma derivWithin_congr_of_subset_closure
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {f g : 𝕜 → 𝕜} {s : Set 𝕜} {x : 𝕜}
    (hfg : EqOn f g s) (hs : IsClosed s) (hx : x ∈ s)
    (hf : DifferentiableWithinAt 𝕜 f s x)
    (hg : DifferentiableWithinAt 𝕜 g s x) :
    derivWithin f s x = derivWithin g s x := by
  sorry

lemma deriv_eq_zero_of_eventuallyEq_on_nhds
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {f g : 𝕜 → 𝕜} {x : 𝕜}
    (hfg : ∀ᶠ y in 𝓝 x, f y = g y)
    (hf : HasDerivAt f 0 x) :
    HasDerivAt g 0 x := by
  sorry

lemma deriv_comp_id'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) (x : 𝕜) :
    deriv (fun y => f y) x = deriv f x := by
  sorry

lemma derivWithin_comp_id'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) (s : Set 𝕜) (x : 𝕜) :
    derivWithin (fun y => f y) s x = derivWithin f s x := by
  sorry

lemma HasDerivAtFilter.sub'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {x : 𝕜} {L : Filter 𝕜}
    {f g : 𝕜 → 𝕜} {f' g' : 𝕜}
    (hf : HasDerivAtFilter f f' x L)
    (hg : HasDerivAtFilter g g' x L) :
    HasDerivAtFilter (fun y => f y - g y) (f' - g') x L := by
  sorry

lemma HasDerivWithinAt.sub'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {s : Set 𝕜} {x : 𝕜}
    {f g : 𝕜 → 𝕜} {f' g' : 𝕜}
    (hf : HasDerivWithinAt f f' s x)
    (hg : HasDerivWithinAt g g' s x) :
    HasDerivWithinAt (fun y => f y - g y) (f' - g') s x := by
  sorry

lemma HasDerivAt.sub'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {x : 𝕜}
    {f g : 𝕜 → 𝕜} {f' g' : 𝕜}
    (hf : HasDerivAt f f' x)
    (hg : HasDerivAt g g' x) :
    HasDerivAt (fun y => f y - g y) (f' - g') x := by
  sorry

lemma deriv_sub'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    (f g : 𝕜 → 𝕜) :
    deriv (fun x => f x - g x) = fun x => deriv f x - deriv g x := by
  sorry

lemma derivWithin_sub'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    (f g : 𝕜 → 𝕜) (s : Set 𝕜) :
    derivWithin (fun x => f x - g x) s = fun x => derivWithin f s x - derivWithin g s x := by
  sorry

lemma derivWithin_inter_eq_derivWithin_inter'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) (s t : Set 𝕜) (x : 𝕜) :
    derivWithin f (s ∩ t) x = derivWithin f (t ∩ s) x := by
  sorry

lemma derivWithin_union_open_of_disjoint
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {f : 𝕜 → 𝕜} {s t : Set 𝕜} {x : 𝕜}
    (hs : IsOpen s) (ht : IsOpen t) (hdisj : Disjoint s t)
    (hx : x ∈ s ∪ t)
    (hfs : DifferentiableWithinAt 𝕜 f s x)
    (hft : DifferentiableWithinAt 𝕜 f t x) :
    derivWithin f (s ∪ t) x =
      if hx' : x ∈ s then derivWithin f s x else derivWithin f t x := by
  sorry

lemma derivWithin_eq_zero_of_locally_constant
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {f : 𝕜 → 𝕜} {s : Set 𝕜}
    (hconst : ∀ x ∈ s, ∃ u ∈ 𝓝[s] x, ∀ y ∈ u, f y = f x) :
    ∀ x ∈ s, derivWithin f s x = 0 := by
  sorry

lemma deriv_eq_zero_of_locally_constant
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {f : 𝕜 → 𝕜}
    (hconst : ∀ x, ∃ u ∈ 𝓝 x, ∀ y ∈ u, f y = f x) :
    deriv f = fun _ => 0 := by
  sorry

lemma derivWithin_of_eqOn_closure
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {f g : 𝕜 → 𝕜} {s : Set 𝕜} {x : 𝕜}
    (hfg : EqOn f g (closure s))
    (hx : x ∈ s)
    (hf : DifferentiableWithinAt 𝕜 f s x)
    (hg : DifferentiableWithinAt 𝕜 g s x) :
    derivWithin f s x = derivWithin g s x := by
  sorry

lemma deriv_comp_mul_right
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    (a : 𝕜) (f : 𝕜 → 𝕜) :
    deriv (fun x => f (a * x)) =
      fun x => a * deriv f (a * x) := by
  sorry

lemma deriv_comp_mul_left
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    (a : 𝕜) (f : 𝕜 → 𝕜) :
    deriv (fun x => f (x * a)) =
      fun x => deriv f (x * a) * a := by
  sorry

lemma HasDerivAt.comp_affine'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    (a b : 𝕜) {f : 𝕜 → 𝕜} {f' : 𝕜} {x : 𝕜}
    (hf : HasDerivAt f f' (a * x + b)) :
    HasDerivAt (fun y => f (a * y + b)) (a * f') x := by
  sorry

lemma deriv_comp_affine'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    (a b : 𝕜) (f : 𝕜 → 𝕜) :
    deriv (fun x => f (a * x + b)) =
      fun x => a * deriv f (a * x + b) := by
  sorry

lemma derivWithin_comp_affine'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    (a b : 𝕜) (f : 𝕜 → 𝕜) (s : Set 𝕜) :
    derivWithin (fun x => f (a * x + b)) s =
      fun x => a * derivWithin f ((fun y => a * y + b) '' s) (a * x + b) := by
  sorry

lemma deriv_iterate_succ
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) (n : ℕ) (x : 𝕜)
    (hf : ∀ k ≤ n, DifferentiableAt 𝕜 (fun y => (f^[k]) y) x) :
    deriv (fun y => (f^[n.succ]) y) x =
      deriv (fun y => f (f^[n] y)) x := by
  sorry

lemma HasDerivAtFilter.abs
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {x : 𝕜} {L : Filter 𝕜}
    {f : 𝕜 → 𝕜} {f' : 𝕜}
    (hf : HasDerivAtFilter f f' x L)
    (hx : f x ≠ 0) :
    HasDerivAtFilter (fun y => ‖f y‖) (Real.sign (f x) * f') x L := by
  sorry

lemma HasDerivAt.abs
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {x : 𝕜}
    {f : 𝕜 → 𝕜} {f' : 𝕜}
    (hf : HasDerivAt f f' x)
    (hx : f x ≠ 0) :
    HasDerivAt (fun y => ‖f y‖) (Real.sign (f x) * f') x := by
  sorry

lemma deriv_abs'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) (x : 𝕜) (hx : f x ≠ 0) :
    deriv (fun y => ‖f y‖) x = Real.sign (f x) * deriv f x := by
  sorry

lemma derivWithin_abs'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) (s : Set 𝕜) (x : 𝕜) (hx : f x ≠ 0) :
    derivWithin (fun y => ‖f y‖) s x =
      Real.sign (f x) * derivWithin f s x := by
  sorry

lemma HasDerivAt.log'
    {𝕜 : Type*} [IsROrC 𝕜]
    {f : 𝕜 → 𝕜} {f' : 𝕜} {x : 𝕜}
    (hf : HasDerivAt f f' x)
    (hx : f x ≠ 0) :
    HasDerivAt (fun y => Complex.log (f y)) (f' / f x) x := by
  sorry

lemma deriv_log'
    {𝕜 : Type*} [IsROrC 𝕜]
    (f : 𝕜 → 𝕜) (x : 𝕜) (hx : f x ≠ 0) :
    deriv (fun y => Complex.log (f y)) x =
      deriv f x / f x := by
  sorry

lemma HasDerivAt.exp'
    {𝕜 : Type*} [IsROrC 𝕜]
    {f : 𝕜 → 𝕜} {f' : 𝕜} {x : 𝕜}
    (hf : HasDerivAt f f' x) :
    HasDerivAt (fun y => Complex.exp (f y)) (Complex.exp (f x) * f') x := by
  sorry

lemma deriv_exp'
    {𝕜 : Type*} [IsROrC 𝕜]
    (f : 𝕜 → 𝕜) :
    deriv (fun x => Complex.exp (f x)) =
      fun x => Complex.exp (f x) * deriv f x := by
  sorry

lemma derivWithin_exp'
    {𝕜 : Type*} [IsROrC 𝕜]
    (f : 𝕜 → 𝕜) (s : Set 𝕜) :
    derivWithin (fun x => Complex.exp (f x)) s =
      fun x => Complex.exp (f x) * derivWithin f s x := by
  sorry

lemma deriv_id_on_interval
    (a b : ℝ) :
    derivWithin (fun x : ℝ => x) (Set.Icc a b) =
      fun _ => (1 : ℝ) := by
  sorry

lemma derivWithin_id_Icc
    (a b x : ℝ) :
    derivWithin (fun y : ℝ => y) (Set.Icc a b) x = (1 : ℝ) := by
  sorry

lemma derivWithin_id_Ioo
    (a b x : ℝ) :
    derivWithin (fun y : ℝ => y) (Set.Ioo a b) x = (1 : ℝ) := by
  sorry

lemma derivWithin_id_singleton
    (x : ℝ) :
    derivWithin (fun y : ℝ => y) ({x} : Set ℝ) x = (0 : ℝ) := by
  sorry

lemma derivWithin_inter_self
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) (s : Set 𝕜) (x : 𝕜) :
    derivWithin f (s ∩ s) x = derivWithin f s x := by
  sorry

lemma derivWithin_univ_eq_deriv'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) (x : 𝕜) :
    derivWithin f Set.univ x = deriv f x := by
  sorry

lemma derivWithin_empty
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) :
    derivWithin f (∅ : Set 𝕜) = fun _ => 0 := by
  sorry

lemma deriv_eq_zero_of_subsingleton_domain
    {𝕜 : Type*} [NontriviallyNormedField 𝕜] [Subsingleton 𝕜]
    (f : 𝕜 → 𝕜) :
    deriv f = fun _ => 0 := by
  sorry

lemma derivWithin_eq_zero_of_subsingleton_domain
    {𝕜 : Type*} [NontriviallyNormedField 𝕜] [Subsingleton 𝕜]
    (f : 𝕜 → 𝕜) (s : Set 𝕜) :
    derivWithin f s = fun _ => 0 := by
  sorry
