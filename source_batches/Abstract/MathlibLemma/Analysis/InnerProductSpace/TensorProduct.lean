import Mathlib

lemma TensorProduct.inner_tmul_left
    {𝕜 E F : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (x x' : E) (y : F) :
    inner 𝕜 (x ⊗ₜ[𝕜] y) (x' ⊗ₜ[𝕜] y) = inner 𝕜 x x' * ‖y‖^2 := by
  sorry

lemma TensorProduct.inner_tmul_right
    {𝕜 E F : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (x : E) (y y' : F) :
    inner 𝕜 (x ⊗ₜ[𝕜] y) (x ⊗ₜ[𝕜] y') = ‖x‖^2 * inner 𝕜 y y' := by
  sorry

lemma TensorProduct.inner_tmul_tmul_real
    {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [NormedAddCommGroup F] [InnerProductSpace ℝ F]
    (x x' : E) (y y' : F) :
    inner ℝ (x ⊗ₜ y) (x' ⊗ₜ y') =
      inner ℝ x x' * inner ℝ y y' := by
  sorry

lemma TensorProduct.inner_map_left_tmul
    {𝕜 E F G : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    [NormedAddCommGroup G] [InnerProductSpace 𝕜 G]
    (f : E →ₗᵢ[𝕜] G) (x x' : E) (y y' : F) :
    inner 𝕜 (TensorProduct.map f.toLinearMap LinearMap.id (x ⊗ₜ y))
      (TensorProduct.map f.toLinearMap LinearMap.id (x' ⊗ₜ y')) =
      inner 𝕜 x x' * inner 𝕜 y y' := by
  sorry

lemma TensorProduct.inner_map_right_tmul
    {𝕜 E F H : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    [NormedAddCommGroup H] [InnerProductSpace 𝕜 H]
    (g : F →ₗᵢ[𝕜] H) (x x' : E) (y y' : F) :
    inner 𝕜 (TensorProduct.map LinearMap.id g.toLinearMap (x ⊗ₜ y))
      (TensorProduct.map LinearMap.id g.toLinearMap (x' ⊗ₜ y')) =
      inner 𝕜 x x' * inner 𝕜 y y' := by
  sorry

lemma TensorProduct.inner_tmul_smul_left
    {𝕜 E F : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (a : 𝕜) (x x' : E) (y y' : F) :
    inner 𝕜 ((a • x) ⊗ₜ y) (x' ⊗ₜ y') =
      a * inner 𝕜 (x ⊗ₜ y) (x' ⊗ₜ y') := by
  sorry

lemma TensorProduct.inner_tmul_smul_right
    {𝕜 E F : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (a : 𝕜) (x x' : E) (y y' : F) :
    inner 𝕜 (x ⊗ₜ (a • y)) (x' ⊗ₜ y') =
      a * inner 𝕜 (x ⊗ₜ y) (x' ⊗ₜ y') := by
  sorry

lemma TensorProduct.inner_smul_tmul_left_conj
    {𝕜 E F : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (a : 𝕜) (x x' : E) (y y' : F) :
    inner 𝕜 ((a • x) ⊗ₜ y) (x' ⊗ₜ y') =
      a * inner 𝕜 (x ⊗ₜ y) (x' ⊗ₜ y') := by
  sorry

lemma TensorProduct.inner_tmul_smul_left_conj
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (a : 𝕜) (x x' : E) (y y' : F) :
    inner 𝕜 (x ⊗ₜ y) ((a • x') ⊗ₜ y') =
      (conj a) * inner 𝕜 (x ⊗ₜ y) (x' ⊗ₜ y') := by
  sorry

lemma TensorProduct.inner_tmul_smul_right_conj
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (a : 𝕜) (x x' : E) (y y' : F) :
    inner 𝕜 (x ⊗ₜ y) (x' ⊗ₜ (a • y')) =
      (conj a) * inner 𝕜 (x ⊗ₜ y) (x' ⊗ₜ y') := by
  sorry

lemma TensorProduct.inner_lTensor_eq
    {𝕜 E F G : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    [NormedAddCommGroup G] [InnerProductSpace 𝕜 G]
    (f : F →ₗᵢ[𝕜] G) (x y : E ⊗[𝕜] F) :
    inner 𝕜 ((f.lTensor E) x) ((f.lTensor E) y) = inner 𝕜 x y := by
  sorry

lemma TensorProduct.inner_rTensor_eq
    {𝕜 E F G : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    [NormedAddCommGroup G] [InnerProductSpace 𝕜 G]
    (f : E →ₗᵢ[𝕜] G) (x y : E ⊗[𝕜] F) :
    inner 𝕜 ((f.rTensor F) x) ((f.rTensor F) y) = inner 𝕜 x y := by
  sorry

lemma TensorProduct.isometry_map_isometry_iff
    {𝕜 E F G H : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    [NormedAddCommGroup G] [InnerProductSpace 𝕜 G]
    [NormedAddCommGroup H] [InnerProductSpace 𝕜 H]
    (f : E →ₗᵢ[𝕜] G) (g : F →ₗᵢ[𝕜] H) :
    Isometry (TensorProduct.mapIsometry f g) := by
  sorry

lemma TensorProduct.inner_commIsometry_eq
    {𝕜 E F : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (x y : E ⊗[𝕜] F) :
    inner 𝕜 ((TensorProduct.commIsometry 𝕜 E F) x)
      ((TensorProduct.commIsometry 𝕜 E F) y) = inner 𝕜 x y := by
  sorry

lemma TensorProduct.inner_lidIsometry_eq
    {𝕜 E : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (x y : 𝕜 ⊗[𝕜] E) :
    inner 𝕜 ((TensorProduct.lidIsometry 𝕜 E) x)
      ((TensorProduct.lidIsometry 𝕜 E) y) = inner 𝕜 x y := by
  sorry

lemma TensorProduct.inner_assocIsometry_eq
    {𝕜 E F G : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    [NormedAddCommGroup G] [InnerProductSpace 𝕜 G]
    (x y : E ⊗[𝕜] F ⊗[𝕜] G) :
    inner 𝕜 ((TensorProduct.assocIsometry 𝕜 E F G) x)
      ((TensorProduct.assocIsometry 𝕜 E F G) y) = inner 𝕜 x y := by
  sorry

lemma TensorProduct.norm_mapIsometry_eq
    {𝕜 E F G H : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    [NormedAddCommGroup G] [InnerProductSpace 𝕜 G]
    [NormedAddCommGroup H] [InnerProductSpace 𝕜 H]
    (f : E →ₗᵢ[𝕜] G) (g : F →ₗᵢ[𝕜] H) (x : E ⊗[𝕜] F) :
    ‖TensorProduct.mapIsometry f g x‖ = ‖x‖ := by
  sorry

lemma TensorProduct.norm_congrIsometry_eq
    {𝕜 E F G H : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    [NormedAddCommGroup G] [InnerProductSpace 𝕜 G]
    [NormedAddCommGroup H] [InnerProductSpace 𝕜 H]
    (f : E ≃ₗᵢ[𝕜] G) (g : F ≃ₗᵢ[𝕜] H) (x : E ⊗[𝕜] F) :
    ‖TensorProduct.congrIsometry f g x‖ = ‖x‖ := by
  sorry

lemma TensorProduct.inner_mapInclIsometry_eq
    {𝕜 E F : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (E' : Submodule 𝕜 E) (F' : Submodule 𝕜 F)
    (x y : E' ⊗[𝕜] F') :
    inner 𝕜 ((TensorProduct.mapInclIsometry E' F') x)
      ((TensorProduct.mapInclIsometry E' F') y) = inner 𝕜 x y := by
  sorry

lemma TensorProduct.norm_mapInclIsometry_eq
    {𝕜 E F : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (E' : Submodule 𝕜 E) (F' : Submodule 𝕜 F)
    (x : E' ⊗[𝕜] F') :
    ‖TensorProduct.mapInclIsometry E' F' x‖ = ‖x‖ := by
  sorry

lemma TensorProduct.norm_tmul_le_norm_mul_norm
    {𝕜 E F : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (x : E) (y : F) :
    ‖x ⊗ₜ[𝕜] y‖ ≤ ‖x‖ * ‖y‖ := by
  sorry

lemma TensorProduct.eq_zero_of_norm_tmul_eq_zero_left
    {𝕜 E F : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    {x : E} {y : F} (h : ‖x ⊗ₜ[𝕜] y‖ = 0) :
    x = 0 ∨ y = 0 := by
  sorry

lemma TensorProduct.eq_zero_of_inner_tmul_self_eq_zero_left
    {𝕜 E F : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    {x : E} {y : F} (h : inner 𝕜 (x ⊗ₜ[𝕜] y) (x ⊗ₜ[𝕜] y) = 0) :
    x = 0 ∨ y = 0 := by
  sorry

lemma TensorProduct.one_dimensional_inner_equiv
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    [FiniteDimensional 𝕜 E] [FiniteDimensional 𝕜 F]
    (hE : FiniteDimensional.finrank 𝕜 E = 1)
    (hF : FiniteDimensional.finrank 𝕜 F = 1) :
    ∃ (i : E ⊗[𝕜] F ≃ₗᵢ[𝕜] 𝕜),
      ∀ x, ‖x‖ = ‖i x‖ := by
  sorry

lemma TensorProduct.inner_tmul_left_eq_zero_iff
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    {x : E} {y : F} :
    (∀ z : E, inner 𝕜 (x ⊗ₜ[𝕜] y) (z ⊗ₜ[𝕜] y) = 0) ↔ x = 0 ∨ y = 0 := by
  sorry

lemma TensorProduct.inner_tmul_right_eq_zero_iff
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    {x : E} {y : F} :
    (∀ z : F, inner 𝕜 (x ⊗ₜ[𝕜] y) (x ⊗ₜ[𝕜] z) = 0) ↔ x = 0 ∨ y = 0 := by
  sorry

lemma TensorProduct.inner_tmul_orthonormal_left
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    {ι : Type*} (v : ι → E) (hv : Orthonormal 𝕜 v)
    (i j : ι) (y y' : F) :
    inner 𝕜 (v i ⊗ₜ[𝕜] y) (v j ⊗ₜ[𝕜] y') =
      (if i = j then 1 else 0) * inner 𝕜 y y' := by
  sorry

lemma TensorProduct.inner_tmul_orthonormal_right
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    {ι : Type*} (v : ι → F) (hv : Orthonormal 𝕜 v)
    (i j : ι) (x x' : E) :
    inner 𝕜 (x ⊗ₜ[𝕜] v i) (x' ⊗ₜ[𝕜] v j) =
      inner 𝕜 x x' * (if i = j then 1 else 0) := by
  sorry

lemma TensorProduct.inner_tmul_tmul_orthonormal_both
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    {ι₁ ι₂ : Type*}
    (v₁ : ι₁ → E) (v₂ : ι₂ → F)
    (hv₁ : Orthonormal 𝕜 v₁) (hv₂ : Orthonormal 𝕜 v₂)
    (i i' : ι₁) (j j' : ι₂) :
    inner 𝕜 (v₁ i ⊗ₜ[𝕜] v₂ j) (v₁ i' ⊗ₜ[𝕜] v₂ j') =
      (if i = i' ∧ j = j' then 1 else 0) := by
  sorry

lemma TensorProduct.inner_self_eq_sum_repr_sq_norm
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [FiniteDimensional 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F] [FiniteDimensional 𝕜 F]
    (x : E ⊗[𝕜] F) :
    inner 𝕜 x x =
      ∑ i, ‖(stdOrthonormalBasis 𝕜 E).toBasis.tensorProduct
        (stdOrthonormalBasis 𝕜 F).toBasis |>.repr x i‖^2 := by
  sorry

lemma TensorProduct.norm_eq_iInf_sum_norm_smul_tmul
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (x : E ⊗[𝕜] F) :
    ‖x‖ =
      ⨅ (s : Finset (E × F))
         (h : (∑ p in s, p.1 ⊗ₜ[𝕜] p.2) = x),
         (∑ p in s, ‖p.1‖ * ‖p.2‖) := by
  sorry

lemma TensorProduct.norm_tmul_ne_zero_iff
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (x : E) (y : F) :
    ‖x ⊗ₜ[𝕜] y‖ ≠ 0 ↔ x ≠ 0 ∧ y ≠ 0 := by
  sorry

lemma TensorProduct.inner_tmul_left_injective
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    {x : E} (hx : x ≠ 0) (y y' : F) :
    (∀ z : E, inner 𝕜 (z ⊗ₜ[𝕜] y) (x ⊗ₜ[𝕜] y) =
              inner 𝕜 (z ⊗ₜ[𝕜] y') (x ⊗ₜ[𝕜] y')) →
    y = y' := by
  sorry

lemma TensorProduct.inner_tmul_right_injective
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    {y : F} (hy : y ≠ 0) (x x' : E) :
    (∀ z : F, inner 𝕜 (x ⊗ₜ[𝕜] z) (x ⊗ₜ[𝕜] y) =
              inner 𝕜 (x' ⊗ₜ[𝕜] z) (x' ⊗ₜ[𝕜] y)) →
    x = x' := by
  sorry

lemma TensorProduct.mapIsometry_comp
    {𝕜 E F G H K L : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    [NormedAddCommGroup G] [InnerProductSpace 𝕜 G]
    [NormedAddCommGroup H] [InnerProductSpace 𝕜 H]
    [NormedAddCommGroup K] [InnerProductSpace 𝕜 K]
    [NormedAddCommGroup L] [InnerProductSpace 𝕜 L]
    (f₁ : E →ₗᵢ[𝕜] G) (f₂ : G →ₗᵢ[𝕜] K)
    (g₁ : F →ₗᵢ[𝕜] H) (g₂ : H →ₗᵢ[𝕜] L) :
    TensorProduct.mapIsometry (f₂.comp f₁) (g₂.comp g₁) =
      (TensorProduct.mapIsometry f₂ g₂).comp (TensorProduct.mapIsometry f₁ g₁) := by
  sorry

lemma TensorProduct.mapIsometry_id_left
    {𝕜 E F G : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    [NormedAddCommGroup G] [InnerProductSpace 𝕜 G]
    (g : F →ₗᵢ[𝕜] G) :
    TensorProduct.mapIsometry (LinearIsometry.id) g =
      (g.lTensor E) := by
  sorry

lemma TensorProduct.mapIsometry_id_right
    {𝕜 E F G : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    [NormedAddCommGroup G : Type*] [InnerProductSpace 𝕜 G]
    (f : E →ₗᵢ[𝕜] G) :
    TensorProduct.mapIsometry f (LinearIsometry.id) =
      (f.rTensor F) := by
  sorry

lemma TensorProduct.mapIsometry_congrIsometry_toLinearIsometry
    {𝕜 E F G H : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    [NormedAddCommGroup G] [InnerProductSpace 𝕜 G]
    [NormedAddCommGroup H] [InnerProductSpace 𝕜 H]
    (f : E ≃ₗᵢ[𝕜] G) (g : F ≃ₗᵢ[𝕜] H) :
    (TensorProduct.congrIsometry f g).toLinearIsometry =
      TensorProduct.mapIsometry f.toLinearIsometry g.toLinearIsometry := by
  sorry

lemma TensorProduct.congrIsometry_trans
    {𝕜 E F G H K L : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    [NormedAddCommGroup G] [InnerProductSpace 𝕜 G]
    [NormedAddCommGroup H] [InnerProductSpace 𝕜 H]
    [NormedAddCommGroup K] [InnerProductSpace 𝕜 K]
    [NormedAddCommGroup L] [InnerProductSpace 𝕜 L]
    (f₁ : E ≃ₗᵢ[𝕜] G) (f₂ : G ≃ₗᵢ[𝕜] K)
    (g₁ : F ≃ₗᵢ[𝕜] H) (g₂ : H ≃ₗᵢ[𝕜] L) :
    TensorProduct.congrIsometry (f₂.trans f₁) (g₂.trans g₁) =
      (TensorProduct.congrIsometry f₂ g₂).trans
        (TensorProduct.congrIsometry f₁ g₁) := by
  sorry

lemma TensorProduct.commIsometry_involutive
    {𝕜 E F : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F] :
    (TensorProduct.commIsometry 𝕜 E F).trans
      (TensorProduct.commIsometry 𝕜 F E) = LinearIsometryEquiv.refl 𝕜 (E ⊗[𝕜] F) := by
  sorry

lemma TensorProduct.assocIsometry_left_commIsometry
    {𝕜 E F G H : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    [NormedAddCommGroup G] [InnerProductSpace 𝕜 G]
    [NormedAddCommGroup H] [InnerProductSpace 𝕜 H] :
    (TensorProduct.assocIsometry 𝕜 E F G).trans
      (TensorProduct.commIsometry 𝕜 _ H) =
      (TensorProduct.mapIsometry (LinearIsometry.id) (TensorProduct.commIsometry 𝕜 F G)).trans
      (TensorProduct.assocIsometry 𝕜 E G F) := by
  sorry

lemma TensorProduct.lidIsometry_comp_rTensor_id
    {𝕜 E : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] :
    (TensorProduct.lidIsometry 𝕜 E).toLinearIsometry.comp
      (TensorProduct.mapIsometry (LinearIsometry.id) (LinearIsometry.id)) =
      LinearIsometry.id := by
  sorry

lemma TensorProduct.assocIsometry_comm_triangle
    {𝕜 E F G : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    [NormedAddCommGroup G] [InnerProductSpace 𝕜 G] :
    (TensorProduct.assocIsometry 𝕜 E F G).trans
      (TensorProduct.commIsometry 𝕜 E (F ⊗[𝕜] G)) =
    (TensorProduct.mapIsometry (TensorProduct.commIsometry 𝕜 E F) (LinearIsometry.id)).trans
      (TensorProduct.assocIsometry 𝕜 F E G) := by
  sorry

lemma TensorProduct.adjoint_map_comp
    {𝕜 E F G H K L : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [FiniteDimensional 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F] [FiniteDimensional 𝕜 F]
    [NormedAddCommGroup G] [InnerProductSpace 𝕜 G] [FiniteDimensional 𝕜 G]
    [NormedAddCommGroup H] [InnerProductSpace 𝕜 H] [FiniteDimensional 𝕜 H]
    (f₁ : E →ₗ[𝕜] F) (f₂ : F →ₗ[𝕜] G)
    (g₁ : H →ₗ[𝕜] K) (g₂ : K →ₗ[𝕜] L) :
    LinearMap.adjoint
      (TensorProduct.map (f₂.comp f₁) (g₂.comp g₁)) =
      TensorProduct.map (LinearMap.adjoint f₁ ∘ₗ LinearMap.adjoint f₂)
        (LinearMap.adjoint g₁ ∘ₗ LinearMap.adjoint g₂) := by
  sorry

lemma TensorProduct.adjoint_map_isometry_self
    {𝕜 E F G H : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [FiniteDimensional 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F] [FiniteDimensional 𝕜 F]
    [NormedAddCommGroup G] [InnerProductSpace 𝕜 G] [FiniteDimensional 𝕜 G]
    [NormedAddCommGroup H] [InnerProductSpace 𝕜 H] [FiniteDimensional 𝕜 H]
    (f : E →ₗ[𝕜] F) (g : G →ₗ[𝕜] H)
    (hf : f.adjoint.comp f = 1) (hg : g.adjoint.comp g = 1) :
    (TensorProduct.map f g).adjoint.comp (TensorProduct.map f g) = 1 := by
  sorry

lemma TensorProduct.inner_ext_iff_basis_tmul
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [FiniteDimensional 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F] [FiniteDimensional 𝕜 F]
    (e : OrthonormalBasis (Fin (FiniteDimensional.finrank 𝕜 E)) 𝕜 E)
    (f : OrthonormalBasis (Fin (FiniteDimensional.finrank 𝕜 F)) 𝕜 F)
    (x y : E ⊗[𝕜] F) :
    x = y ↔
      ∀ i j, inner 𝕜 x (e i ⊗ₜ[𝕜] f j) = inner 𝕜 y (e i ⊗ₜ[𝕜] f j) := by
  sorry

lemma TensorProduct.inner_ext_iff_basis_tmul_left
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [FiniteDimensional 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F] [FiniteDimensional 𝕜 F]
    (e : OrthonormalBasis (Fin (FiniteDimensional.finrank 𝕜 E)) 𝕜 E)
    (f : OrthonormalBasis (Fin (FiniteDimensional.finrank 𝕜 F)) 𝕜 F)
    (x y : E ⊗[𝕜] F) :
    x = y ↔
      ∀ i j, inner 𝕜 (e i ⊗ₜ[𝕜] f j) x = inner 𝕜 (e i ⊗ₜ[𝕜] f j) y := by
  sorry

lemma TensorProduct.norm_eq_sqrt_inner_self
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (x : E ⊗[𝕜] F) :
    ‖x‖ = Real.sqrt (IsROrC.re (inner 𝕜 x x)) := by
  sorry

lemma TensorProduct.inner_isClosed
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F] [CompleteSpace F] :
    IsClosed (Set.range fun p : (E ⊗[𝕜] F) × (E ⊗[𝕜] F) =>
      inner 𝕜 p.1 p.2) := by
  sorry

lemma TensorProduct.inner_continuous
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F] [CompleteSpace F] :
    Continuous fun p : (E ⊗[𝕜] F) × (E ⊗[𝕜] F) =>
      inner 𝕜 p.1 p.2 := by
  sorry

lemma TensorProduct.inner_conj_symm_tmul_tmul
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (x x' : E) (y y' : F) :
    inner 𝕜 (x ⊗ₜ[𝕜] y) (x' ⊗ₜ[𝕜] y') =
      conj (inner 𝕜 (x' ⊗ₜ[𝕜] y') (x ⊗ₜ[𝕜] y)) := by
  sorry

lemma TensorProduct.inner_tmul_right_linear
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (x : E) :
    IsLinearMap 𝕜 (fun y : F => inner 𝕜 (x ⊗ₜ[𝕜] y)) := by
  sorry

lemma TensorProduct.inner_tmul_left_conjLinear
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (y : F) :
    IsConjLinearMap 𝕜 (fun x : E => inner 𝕜 (x ⊗ₜ[𝕜] y)) := by
  sorry

lemma TensorProduct.inner_tmul_right_conjLinear
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (x : E) :
    IsConjLinearMap 𝕜 (fun y : F => inner 𝕜 (x ⊗ₜ[𝕜] y)) := by
  sorry

lemma TensorProduct.inner_tmul_left_linear
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (y : F) :
    IsLinearMap 𝕜 (fun x : E => inner 𝕜 (x ⊗ₜ[𝕜] y)) := by
  sorry

lemma TensorProduct.inner_real_tmul_symm
    {E F : Type*}
    [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [NormedAddCommGroup F] [InnerProductSpace ℝ F]
    (x x' : E) (y y' : F) :
    inner ℝ (x ⊗ₜ y) (x' ⊗ₜ y') =
      inner ℝ (x' ⊗ₜ y') (x ⊗ₜ y) := by
  sorry

lemma TensorProduct.inner_tmul_eq_mul_inner
    {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [NormedAddCommGroup F] [InnerProductSpace ℝ F]
    (x x' : E) (y y' : F) :
    inner ℝ (x ⊗ₜ y) (x' ⊗ₜ y') =
      inner ℝ x x' * inner ℝ y y' := by
  sorry

lemma TensorProduct.inner_tmul_eq_mul_inner_complex
    {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    [NormedAddCommGroup F] [InnerProductSpace ℂ F]
    (x x' : E) (y y' : F) :
    inner ℂ (x ⊗ₜ y) (x' ⊗ₜ y') =
      inner ℂ x x' * inner ℂ y y' := by
  sorry

lemma TensorProduct.inner_tmul_self_eq_mul_norm_sq
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (x : E) (y : F) :
    inner 𝕜 (x ⊗ₜ[𝕜] y) (x ⊗ₜ[𝕜] y) =
      ‖x‖^2 * ‖y‖^2 := by
  sorry

lemma TensorProduct.norm_tmul_sq
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (x : E) (y : F) :
    ‖x ⊗ₜ[𝕜] y‖^2 = ‖x‖^2 * ‖y‖^2 := by
  sorry

lemma TensorProduct.norm_tmul_le_mul
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (x : E) (y : F) :
    ‖x ⊗ₜ[𝕜] y‖ ≤ ‖x‖ * ‖y‖ := by
  sorry

lemma TensorProduct.nnnorm_tmul_le_mul
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (x : E) (y : F) :
    ‖x ⊗ₜ[𝕜] y‖₊ ≤ ‖x‖₊ * ‖y‖₊ := by
  sorry

lemma TensorProduct.enorm_tmul_le_mul
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (x : E) (y : F) :
    ‖x ⊗ₜ[𝕜] y‖ₑ ≤ ‖x‖ₑ * ‖y‖ₑ := by
  sorry

lemma TensorProduct.inner_self_nonneg_real
    {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [NormedAddCommGroup F] [InnerProductSpace ℝ F]
    (x : E ⊗[ℝ] F) :
    0 ≤ inner ℝ x x := by
  sorry

lemma TensorProduct.re_inner_self_eq_inner_real
    {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    [NormedAddCommGroup F] [InnerProductSpace ℂ F]
    (x : E ⊗[ℂ] F) :
    RealInner.inner (E := E ⊗[ℂ] F) x x =
      IsROrC.re (inner ℂ x x) := by
  sorry

lemma TensorProduct.inner_tmul_real_eq_dot_mul
    {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [NormedAddCommGroup F] [InnerProductSpace ℝ F]
    (x x' : E) (y y' : F) :
    inner ℝ (x ⊗ₜ y) (x' ⊗ₜ y') =
      (RealInner.inner x x') * (RealInner.inner y y') := by
  sorry

lemma TensorProduct.orthonormal_tmul_real
    {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [NormedAddCommGroup F] [InnerProductSpace ℝ F]
    {ι₁ ι₂ : Type*}
    (b₁ : ι₁ → E) (b₂ : ι₂ → F)
    (hb₁ : Orthonormal ℝ b₁) (hb₂ : Orthonormal ℝ b₂) :
    Orthonormal ℝ fun ij : (ι₁ × ι₂) =>
      b₁ ij.1 ⊗ₜ b₂ ij.2 := by
  sorry

lemma TensorProduct.OrthonormalBasis.tensorProduct_isometry
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [FiniteDimensional 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F] [FiniteDimensional 𝕜 F]
    {ι₁ ι₂ : Type*} [Fintype ι₁] [Fintype ι₂]
    (b₁ : OrthonormalBasis ι₁ 𝕜 E)
    (b₂ : OrthonormalBasis ι₂ 𝕜 F) :
    ∀ x, ‖x‖ =
      ‖(b₁.tensorProduct b₂).repr x‖ := by
  sorry

lemma TensorProduct.OrthonormalBasis.tensorProduct_coord_norm_sq
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [FiniteDimensional 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F] [FiniteDimensional 𝕜 F]
    {ι₁ ι₂ : Type*} [Fintype ι₁] [Fintype ι₂]
    (b₁ : OrthonormalBasis ι₁ 𝕜 E)
    (b₂ : OrthonormalBasis ι₂ 𝕜 F)
    (x : E ⊗[𝕜] F) :
    ‖x‖^2 =
      ∑ ij, ‖(b₁.tensorProduct b₂).repr x ij‖^2 := by
  sorry

lemma LinearIsometry.lTensor_isometry
    {𝕜 E F G : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    [NormedAddCommGroup G] [InnerProductSpace 𝕜 G]
    (f : F →ₗᵢ[𝕜] G) :
    Isometry (f.lTensor E) := by
  sorry

lemma LinearIsometry.rTensor_isometry
    {𝕜 E F G : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    [NormedAddCommGroup G] [InnerProductSpace 𝕜 G]
    (f : E →ₗᵢ[𝕜] G) :
    Isometry (f.rTensor F) := by
  sorry

lemma LinearIsometryEquiv.lTensor_isometry_equiv
    {𝕜 E F G : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    [NormedAddCommGroup G] [InnerProductSpace 𝕜 G]
    (f : F ≃ₗᵢ[𝕜] G) :
    Isometry (f.lTensor E) := by
  sorry

lemma LinearIsometryEquiv.rTensor_isometry_equiv
    {𝕜 E F G : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    [NormedAddCommGroup G] [InnerProductSpace 𝕜 G]
    (f : E ≃ₗᵢ[𝕜] G) :
    Isometry (f.rTensor F) := by
  sorry

lemma TensorProduct.inner_eq_zero_iff_orthogonal_all_tmul
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F] [CompleteSpace F]
    (x : E ⊗[𝕜] F) :
    x = 0 ↔ ∀ a b, inner 𝕜 x (a ⊗ₜ[𝕜] b) = 0 := by
  sorry

lemma TensorProduct.inner_eq_zero_iff_orthogonal_all_tmul_left
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F] [CompleteSpace F]
    (x : E ⊗[𝕜] F) :
    x = 0 ↔ ∀ a b, inner 𝕜 (a ⊗ₜ[𝕜] b) x = 0 := by
  sorry

lemma TensorProduct.mapIsometry_comp_commIsometry
    {𝕜 E F G H : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    [NormedAddCommGroup G] [InnerProductSpace 𝕜 G]
    [NormedAddCommGroup H] [InnerProductSpace 𝕜 H]
    (f : E →ₗᵢ[𝕜] G) (g : F →ₗᵢ[𝕜] H) :
    (TensorProduct.commIsometry 𝕜 G H).toLinearIsometry.comp
      (TensorProduct.mapIsometry f g) =
    (TensorProduct.mapIsometry g f).comp
      (TensorProduct.commIsometry 𝕜 E F).toLinearIsometry := by
  sorry

lemma TensorProduct.lidIsometry_tmul_one
    {𝕜 E : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (x : E) :
    TensorProduct.lidIsometry 𝕜 E (1 ⊗ₜ[𝕜] x) = x := by
  sorry

lemma TensorProduct.assocIsometry_tmul_tmul_tmul
    {𝕜 E F G : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    [NormedAddCommGroup G] [InnerProductSpace 𝕜 G]
    (x : E) (y : F) (z : G) :
    TensorProduct.assocIsometry 𝕜 E F G (x ⊗ₜ[𝕜] y ⊗ₜ[𝕜] z) =
      x ⊗ₜ[𝕜] (y ⊗ₜ[𝕜] z) := by
  sorry

lemma TensorProduct.commIsometry_tmul
    {𝕜 E F : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (x : E) (y : F) :
    TensorProduct.commIsometry 𝕜 E F (x ⊗ₜ[𝕜] y) =
      y ⊗ₜ[𝕜] x := by
  sorry

lemma TensorProduct.OrthonormalBasis.tensorProduct_orthonormal
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [FiniteDimensional 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F] [FiniteDimensional 𝕜 F]
    {ι₁ ι₂ : Type*} [Fintype ι₁] [Fintype ι₂]
    (b₁ : OrthonormalBasis ι₁ 𝕜 E)
    (b₂ : OrthonormalBasis ι₂ 𝕜 F) :
    Orthonormal 𝕜 (b₁.tensorProduct b₂) := by
  sorry

lemma TensorProduct.OrthonormalBasis.tensorProduct_span_eq_top
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [FiniteDimensional 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F] [FiniteDimensional 𝕜 F]
    {ι₁ ι₂ : Type*} [Fintype ι₁] [Fintype ι₂]
    (b₁ : OrthonormalBasis ι₁ 𝕜 E)
    (b₂ : OrthonormalBasis ι₂ 𝕜 F) :
    Submodule.span 𝕜 (Set.range (b₁.tensorProduct b₂)) = ⊤ := by
  sorry

lemma TensorProduct.OrthonormalBasis.tensorProduct_coord_inner
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [FiniteDimensional 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F] [FiniteDimensional 𝕜 F]
    {ι₁ ι₂ : Type*} [Fintype ι₁] [Fintype ι₂]
    (b₁ : OrthonormalBasis ι₁ 𝕜 E)
    (b₂ : OrthonormalBasis ι₂ 𝕜 F)
    (x y : E ⊗[𝕜] F) :
    inner 𝕜 x y =
      ∑ ij, (b₁.tensorProduct b₂).repr x ij *
        conj ((b₁.tensorProduct b₂).repr y ij) := by
  sorry

lemma TensorProduct.inner_sum_tmul_left
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    {ι : Type*} (s : Finset ι)
    (x : ι → E) (y : ι → F)
    (z : E ⊗[𝕜] F) :
    inner 𝕜 (∑ i in s, x i ⊗ₜ[𝕜] y i) z =
      ∑ i in s, inner 𝕜 (x i ⊗ₜ[𝕜] y i) z := by
  sorry

lemma TensorProduct.inner_sum_tmul_right
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    {ι : Type*} (s : Finset ι)
    (x : ι → E) (y : ι → F)
    (z : E ⊗[𝕜] F) :
    inner 𝕜 z (∑ i in s, x i ⊗ₜ[𝕜] y i) =
      ∑ i in s, inner 𝕜 z (x i ⊗ₜ[𝕜] y i) := by
  sorry

lemma TensorProduct.inner_mul_left_tmul_scalar
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (a : 𝕜) (x : E) (y : F) (z : E ⊗[𝕜] F) :
    inner 𝕜 (a • (x ⊗ₜ[𝕜] y)) z =
      a * inner 𝕜 (x ⊗ₜ[𝕜] y) z := by
  sorry

lemma TensorProduct.inner_mul_right_tmul_scalar
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (a : 𝕜) (x : E) (y : F) (z : E ⊗[𝕜] F) :
    inner 𝕜 z (a • (x ⊗ₜ[𝕜] y)) =
      conj a * inner 𝕜 z (x ⊗ₜ[𝕜] y) := by
  sorry

lemma TensorProduct.inner_mapIsometry_left
    {𝕜 E F G H : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    [NormedAddCommGroup G] [InnerProductSpace 𝕜 G]
    [NormedAddCommGroup H] [InnerProductSpace 𝕜 H]
    (f : E →ₗᵢ[𝕜] G) (g : F →ₗᵢ[𝕜] H)
    (x y : E ⊗[𝕜] F) :
    inner 𝕜 (TensorProduct.mapIsometry f g x) (TensorProduct.mapIsometry f g y) =
      inner 𝕜 x y := by
  sorry

lemma TensorProduct.inner_mapInclIsometry_left
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (E' : Submodule 𝕜 E) (F' : Submodule 𝕜 F)
    (x y : E' ⊗[𝕜] F') :
    inner 𝕜 (TensorProduct.mapInclIsometry E' F' x)
      (TensorProduct.mapInclIsometry E' F' y) =
      inner 𝕜 x y := by
  sorry

lemma TensorProduct.inner_commIsometry_left
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (x y : E ⊗[𝕜] F) :
    inner 𝕜 (TensorProduct.commIsometry 𝕜 E F x)
      (TensorProduct.commIsometry 𝕜 E F y) = inner 𝕜 x y := by
  sorry

lemma TensorProduct.inner_lidIsometry_left
    {𝕜 E : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (x y : 𝕜 ⊗[𝕜] E) :
    inner 𝕜 (TensorProduct.lidIsometry 𝕜 E x)
      (TensorProduct.lidIsometry 𝕜 E y) = inner 𝕜 x y := by
  sorry

lemma TensorProduct.inner_assocIsometry_left
    {𝕜 E F G : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    [NormedAddCommGroup G] [InnerProductSpace 𝕜 G]
    (x y : E ⊗[𝕜] F ⊗[𝕜] G) :
    inner 𝕜 (TensorProduct.assocIsometry 𝕜 E F G x)
      (TensorProduct.assocIsometry 𝕜 E F G y) = inner 𝕜 x y := by
  sorry