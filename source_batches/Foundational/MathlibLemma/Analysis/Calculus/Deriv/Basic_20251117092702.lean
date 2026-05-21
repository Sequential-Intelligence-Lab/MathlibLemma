import Mathlib

lemma HasDerivAtFilter.comp_left
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    {F G : Type _} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {f : 𝕜 → F} {g : F → G} {f' : F} {g' : F →L[𝕜] G}
    {x : 𝕜} {L : Filter 𝕜}
    (hg : HasFDerivAt g g' (f x))
    (hf : HasDerivAtFilter f f' x L) :
    HasDerivAtFilter (fun t ↦ g (f t)) (g' f') x L := by
  sorry

lemma HasDerivAtFilter.comp_right
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    {F G : Type _} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {f : 𝕜 → F} {g : 𝕜 → 𝕜} {f' : F} {g' : 𝕜}
    {x : 𝕜} {L : Filter 𝕜}
    (hf : HasDerivAtFilter f f' (g x) (L.map g))
    (hg : HasDerivAtFilter g g' x L) :
    HasDerivAtFilter (fun t ↦ f (g t)) (g' • f') x L := by
  sorry

lemma HasDerivAt.comp_left'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    {F G : Type _} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {f : 𝕜 → F} {g : F → G} {f' : F} {g' : F →L[𝕜] G}
    {x : 𝕜}
    (hg : HasFDerivAt g g' (f x))
    (hf : HasDerivAt f f' x) :
    HasDerivAt (fun t ↦ g (f t)) (g' f') x := by
  sorry

lemma HasDerivAt.comp_right'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    {F : Type _} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f : 𝕜 → F} {g : 𝕜 → 𝕜} {f' : F} {g' : 𝕜}
    {x : 𝕜}
    (hf : HasDerivAt f f' (g x))
    (hg : HasDerivAt g g' x) :
    HasDerivAt (fun t ↦ f (g t)) (g' • f') x := by
  sorry

lemma HasDerivWithinAt.comp_left'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    {F G : Type _} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {s : Set 𝕜} {x : 𝕜}
    {f : 𝕜 → F} {g : F → G} {f' : F} {g' : F →L[𝕜] G}
    (hg : HasFDerivAt g g' (f x))
    (hf : HasDerivWithinAt f f' s x) :
    HasDerivWithinAt (fun t ↦ g (f t)) (g' f') s x := by
  sorry

lemma HasDerivWithinAt.comp_right'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    {F : Type _} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {s : Set 𝕜} {x : 𝕜}
    {f : 𝕜 → F} {g : 𝕜 → 𝕜} {f' : F} {g' : 𝕜}
    (hf : HasDerivWithinAt f f' (g ⁻¹' s) (g x))
    (hg : HasDerivWithinAt g g' s x) :
    HasDerivWithinAt (fun t ↦ f (g t)) (g' • f') s x := by
  sorry

lemma HasStrictDerivAt.comp_left'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    {F G : Type _} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {f : 𝕜 → F} {g : F → G} {f' : F} {g' : F →L[𝕜] G}
    {x : 𝕜}
    (hg : HasStrictFDerivAt g g' (f x))
    (hf : HasStrictDerivAt f f' x) :
    HasStrictDerivAt (fun t ↦ g (f t)) (g' f') x := by
  sorry

lemma HasStrictDerivAt.comp_right'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    {F : Type _} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f : 𝕜 → F} {g : 𝕜 → 𝕜} {f' : F} {g' : 𝕜}
    {x : 𝕜}
    (hf : HasStrictDerivAt f f' (g x))
    (hg : HasStrictDerivAt g g' x) :
    HasStrictDerivAt (fun t ↦ f (g t)) (g' • f') x := by
  sorry

lemma HasDerivAtFilter.smul_const
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    {F : Type _} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f : 𝕜 → 𝕜} {f' : 𝕜} {x : 𝕜} {L : Filter 𝕜}
    {c : F}
    (hf : HasDerivAtFilter f f' x L) :
    HasDerivAtFilter (fun t ↦ f t • c) (f' • c) x L := by
  sorry

lemma HasDerivAt.smul_const'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    {F : Type _} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f : 𝕜 → 𝕜} {f' : 𝕜} {x : 𝕜}
    {c : F}
    (hf : HasDerivAt f f' x) :
    HasDerivAt (fun t ↦ f t • c) (f' • c) x := by
  sorry

lemma HasDerivWithinAt.smul_const'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    {F : Type _} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f : 𝕜 → 𝕜} {f' : 𝕜} {x : 𝕜} {s : Set 𝕜}
    {c : F}
    (hf : HasDerivWithinAt f f' s x) :
    HasDerivWithinAt (fun t ↦ f t • c) (f' • c) s x := by
  sorry

lemma HasDerivAtFilter.const_smul'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    {F : Type _} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f : 𝕜 → F} {f' : F} {x : 𝕜} {L : Filter 𝕜}
    {c : 𝕜}
    (hf : HasDerivAtFilter f f' x L) :
    HasDerivAtFilter (fun t ↦ c • f t) (c • f') x L := by
  sorry

lemma HasDerivAt.const_smul'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    {F : Type _} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f : 𝕜 → F} {f' : F} {x : 𝕜} {c : 𝕜}
    (hf : HasDerivAt f f' x) :
    HasDerivAt (fun t ↦ c • f t) (c • f') x := by
  sorry

lemma HasDerivWithinAt.const_smul'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    {F : Type _} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f : 𝕜 → F} {f' : F} {x : 𝕜} {s : Set 𝕜} {c : 𝕜}
    (hf : HasDerivWithinAt f f' s x) :
    HasDerivWithinAt (fun t ↦ c • f t) (c • f') s x := by
  sorry

lemma deriv_smul_const'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    {F : Type _} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (f : 𝕜 → 𝕜) (c : F) :
    deriv (fun t ↦ f t • c) = fun x ↦ deriv f x • c := by
  sorry

lemma deriv_const_smul'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    {F : Type _} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (c : 𝕜) (f : 𝕜 → F) :
    deriv (fun t ↦ c • f t) = fun x ↦ c • deriv f x := by
  sorry

lemma derivWithin_smul_const'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    {F : Type _} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (f : 𝕜 → 𝕜) (s : Set 𝕜) (c : F) :
    derivWithin (fun t ↦ f t • c) s = fun x ↦ derivWithin f s x • c := by
  sorry

lemma derivWithin_const_smul'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    {F : Type _} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (c : 𝕜) (f : 𝕜 → F) (s : Set 𝕜) :
    derivWithin (fun t ↦ c • f t) s = fun x ↦ c • derivWithin f s x := by
  sorry

lemma derivWithin_id_eq_zero_of_notUniqueDiff
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    (s : Set 𝕜) (x : 𝕜)
    (h : ¬ UniqueDiffWithinAt 𝕜 s x) :
    derivWithin (fun y => y) s x = 0 := by
  sorry

lemma HasDerivAtFilter.sub_const
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    {f : 𝕜 → 𝕜} {f' c : 𝕜} {x : 𝕜} {L : Filter 𝕜}
    (hf : HasDerivAtFilter f f' x L) :
    HasDerivAtFilter (fun t ↦ f t - c) f' x L := by
  sorry

lemma HasDerivAtFilter.const_sub'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    {f : 𝕜 → 𝕜} {f' c : 𝕜} {x : 𝕜} {L : Filter 𝕜}
    (hf : HasDerivAtFilter f f' x L) :
    HasDerivAtFilter (fun t ↦ c - f t) (-f') x L := by
  sorry

lemma HasDerivAt.sub_const'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    {f : 𝕜 → 𝕜} {f' c : 𝕜} {x : 𝕜}
    (hf : HasDerivAt f f' x) :
    HasDerivAt (fun t ↦ f t - c) f' x := by
  sorry

lemma HasDerivAt.const_sub'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    {f : 𝕜 → 𝕜} {f' c : 𝕜} {x : 𝕜}
    (hf : HasDerivAt f f' x) :
    HasDerivAt (fun t ↦ c - f t) (-f') x := by
  sorry

lemma HasDerivWithinAt.sub_const'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    {f : 𝕜 → 𝕜} {f' c : 𝕜} {x : 𝕜} {s : Set 𝕜}
    (hf : HasDerivWithinAt f f' s x) :
    HasDerivWithinAt (fun t ↦ f t - c) f' s x := by
  sorry

lemma HasDerivWithinAt.const_sub'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    {f : 𝕜 → 𝕜} {f' c : 𝕜} {x : 𝕜} {s : Set 𝕜}
    (hf : HasDerivWithinAt f f' s x) :
    HasDerivWithinAt (fun t ↦ c - f t) (-f') s x := by
  sorry

lemma deriv_sub_const'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) (c : 𝕜) :
    deriv (fun t ↦ f t - c) = deriv f := by
  sorry

lemma deriv_const_sub'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    (c : 𝕜) (f : 𝕜 → 𝕜) :
    deriv (fun t ↦ c - f t) = fun x ↦ - deriv f x := by
  sorry

lemma derivWithin_sub_const'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) (s : Set 𝕜) (c : 𝕜) :
    derivWithin (fun t ↦ f t - c) s = derivWithin f s := by
  sorry

lemma derivWithin_const_sub'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    (c : 𝕜) (f : 𝕜 → 𝕜) (s : Set 𝕜) :
    derivWithin (fun t ↦ c - f t) s = fun x ↦ - derivWithin f s x := by
  sorry

lemma derivWithin_eq_zero_of_eqOn
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    {f g : 𝕜 → 𝕜} {s : Set 𝕜} {x : 𝕜}
    (hfg : EqOn f g s)
    (hx : x ∈ s)
    (hg : derivWithin g s x = 0) :
    derivWithin f s x = 0 := by
  sorry

lemma derivWithin_eq_deriv_of_subset_closure
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) {s : Set 𝕜} {x : 𝕜}
    (hs : s ∈ 𝓝 x)
    (hUD : UniqueDiffWithinAt 𝕜 s x) :
    derivWithin f s x = deriv f x := by
  sorry

lemma derivWithin_eq_deriv_of_closed
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) {s : Set 𝕜} {x : 𝕜}
    (hs : IsClosed s) (hx : x ∈ s) :
    derivWithin f s x = deriv f x := by
  sorry

lemma derivWithin_eq_deriv_of_nhdsWithin_eq_nhds
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) {s : Set 𝕜} {x : 𝕜}
    (h : 𝓝[s] x = 𝓝 x) :
    derivWithin f s x = deriv f x := by
  sorry

lemma derivWithin_eq_deriv_of_subset_of_uniqueDiff
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) {s t : Set 𝕜} {x : 𝕜}
    (hst : s ⊆ t)
    (ht : t ∈ 𝓝 x)
    (hUD : UniqueDiffWithinAt 𝕜 s x) :
    derivWithin f s x = derivWithin f t x := by
  sorry

lemma derivWithin_inter_closedBall
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) (x : 𝕜) (r : ℝ) :
    derivWithin f (closedBall x r) x = derivWithin f (Icc (x - r) (x + r)) x := by
  sorry

lemma HasDerivAtFilter.mul'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    {f g : 𝕜 → 𝕜} {f' g' : 𝕜} {x : 𝕜} {L : Filter 𝕜}
    (hf : HasDerivAtFilter f f' x L)
    (hg : HasDerivAtFilter g g' x L) :
    HasDerivAtFilter (fun t ↦ f t * g t) (f' * g x + f x * g') x L := by
  sorry

lemma HasDerivAt.mul'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    {f g : 𝕜 → 𝕜} {f' g' : 𝕜} {x : 𝕜}
    (hf : HasDerivAt f f' x)
    (hg : HasDerivAt g g' x) :
    HasDerivAt (fun t ↦ f t * g t) (f' * g x + f x * g') x := by
  sorry

lemma HasDerivWithinAt.mul'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    {f g : 𝕜 → 𝕜} {f' g' : 𝕜} {x : 𝕜} {s : Set 𝕜}
    (hf : HasDerivWithinAt f f' s x)
    (hg : HasDerivWithinAt g g' s x) :
    HasDerivWithinAt (fun t ↦ f t * g t) (f' * g x + f x * g') s x := by
  sorry

lemma deriv_mul'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    (f g : 𝕜 → 𝕜) :
    deriv (fun t ↦ f t * g t)
      = fun x ↦ deriv f x * g x + f x * deriv g x := by
  sorry

lemma derivWithin_mul'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    (f g : 𝕜 → 𝕜) (s : Set 𝕜) :
    derivWithin (fun t ↦ f t * g t) s
      = fun x ↦ derivWithin f s x * g x + f x * derivWithin g s x := by
  sorry

lemma HasDerivAtFilter.inv'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    {f : 𝕜 → 𝕜} {f' : 𝕜} {x : 𝕜} {L : Filter 𝕜}
    (hf : HasDerivAtFilter f f' x L) (hx : f x ≠ 0) :
    HasDerivAtFilter (fun t ↦ (f t)⁻¹) (- f' / (f x)^2) x L := by
  sorry

lemma HasDerivAt.inv'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    {f : 𝕜 → 𝕜} {f' : 𝕜} {x : 𝕜}
    (hf : HasDerivAt f f' x) (hx : f x ≠ 0) :
    HasDerivAt (fun t ↦ (f t)⁻¹) (- f' / (f x)^2) x := by
  sorry

lemma HasDerivWithinAt.inv'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    {f : 𝕜 → 𝕜} {f' : 𝕜} {x : 𝕜} {s : Set 𝕜}
    (hf : HasDerivWithinAt f f' s x) (hx : f x ≠ 0) :
    HasDerivWithinAt (fun t ↦ (f t)⁻¹) (- f' / (f x)^2) s x := by
  sorry

lemma deriv_inv'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) :
    deriv (fun t ↦ (f t)⁻¹)
      = fun x ↦ - deriv f x / (f x)^2 := by
  sorry

lemma derivWithin_inv'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) (s : Set 𝕜) :
    derivWithin (fun t ↦ (f t)⁻¹) s
      = fun x ↦ - derivWithin f s x / (f x)^2 := by
  sorry

lemma deriv_pow'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) (n : ℕ) :
    deriv (fun t ↦ (f t)^n)
      = fun x ↦ n * (f x)^(n-1) * deriv f x := by
  sorry

lemma derivWithin_pow'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) (s : Set 𝕜) (n : ℕ) :
    derivWithin (fun t ↦ (f t)^n) s
      = fun x ↦ n * (f x)^(n-1) * derivWithin f s x := by
  sorry

lemma HasDerivAtFilter.comp₂
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    {F G H : Type _}
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    [NormedAddCommGroup H] [NormedSpace 𝕜 H]
    {f : 𝕜 → F} {g : 𝕜 → G} {f' : F} {g' : G} {x : 𝕜} {L : Filter 𝕜}
    {φ : F → G → H} {φ₁ : F →L[𝕜] H} {φ₂ : G →L[𝕜] H}
    (hφ : HasFDerivAt (fun p : F × G ↦ φ p.1 p.2)
            (ContinuousLinearMap.coprod φ₁ φ₂) (f x, g x))
    (hf : HasDerivAtFilter f f' x L) (hg : HasDerivAtFilter g g' x L) :
    HasDerivAtFilter (fun t ↦ φ (f t) (g t)) (φ₁ f' + φ₂ g') x L := by
  sorry

lemma HasDerivAt.comp₂
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    {F G H : Type _}
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    [NormedAddCommGroup H] [NormedSpace 𝕜 H]
    {f : 𝕜 → F} {g : 𝕜 → G} {f' : F} {g' : G} {x : 𝕜}
    {φ : F → G → H} {φ₁ : F →L[𝕜] H} {φ₂ : G →L[𝕜] H}
    (hφ : HasFDerivAt (fun p : F × G ↦ φ p.1 p.2)
            (ContinuousLinearMap.coprod φ₁ φ₂) (f x, g x))
    (hf : HasDerivAt f f' x) (hg : HasDerivAt g g' x) :
    HasDerivAt (fun t ↦ φ (f t) (g t)) (φ₁ f' + φ₂ g') x := by
  sorry

lemma derivWithin_comp_self
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) (s : Set 𝕜) :
    derivWithin (fun x ↦ f x) s = derivWithin f s := by
  sorry

lemma deriv_comp_self
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) :
    deriv (fun x ↦ f x) = deriv f := by
  sorry

lemma derivFilter_const_mul'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    {L : Filter 𝕜}
    (c : 𝕜) (f : 𝕜 → 𝕜) {x : 𝕜}
    (hf : HasDerivAtFilter f (deriv f x) x L) :
    HasDerivAtFilter (fun y ↦ c * f y) (c * deriv f x) x L := by
  sorry

lemma derivWithin_neg'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) (s : Set 𝕜) :
    derivWithin (fun x ↦ - f x) s = fun x ↦ - derivWithin f s x := by
  sorry

lemma deriv_neg'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) :
    deriv (fun x ↦ - f x) = fun x ↦ - deriv f x := by
  sorry

lemma HasDerivAtFilter.neg'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    {f : 𝕜 → 𝕜} {f' : 𝕜} {x : 𝕜} {L : Filter 𝕜}
    (hf : HasDerivAtFilter f f' x L) :
    HasDerivAtFilter (fun t ↦ - f t) (- f') x L := by
  sorry

lemma HasDerivAt.neg'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    {f : 𝕜 → 𝕜} {f' : 𝕜} {x : 𝕜}
    (hf : HasDerivAt f f' x) :
    HasDerivAt (fun t ↦ - f t) (- f') x := by
  sorry

lemma HasDerivWithinAt.neg'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    {f : 𝕜 → 𝕜} {f' : 𝕜} {x : 𝕜} {s : Set 𝕜}
    (hf : HasDerivWithinAt f f' s x) :
    HasDerivWithinAt (fun t ↦ - f t) (- f') s x := by
  sorry

lemma HasDerivAtFilter.add'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    {f g : 𝕜 → 𝕜} {f' g' : 𝕜} {x : 𝕜} {L : Filter 𝕜}
    (hf : HasDerivAtFilter f f' x L)
    (hg : HasDerivAtFilter g g' x L) :
    HasDerivAtFilter (fun t ↦ f t + g t) (f' + g') x L := by
  sorry

lemma HasDerivAt.add'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    {f g : 𝕜 → 𝕜} {f' g' : 𝕜} {x : 𝕜}
    (hf : HasDerivAt f f' x) (hg : HasDerivAt g g' x) :
    HasDerivAt (fun t ↦ f t + g t) (f' + g') x := by
  sorry

lemma HasDerivWithinAt.add'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    {f g : 𝕜 → 𝕜} {f' g' : 𝕜} {x : 𝕜} {s : Set 𝕜}
    (hf : HasDerivWithinAt f f' s x)
    (hg : HasDerivWithinAt g g' s x) :
    HasDerivWithinAt (fun t ↦ f t + g t) (f' + g') s x := by
  sorry

lemma deriv_add'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    (f g : 𝕜 → 𝕜) :
    deriv (fun t ↦ f t + g t) = fun x ↦ deriv f x + deriv g x := by
  sorry

lemma derivWithin_add'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    (f g : 𝕜 → 𝕜) (s : Set 𝕜) :
    derivWithin (fun t ↦ f t + g t) s
      = fun x ↦ derivWithin f s x + derivWithin g s x := by
  sorry

lemma deriv_sub'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    (f g : 𝕜 → 𝕜) :
    deriv (fun t ↦ f t - g t) = fun x ↦ deriv f x - deriv g x := by
  sorry

lemma derivWithin_sub'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    (f g : 𝕜 → 𝕜) (s : Set 𝕜) :
    derivWithin (fun t ↦ f t - g t) s
      = fun x ↦ derivWithin f s x - derivWithin g s x := by
  sorry

lemma deriv_comp'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    (f g : 𝕜 → 𝕜) :
    deriv (fun x ↦ f (g x))
      = fun x ↦ deriv f (g x) * deriv g x := by
  sorry

lemma derivWithin_comp'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    (f g : 𝕜 → 𝕜) (s : Set 𝕜) :
    derivWithin (fun x ↦ f (g x)) s
      = fun x ↦ derivWithin f (g '' s) (g x) * derivWithin g s x := by
  sorry

lemma derivFilter_unique
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) {x : 𝕜} {L : Filter 𝕜}
    {f₁ f₂ : 𝕜}
    (h₁ : HasDerivAtFilter f f₁ x L)
    (h₂ : HasDerivAtFilter f f₂ x L) :
    f₁ = f₂ := by
  sorry

lemma derivWithin_singleton_eq_zero
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) (x : 𝕜) :
    derivWithin f {x} x = 0 := by
  sorry

lemma derivWithin_eq_zero_of_locallyConstant
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    {f : 𝕜 → 𝕜} {s : Set 𝕜} {x : 𝕜}
    (h : ∀ᶠ y in 𝓝[s] x, f y = f x) :
    derivWithin f s x = 0 := by
  sorry

lemma deriv_eq_zero_of_locallyConstant
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    {f : 𝕜 → 𝕜} {x : 𝕜}
    (h : ∀ᶠ y in 𝓝 x, f y = f x) :
    deriv f x = 0 := by
  sorry

lemma deriv_eq_zero_of_eqOn_interval
    {𝕜 : Type _} [NontriviallyNormedField 𝕜] [LinearOrder 𝕜]
    (f : 𝕜 → 𝕜) {a b x : 𝕜} (hax : a < x) (hxb : x < b)
    (h : EqOn f (fun _ ↦ f x) (Icc a b)) :
    deriv f x = 0 := by
  sorry

lemma derivWithin_eq_zero_of_eqOn_neighborhood
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    (f g : 𝕜 → 𝕜) {s : Set 𝕜} {x : 𝕜}
    (hfg : ∀ᶠ y in 𝓝[s] x, f y = g y)
    (hg : derivWithin g s x = 0) :
    derivWithin f s x = 0 := by
  sorry

lemma derivWithin_eq_of_eqOn
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    (f g : 𝕜 → 𝕜) {s : Set 𝕜} {x : 𝕜}
    (hfg : EqOn f g s)
    (hx : x ∈ s)
    (hf : DifferentiableWithinAt 𝕜 f s x)
    (hg : DifferentiableWithinAt 𝕜 g s x) :
    derivWithin f s x = derivWithin g s x := by
  sorry

lemma derivWithin_mono_nhdsWithin'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) {s t : Set 𝕜} {x : 𝕜}
    (hst : 𝓝[s] x ≤ 𝓝[t] x)
    (hUD : UniqueDiffWithinAt 𝕜 s x)
    (hf : DifferentiableWithinAt 𝕜 f t x) :
    derivWithin f s x = derivWithin f t x := by
  sorry

lemma derivWithin_comp_of_eqOn
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    (f g : 𝕜 → 𝕜) (s : Set 𝕜) {x : 𝕜}
    (h : EqOn g id s) :
    derivWithin (fun t ↦ f (g t)) s x = derivWithin f s x := by
  sorry

lemma derivWithin_eq_zero_of_notAccPt'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) {s : Set 𝕜} {x : 𝕜}
    (h : ¬ AccPt x (𝓟 s)) :
    derivWithin f s x = 0 := by
  sorry

lemma derivWithin_eq_zero_of_isolated_point
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) {s : Set 𝕜} {x : 𝕜}
    (h : IsClosed s) (hx : x ∈ s) (hiso : {x}ᶜ ∩ s ∈ 𝓝[{x}ᶜ] x) :
    derivWithin f s x = 0 := by
  sorry

lemma derivWithin_compl_singleton
    {𝕜 : Type _} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) (x : 𝕜) :
    derivWithin f ({x}ᶜ) x = deriv f x := by
  sorry

lemma derivWithin_Icc_of_le
    {𝕜 : Type _} [NontriviallyNormedField 𝕜] [LinearOrder 𝕜]
    (f : 𝕜 → 𝕜) {a b x : 𝕜}
    (hx : a ≤ x) (hx' : x ≤ b) :
    derivWithin f (Icc a b) x = derivWithin f (Icc a x) x := by
  sorry

lemma derivWithin_Icc_of_ge
    {𝕜 : Type _} [NontriviallyNormedField 𝕜] [LinearOrder 𝕜]
    (f : 𝕜 → 𝕜) {a b x : 𝕜}
    (hx : a ≤ x) (hx' : x ≤ b) :
    derivWithin f (Icc a b) x = derivWithin f (Icc x b) x := by
  sorry

lemma derivWithin_Ioi_eq_deriv_Ici'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜] [LinearOrder 𝕜]
    (f : 𝕜 → 𝕜) (x : 𝕜) :
    derivWithin f (Ioi x) x = derivWithin f (Ici x) x := by
  sorry

lemma derivWithin_Iio_eq_deriv_Iic'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜] [LinearOrder 𝕜]
    (f : 𝕜 → 𝕜) (x : 𝕜) :
    derivWithin f (Iio x) x = derivWithin f (Iic x) x := by
  sorry

lemma deriv_abs'
    {𝕜 : Type _} [NontriviallyNormedField 𝕜] [IsROrC 𝕜] :
    deriv (fun x : 𝕜 ↦ ‖x‖) = fun x ↦ (x / ‖x‖) := by
  sorry

lemma derivWithin_abs_real
    (f : ℝ → ℝ) (s : Set ℝ) :
    derivWithin (fun x ↦ |f x|) s
      = fun x ↦ sign (f x) * derivWithin f s x := by
  sorry

lemma deriv_abs_real :
    deriv (fun x : ℝ ↦ |x|) = fun x ↦ sign x := by
  sorry

lemma deriv_max_const
    (f : ℝ → ℝ) (c : ℝ) :
    deriv (fun x ↦ max (f x) c)
      = fun x ↦ if f x ≤ c then 0 else deriv f x := by
  sorry

lemma deriv_min_const
    (f : ℝ → ℝ) (c : ℝ) :
    deriv (fun x ↦ min (f x) c)
      = fun x ↦ if c ≤ f x then 0 else deriv f x := by
  sorry

lemma HasDerivAtFilter.norm_sq
    {𝕜 : Type _} [IsROrC 𝕜]
    {f : 𝕜 → 𝕜} {f' : 𝕜} {x : 𝕜} {L : Filter 𝕜}
    (hf : HasDerivAtFilter f f' x L) :
    HasDerivAtFilter (fun t ↦ ‖f t‖^2) (2 * re (conj (f x) * f')) x L := by
  sorry

lemma deriv_norm_sq
    {𝕜 : Type _} [IsROrC 𝕜] :
    deriv (fun x : 𝕜 ↦ ‖x‖^2)
      = fun x ↦ 2 * re (conj x * 1) := by
  sorry

lemma derivWithin_norm_sq
    {𝕜 : Type _} [IsROrC 𝕜]
    (f : 𝕜 → 𝕜) (s : Set 𝕜) :
    derivWithin (fun x ↦ ‖f x‖^2) s
      = fun x ↦ 2 * re (conj (f x) * derivWithin f s x) := by
  sorry

lemma deriv_comp_mul_left
    (f : ℝ → ℝ) (a : ℝ) :
    deriv (fun x ↦ f (a * x))
      = fun x ↦ a * deriv f (a * x) := by
  sorry

lemma deriv_comp_mul_right
    (f : ℝ → ℝ) (a : ℝ) :
    deriv (fun x ↦ f (x * a))
      = fun x ↦ a * deriv f (x * a) := by
  sorry

lemma derivWithin_comp_mul_left
    (f : ℝ → ℝ) (a : ℝ) (s : Set ℝ) :
    derivWithin (fun x ↦ f (a * x)) s
      = fun x ↦ a * derivWithin f (a • s) (a * x) := by
  sorry

lemma derivWithin_comp_mul_right
    (f : ℝ → ℝ) (a : ℝ) (s : Set ℝ) :
    derivWithin (fun x ↦ f (x * a)) s
      = fun x ↦ a * derivWithin f (s • {a}) (x * a) := by
  sorry

lemma deriv_comp_add_const
    (f : ℝ → ℝ) (a : ℝ) :
    deriv (fun x ↦ f (x + a))
      = fun x ↦ deriv f (x + a) := by
  sorry

lemma derivWithin_comp_add_const
    (f : ℝ → ℝ) (a : ℝ) (s : Set ℝ) :
    derivWithin (fun x ↦ f (x + a)) s
      = fun x ↦ derivWithin f (s +ᵥ {a}) (x + a) := by
  sorry

lemma deriv_comp_sub_const
    (f : ℝ → ℝ) (a : ℝ) :
    deriv (fun x ↦ f (x - a))
      = fun x ↦ deriv f (x - a) := by
  sorry

lemma derivWithin_comp_sub_const
    (f : ℝ → ℝ) (a : ℝ) (s : Set ℝ) :
    derivWithin (fun x ↦ f (x - a)) s
      = fun x ↦ derivWithin f (s +ᵥ {-a}) (x - a) := by
  sorry

lemma deriv_iterate
    (f : ℝ → ℝ) (n : ℕ) :
    deriv (fun x ↦ (Nat.iterate f n) x)
      = fun x ↦ (Nat.iterate (fun g y ↦ deriv f (g y) * g y) n) (fun _ ↦ 1) x := by
  sorry

lemma derivWithin_iterate
    (f : ℝ → ℝ) (n : ℕ) (s : Set ℝ) :
    derivWithin (fun x ↦ (Nat.iterate f n) x) s
      = fun x ↦
        (Nat.iterate (fun g y ↦ derivWithin f s (g y) * g y) n) (fun _ ↦ 1) x := by
  sorry
