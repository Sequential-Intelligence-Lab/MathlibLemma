import Mathlib

noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)

lemma Kernel.deterministic_comp_eq {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    {f : α → β} {g : β → γ} (hf : Measurable f) (hg : Measurable g) :
    Kernel.deterministic (g ∘ f) (hg.comp hf) =
      Kernel.comp (Kernel.deterministic f hf) (Kernel.deterministic g hg) := by
  sorry

lemma Kernel.deterministic_congr_ae {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    {μ : Measure α} {f g : α → β}
    (hf : Measurable f) (hg : Measurable g)
    (hfg : f =ᵐ[μ] g) :
    Kernel.deterministic f hf = Kernel.deterministic g hg := by
  sorry

lemma Kernel.deterministic_mk {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    {f : α → β} (hf : Measurable f) :
    (Kernel.deterministic f hf : Kernel α β) =
      ⟨fun a => Measure.dirac (f a),
        by
          refine Measure.measurable_of_measurable_coe _ ?_⟩ := by
  sorry

lemma Kernel.deterministic_lintegral_indicator {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSingletonClass β]
    {f : β → ℝ≥0∞} {g : α → β} (hg : Measurable g)
    {s : Set β} (hs : MeasurableSet s) (a : α) :
    ∫⁻ x, s.indicator f x ∂Kernel.deterministic g hg a =
      (s.indicator f) (g a) := by
  sorry

lemma Kernel.deterministic_map_preimage {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    {f : α → β} (hf : Measurable f) {h : β → γ} (hh : Measurable h) :
    Kernel.map (Kernel.deterministic f hf) h hh =
      Kernel.deterministic (h ∘ f) (hh.comp hf) := by
  sorry

lemma Kernel.deterministic_unique {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    {κ : Kernel α β} {f : α → β} (hf : Measurable f)
    (hκ : ∀ a, κ a = Measure.dirac (f a)) :
    κ = Kernel.deterministic f hf := by
  sorry

lemma Kernel.deterministic_comp_left {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    {f : α → β} {g : γ → α} (hf : Measurable f) (hg : Measurable g) :
    Kernel.comp (Kernel.deterministic g hg) (Kernel.deterministic f hf) =
      Kernel.deterministic (f ∘ g) (hf.comp hg) := by
  sorry

lemma Kernel.deterministic_apply_dirac {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    {f : α → β} (hf : Measurable f) (a : α) :
    (Kernel.deterministic f hf a) = Measure.dirac (f a) := by
  sorry

lemma Kernel.deterministic_apply_singleton {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    [MeasurableSingletonClass β]
    {f : α → β} (hf : Measurable f) (a : α) (b : β) :
    Kernel.deterministic f hf a {b} =
      (if f a = b then 1 else 0) := by
  sorry

lemma Kernel.deterministic_map_id {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    {f : α → β} (hf : Measurable f) :
    Kernel.map (Kernel.deterministic f hf) id measurable_id =
      Kernel.deterministic f hf := by
  sorry

lemma Kernel.id_comp_left {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β] (κ : Kernel α β) :
    Kernel.comp Kernel.id κ = κ := by
  sorry

lemma Kernel.id_comp_right {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β] (κ : Kernel α β) :
    Kernel.comp κ Kernel.id = κ := by
  sorry

lemma Kernel.id_deterministic_eq {α : Type*}
    [MeasurableSpace α] :
    (Kernel.id : Kernel α α) = Kernel.deterministic id measurable_id := by
  sorry

lemma Kernel.id_lintegral_indicator {α : Type*}
    [MeasurableSpace α]
    {f : α → ℝ≥0∞} (hf : Measurable f)
    {s : Set α} (hs : MeasurableSet s) (a : α) :
    ∫⁻ x, s.indicator f x ∂(Kernel.id a) = s.indicator f a := by
  sorry

lemma Kernel.id_restrict_eq {α : Type*}
    [MeasurableSpace α] {s : Set α} (hs : MeasurableSet s) :
    (Kernel.id.restrict hs : Kernel α α) =
      Kernel.deterministic id measurable_id := by
  sorry

lemma Kernel.copy_fst {α : Type*}
    [MeasurableSpace α] (a : α) :
    (Kernel.copy α a) (Prod.fst ⁻¹' {a}) = 1 := by
  sorry

lemma Kernel.copy_snd {α : Type*}
    [MeasurableSpace α] (a : α) :
    (Kernel.copy α a) (Prod.snd ⁻¹' {a}) = 1 := by
  sorry

lemma Kernel.copy_marginal_fst {α : Type*}
    [MeasurableSpace α] (a : α) :
    (Measure.map Prod.fst (Kernel.copy α a)) = Measure.dirac a := by
  sorry

lemma Kernel.copy_marginal_snd {α : Type*}
    [MeasurableSpace α] (a : α) :
    (Measure.map Prod.snd (Kernel.copy α a)) = Measure.dirac a := by
  sorry

lemma Kernel.copy_symm (α : Type*) [MeasurableSpace α] :
    Kernel.comp (Kernel.copy α) (Kernel.swap α α) =
      Kernel.copy α := by
  sorry

lemma Kernel.copy_map_swap (α : Type*) [MeasurableSpace α] (a : α) :
    Measure.map Prod.swap (Kernel.copy α a) = Kernel.copy α a := by
  sorry

lemma Kernel.copy_restrict_left {α : Type*}
    [MeasurableSpace α] {s : Set α} (hs : MeasurableSet s) :
    (Kernel.copy α).restrict (hs.preimage measurable_fst) =
      Kernel.copy α := by
  sorry

lemma Kernel.copy_restrict_right {α : Type*}
    [MeasurableSpace α] {s : Set α} (hs : MeasurableSet s) :
    (Kernel.copy α).restrict (hs.preimage measurable_snd) =
      Kernel.copy α := by
  sorry

lemma Kernel.discard_restrict {α : Type*}
    [MeasurableSpace α] {s : Set Unit}
    (hs : MeasurableSet s) :
    (Kernel.discard α).restrict hs = Kernel.discard α := by
  sorry

lemma Kernel.discard_lintegral_const {α : Type*}
    [MeasurableSpace α] {c : ℝ≥0∞} (a : α) :
    ∫⁻ x, (fun _ : Unit => c) x ∂Kernel.discard α a = c := by
  sorry

lemma Kernel.discard_comp_left {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    (κ : Kernel Unit β) :
    Kernel.comp (Kernel.discard α) κ =
      Kernel.const α (κ ()) := by
  sorry

lemma Kernel.discard_comp_right {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    (κ : Kernel α Unit) :
    Kernel.comp κ (Kernel.discard Unit) = κ := by
  sorry

lemma Kernel.swap_involutive (α β : Type*)
    [MeasurableSpace α] [MeasurableSpace β] :
    Kernel.comp (Kernel.swap α β) (Kernel.swap β α) = Kernel.id := by
  sorry

lemma Kernel.swap_symm_apply {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    (ab : α × β) :
    Kernel.swap β α ab.swap = Measure.dirac ab := by
  sorry

lemma Kernel.swap_dirac_eq {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    (ab : α × β) :
    Kernel.swap α β ab = Measure.dirac ab.swap := by
  sorry

lemma Kernel.swap_map_fst {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    (ab : α × β) :
    Measure.map Prod.fst (Kernel.swap α β ab) = Measure.dirac ab.2 := by
  sorry

lemma Kernel.swap_map_snd {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    (ab : α × β) :
    Measure.map Prod.snd (Kernel.swap α β ab) = Measure.dirac ab.1 := by
  sorry

lemma Kernel.swap_restrict {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    {s : Set (β × α)} (hs : MeasurableSet s) :
    (Kernel.swap α β).restrict hs =
      Kernel.swap α β := by
  sorry

lemma Kernel.const_comp_left {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (μ : Measure β) (κ : Kernel α γ) :
    Kernel.comp (Kernel.const α μ) κ =
      Kernel.const α (Measure.bind μ (fun x => κ x)) := by
  sorry

lemma Kernel.const_comp_right {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (κ : Kernel α β) (μ : Measure γ) :
    Kernel.comp κ (Kernel.const β μ) =
      Kernel.const α μ := by
  sorry

lemma Kernel.const_eq_of_forall_eq {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    {κ : Kernel α β} {μ : Measure β}
    (hκ : ∀ a, κ a = μ) :
    κ = Kernel.const α μ := by
  sorry

lemma Kernel.const_lintegral_eq {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    {μ : Measure β} {f : β → ℝ≥0∞} (a b : α) :
    ∫⁻ x, f x ∂Kernel.const α μ a =
      ∫⁻ x, f x ∂Kernel.const α μ b := by
  sorry

lemma Kernel.const_restrict {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    {μ : Measure β} {s : Set β} (hs : MeasurableSet s) :
    (Kernel.const α μ).restrict hs =
      Kernel.const α (μ.restrict s) := by
  sorry

lemma Kernel.const_comapRight {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    {f : γ → β} (hf : MeasurableEmbedding f) (μ : Measure β) :
    Kernel.comapRight (Kernel.const α μ) hf =
      Kernel.const α (Measure.comap f μ) := by
  sorry

lemma Kernel.const_piecewise {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    {s : Set α} (hs : MeasurableSet s)
    (μ ν : Measure β) :
    Kernel.piecewise hs (Kernel.const α μ) (Kernel.const α ν) =
      Kernel.boolKernel (Kernel.const α μ) (Kernel.const α ν) ∘
        (fun a => (a ∈ s)) := by
  sorry

lemma Kernel.restrict_subset {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    (κ : Kernel α β) {s t : Set β}
    (hs : MeasurableSet s) (ht : MeasurableSet t)
    (hst : s ⊆ t) :
    κ.restrict hs ≤ κ.restrict ht := by
  sorry

lemma Kernel.restrict_restrict_subset {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    (κ : Kernel α β) {s t : Set β}
    (hs : MeasurableSet s) (ht : MeasurableSet t)
    (hst : s ⊆ t) :
    (κ.restrict hs).restrict ht = κ.restrict hs := by
  sorry

lemma Kernel.restrict_inter {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    (κ : Kernel α β) {s t : Set β}
    (hs : MeasurableSet s) (ht : MeasurableSet t) :
    (κ.restrict hs).restrict ht =
      κ.restrict (hs.inter ht) := by
  sorry

lemma Kernel.restrict_null {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    (κ : Kernel α β) {s : Set β}
    (hs : MeasurableSet s) (hμ : ∀ a, κ a s = 0) :
    κ.restrict hs = 0 := by
  sorry

lemma Kernel.restrict_empty {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    (κ : Kernel α β) :
    κ.restrict (MeasurableSet.empty : MeasurableSet (β := β)) =
      0 := by
  sorry

lemma Kernel.restrict_mono_ae {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    {μ : Measure α} (κ : Kernel α β)
    {s t : Set β}
    (hs : MeasurableSet s) (ht : MeasurableSet t)
    (h : ∀ᵐ a ∂μ, κ a (t \ s) = 0) :
    κ.restrict hs = κ.restrict ht := by
  sorry

lemma Kernel.comapRight_restrict {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (κ : Kernel α β) {f : γ → β} (hf : MeasurableEmbedding f)
    {s : Set β} (hs : MeasurableSet s) :
    (Kernel.comapRight κ hf).restrict (hf.measurableSet_image.mpr hs) =
      Kernel.comapRight (κ.restrict hs) hf := by
  sorry

lemma Kernel.comapRight_comp {α β γ δ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ] [MeasurableSpace δ]
    (κ : Kernel α β) {f : γ → β} {g : δ → γ}
    (hf : MeasurableEmbedding f) (hg : MeasurableEmbedding g) :
    Kernel.comapRight (Kernel.comapRight κ hf) hg =
      Kernel.comapRight κ (hf.comp hg) := by
  sorry

lemma Kernel.comapRight_const {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    {f : γ → β} (hf : MeasurableEmbedding f) (μ : Measure β) :
    Kernel.comapRight (Kernel.const α μ) hf =
      Kernel.const α (Measure.comap f μ) := by
  sorry

lemma Kernel.comapRight_id' {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    (κ : Kernel α β) :
    Kernel.comapRight κ (MeasurableEmbedding.comp measurableEmbedding_id measurableEmbedding_id) =
      κ := by
  sorry

lemma Kernel.comapRight_map {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (κ : Kernel α β) {f : γ → β} (hf : MeasurableEmbedding f)
    {h : β → γ} (hh : Measurable h) (hleft : LeftInverse h f) :
    Kernel.map (Kernel.comapRight κ hf) h hh = κ := by
  sorry

lemma Kernel.piecewise_const_left {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    {s : Set α} (hs : MeasurableSet s)
    (μ : Measure β) (κ : Kernel α β) :
    Kernel.piecewise hs (Kernel.const α μ) κ =
      Kernel.piecewise hs (Kernel.const α μ) (Kernel.const α μ) := by
  sorry

lemma Kernel.piecewise_const_right {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    {s : Set α} (hs : MeasurableSet s)
    (κ : Kernel α β) (μ : Measure β) :
    Kernel.piecewise hs κ (Kernel.const α μ) =
      Kernel.piecewise sᶜ (Kernel.const α μ) κ := by
  sorry

lemma Kernel.piecewise_univ {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    (κ η : Kernel α β) :
    Kernel.piecewise (MeasurableSet.univ : MeasurableSet (s := (Set.univ : Set α))) κ η = κ := by
  sorry

lemma Kernel.piecewise_empty {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    (κ η : Kernel α β) :
    Kernel.piecewise (MeasurableSet.empty : MeasurableSet (s := (∅ : Set α))) κ η = η := by
  sorry

lemma Kernel.piecewise_symm {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    {s : Set α} (hs : MeasurableSet s)
    (κ η : Kernel α β) :
    Kernel.piecewise hs κ η =
      Kernel.piecewise hsᶜ η κ := by
  sorry

lemma Kernel.piecewise_restrict_left {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    {s : Set α} (hs : MeasurableSet s)
    (κ η : Kernel α β) :
    (Kernel.piecewise hs κ η).restrict (hs.preimage measurable_id) =
      κ.restrict (hs.preimage measurable_id) := by
  sorry

lemma Kernel.piecewise_restrict_right {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    {s : Set α} (hs : MeasurableSet s)
    (κ η : Kernel α β) :
    (Kernel.piecewise hs κ η).restrict
      ((hs.compl).preimage measurable_id) =
      η.restrict ((hs.compl).preimage measurable_id) := by
  sorry

lemma Kernel.piecewise_comp_left {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    {s : Set α} (hs : MeasurableSet s)
    (κ₁ κ₂ : Kernel α β) (η : Kernel β γ) :
    Kernel.comp (Kernel.piecewise hs κ₁ κ₂) η =
      Kernel.piecewise hs (Kernel.comp κ₁ η) (Kernel.comp κ₂ η) := by
  sorry

lemma Kernel.piecewise_comp_right {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    {s : Set α} (hs : MeasurableSet s)
    (κ : Kernel α β) (η₁ η₂ : Kernel β γ) :
    Kernel.comp κ (Kernel.piecewise hs η₁ η₂) =
      Kernel.piecewise hs (Kernel.comp κ η₁) (Kernel.comp κ η₂) := by
  sorry

lemma Kernel.piecewise_ae_eq {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    {μ : Measure α} {s : Set α} (hs : MeasurableSet s)
    {κ η κ' η' : Kernel α β}
    (hκ : κ =ᵐ[μ.restrict s] κ')
    (hη : η =ᵐ[μ.restrict sᶜ] η') :
    Kernel.piecewise hs κ η =ᵐ[μ] Kernel.piecewise hs κ' η' := by
  sorry

lemma Kernel.lintegral_piecewise_indicator {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    {s : Set α} (hs : MeasurableSet s)
    (κ η : Kernel α β)
    (g : β → ℝ≥0∞) (a : α) :
    ∫⁻ b, g b ∂Kernel.piecewise hs κ η a =
      s.indicator (fun _ => ∫⁻ b, g b ∂κ a) a +
      sᶜ.indicator (fun _ => ∫⁻ b, g b ∂η a) a := by
  sorry

lemma Kernel.exists_ae_eq_isMarkovKernel_unique {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    {μ : Measure α} {κ η : Kernel α β}
    (hκ : ∀ᵐ a ∂μ, IsProbabilityMeasure (κ a))
    (hη : ∀ᵐ a ∂μ, IsProbabilityMeasure (η a))
    (h : κ =ᵐ[μ] η) :
    (∃ κ', κ =ᵐ[μ] κ' ∧ IsMarkovKernel κ') →
      (∃ η', η =ᵐ[μ] η' ∧ IsMarkovKernel η') := by
  sorry

lemma Kernel.exists_ae_eq_isMarkovKernel_const {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    {μ : Measure α} (μ' : Measure β)
    (hμ' : IsProbabilityMeasure μ') (hμ : μ ≠ 0) :
    ∃ κ : Kernel α β, (κ =ᵐ[μ] Kernel.const α μ') ∧ IsMarkovKernel κ := by
  sorry

lemma Kernel.boolKernel_apply_false {α : Type*}
    [MeasurableSpace α] {μ ν : Measure α} :
    Kernel.boolKernel μ ν false = μ := by
  sorry

lemma Kernel.boolKernel_apply_true {α : Type*}
    [MeasurableSpace α] {μ ν : Measure α} :
    Kernel.boolKernel μ ν true = ν := by
  sorry

lemma Kernel.boolKernel_comp_left {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    (μ ν : Measure α) (κ : Kernel α β) :
    Kernel.comp (Kernel.boolKernel μ ν) κ =
      Kernel.boolKernel (Measure.bind μ κ) (Measure.bind ν κ) := by
  sorry

lemma Kernel.boolKernel_comp_right {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    (κ₀ κ₁ : Kernel Bool α) (η : Kernel α β) :
    Kernel.comp (Kernel.boolKernel (κ₀ false) (κ₀ true)) η =
      Kernel.boolKernel (Kernel.comp (Kernel.const Bool (κ₀ false)) η ()
        ) (Kernel.comp (Kernel.const Bool (κ₀ true)) η ()) := by
  sorry

lemma Kernel.boolKernel_restrict {α : Type*}
    [MeasurableSpace α] {μ ν : Measure α}
    {s : Set α} (hs : MeasurableSet s) :
    (Kernel.boolKernel μ ν).restrict hs =
      Kernel.boolKernel (μ.restrict s) (ν.restrict s) := by
  sorry

lemma Kernel.boolKernel_comapRight {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    {μ ν : Measure β} {f : α → β} (hf : MeasurableEmbedding f) :
    Kernel.comapRight (Kernel.boolKernel μ ν) hf =
      Kernel.boolKernel (Measure.comap f μ) (Measure.comap f ν) := by
  sorry

lemma Kernel.boolKernel_map {α : Type*}
    [MeasurableSpace α]
    {μ ν : Measure α} {f : α → α} (hf : Measurable f) :
    Kernel.map (Kernel.boolKernel μ ν) f hf =
      Kernel.boolKernel (Measure.map f μ) (Measure.map f ν) := by
  sorry

lemma Kernel.boolKernel_piecewise {α : Type*}
    [MeasurableSpace α]
    {μ ν : Measure α} {s : Set Bool} :
    Kernel.piecewise (by infer_instance : MeasurableSet s)
      (Kernel.boolKernel μ ν) (Kernel.boolKernel ν μ) =
      Kernel.boolKernel μ ν := by
  sorry

lemma Kernel.boolKernel_id {α : Type*}
    [MeasurableSpace α] (μ : Measure α) :
    Kernel.boolKernel μ μ = Kernel.const Bool μ := by
  sorry

lemma Kernel.ofFunOfCountable_apply {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    [Countable α] [MeasurableSingletonClass α]
    (f : α → Measure β) (a : α) :
    Kernel.ofFunOfCountable f a = f a := by
  sorry

lemma Kernel.ofFunOfCountable_const {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    [Countable α] [MeasurableSingletonClass α]
    (μ : Measure β) :
    Kernel.ofFunOfCountable (fun _ : α => μ) = Kernel.const α μ := by
  sorry

lemma Kernel.ofFunOfCountable_restrict {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    [Countable α] [MeasurableSingletonClass α]
    (f : α → Measure β) {s : Set β} (hs : MeasurableSet s) :
    (Kernel.ofFunOfCountable f).restrict hs =
      Kernel.ofFunOfCountable (fun a => (f a).restrict s) := by
  sorry

lemma Kernel.ofFunOfCountable_comapRight {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    [Countable α] [MeasurableSingletonClass α]
    (f : α → Measure β) {g : γ → β} (hg : MeasurableEmbedding g) :
    Kernel.comapRight (Kernel.ofFunOfCountable f) hg =
      Kernel.ofFunOfCountable (fun a => Measure.comap g (f a)) := by
  sorry

lemma Kernel.ofFunOfCountable_lintegral {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    [Countable α] [MeasurableSingletonClass α]
    (f : α → Measure β) (g : β → ℝ≥0∞)
    (hg : Measurable g) (a : α) :
    ∫⁻ x, g x ∂Kernel.ofFunOfCountable f a =
      ∫⁻ x, g x ∂f a := by
  sorry

lemma Kernel.sum_const_apply {α β ι : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    [Countable ι]
    (μ : ι → Measure β) (a : α) :
    (Kernel.sum (fun n => Kernel.const α (μ n)) a) =
      Measure.sum μ := by
  sorry

lemma Kernel.sum_const_restrict {α β ι : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    [Countable ι]
    (μ : ι → Measure β) {s : Set β} (hs : MeasurableSet s) :
    (Kernel.sum (fun n => Kernel.const α (μ n))).restrict hs =
      Kernel.const α ((Measure.sum μ).restrict s) := by
  sorry

lemma Kernel.sum_const_lintegral {α β ι : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    [Countable ι]
    (μ : ι → Measure β) (g : β → ℝ≥0∞)
    (hg : Measurable g) (a : α) :
    ∫⁻ x, g x ∂(Kernel.sum fun n => Kernel.const α (μ n)) a =
      ∑' n, ∫⁻ x, g x ∂μ n := by
  sorry

lemma Kernel.restrict_lintegral_indicator {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    (κ : Kernel α β) {s : Set β} (hs : MeasurableSet s)
    (a : α) (f : β → ℝ≥0∞) :
    ∫⁻ x, s.indicator f x ∂κ.restrict hs a =
      ∫⁻ x in s, f x ∂κ a := by
  sorry

lemma Kernel.restrict_comp_left {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (κ : Kernel α β) (η : Kernel β γ)
    {s : Set γ} (hs : MeasurableSet s) :
    (Kernel.comp κ η).restrict hs =
      Kernel.comp κ (η.restrict hs) := by
  sorry

lemma Kernel.restrict_comp_right {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (κ : Kernel α β) (η : Kernel β γ)
    {s : Set β} (hs : MeasurableSet s) :
    (κ.restrict hs).comp η =
      (κ.comp η).restrict (MeasurableSet.preimage measurable_fst hs) := by
  sorry
