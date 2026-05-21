import Mathlib

/-! ### Extra lemmas about `Filter.Germ.value` and algebraic structures -/

variable {X Y Z : Type*} [TopologicalSpace X] {x : X}

namespace Filter.Germ

lemma value_eq_iff {α : Type*} [TopologicalSpace X] {x : X} (φ ψ : Germ (𝓝 x) α) :
    φ.value = ψ.value ↔ (∃ᶠ y in 𝓝 x, Quot.out φ y = Quot.out ψ y) := by
  sorry

lemma value_eq_iff_coe {α : Type*} [TopologicalSpace X] {x : X}
    (f g : X → α) :
    (Filter.Germ.value (f : Germ (𝓝 x) α) =
      Filter.Germ.value (g : Germ (𝓝 x) α)) ↔ f x = g x := by
  sorry

lemma value_comp {α β γ : Type*} [TopologicalSpace X] {x : X}
    (φ : Germ (𝓝 x) α) (f : α → β) :
    (φ.map f).value = f φ.value := by
  sorry

lemma value_comp₂ {α β γ : Type*} [TopologicalSpace X] {x : X}
    (φ : Germ (𝓝 x) α) (ψ : Germ (𝓝 x) β) (f : α → β → γ) :
    (φ.map₂ ψ f).value = f φ.value ψ.value := by
  sorry

lemma value_mul {E : Type*} [Monoid E] [TopologicalSpace X] {x : X}
    (φ ψ : Germ (𝓝 x) E) :
    (φ * ψ).value = φ.value * ψ.value := by
  sorry

lemma value_inv {E : Type*} [Group E] [TopologicalSpace X] {x : X}
    (φ : Germ (𝓝 x) E) :
    (φ⁻¹).value = (φ.value)⁻¹ := by
  sorry

lemma value_div {E : Type*} [Group E] [TopologicalSpace X] {x : X}
    (φ ψ : Germ (𝓝 x) E) :
    (φ / ψ).value = φ.value / ψ.value := by
  sorry

lemma value_pow {E : Type*} [Monoid E] [TopologicalSpace X] {x : X}
    (φ : Germ (𝓝 x) E) (n : ℕ) :
    (φ ^ n).value = φ.value ^ n := by
  sorry

lemma value_zsmul {E : Type*} [AddGroup E] [TopologicalSpace X] {x : X}
    (φ : Germ (𝓝 x) E) (z : ℤ) :
    (z • φ).value = z • φ.value := by
  sorry

lemma value_nnnorm_eq {E : Type*} [SeminormedAddGroup E] [TopologicalSpace X] {x : X}
    (φ : Germ (𝓝 x) E) :
    (φ.map fun x => ‖x‖₊).value = ‖φ.value‖₊ := by
  sorry

lemma value_norm_eq {E : Type*} [SeminormedAddGroup E] [TopologicalSpace X] {x : X}
    (φ : Germ (𝓝 x) E) :
    (φ.map fun x => ‖x‖).value = ‖φ.value‖ := by
  sorry

lemma value_le_iff {E : Type*} [TopologicalSpace X] [Preorder E] {x : X}
    (φ ψ : Germ (𝓝 x) E) :
    φ.value ≤ ψ.value ↔ (∃ᶠ y in 𝓝 x, Quot.out φ y ≤ Quot.out ψ y) := by
  sorry

lemma value_lt_iff {E : Type*} [TopologicalSpace X] [Preorder E] {x : X}
    (φ ψ : Germ (𝓝 x) E) :
    φ.value < ψ.value ↔ (∃ᶠ y in 𝓝 x, Quot.out φ y < Quot.out ψ y) := by
  sorry

lemma value_sup {E : Type*} [TopologicalSpace X] [SemilatticeSup E] {x : X}
    (φ ψ : Germ (𝓝 x) E) :
    (φ ⊔ ψ).value = φ.value ⊔ ψ.value := by
  sorry

lemma value_inf {E : Type*} [TopologicalSpace X] [SemilatticeInf E] {x : X}
    (φ ψ : Germ (𝓝 x) E) :
    (φ ⊓ ψ).value = φ.value ⊓ ψ.value := by
  sorry

lemma value_neg {E : Type*} [AddGroup E] [TopologicalSpace X] {x : X}
    (φ : Germ (𝓝 x) E) :
    (-φ).value = -φ.value := by
  sorry

lemma value_sub {E : Type*} [AddGroup E] [TopologicalSpace X] {x : X}
    (φ ψ : Germ (𝓝 x) E) :
    (φ - ψ).value = φ.value - ψ.value := by
  sorry

lemma value_isUnit {R : Type*} [Monoid R] [TopologicalSpace X] {x : X}
    (φ : Germ (𝓝 x) R) (h : IsUnit φ.value) :
    IsUnit φ := by
  sorry

lemma value_injective_of_injective {E : Type*} [TopologicalSpace X]
    {x : X} {α : Type*} (f : α → Germ (𝓝 x) E)
    (hf : ∀ a, (f a).value = (f default).value → a = default) :
    Function.Injective fun a => (f a).value := by
  sorry

lemma value_comp_tendsto {α β : Type*} [TopologicalSpace α] [TopologicalSpace β]
    {x : α} {l : Filter β} (φ : Germ (𝓝 x) β) (f : β → α)
    (hf : Tendsto f l (𝓝 x)) :
    (φ.compTendsto f hf).value = φ.value := by
  sorry

lemma value_const {α : Type*} [TopologicalSpace X] {x : X} (a : α) :
    (Filter.Germ.value ((fun _ : X => a) : Germ (𝓝 x) α)) = a := by
  sorry

lemma value_eq_of_eventually_eq {α : Type*} [TopologicalSpace X] {x : X}
    {f g : X → α} (h : f =ᶠ[𝓝 x] g) :
    Filter.Germ.value (f : Germ (𝓝 x) α) =
      Filter.Germ.value (g : Germ (𝓝 x) α) := by
  sorry

lemma value_eq_of_eqOn_nhd {α : Type*} [TopologicalSpace X] {x : X}
    {f g : X → α} (s : Set X) (hs : s ∈ 𝓝 x) (hfg : EqOn f g s) :
    Filter.Germ.value (f : Germ (𝓝 x) α) =
      Filter.Germ.value (g : Germ (𝓝 x) α) := by
  sorry

lemma value_add {E : Type*} [AddMonoid E] [TopologicalSpace X] {x : X}
    (φ ψ : Germ (𝓝 x) E) :
    (φ + ψ).value = φ.value + ψ.value := by
  sorry

lemma value_smulₗ {𝕜 E : Type*} [Semiring 𝕜] [AddCommMonoid E] [Module 𝕜 E]
    [TopologicalSpace X] {x : X}
    (c : 𝕜) (φ : Germ (𝓝 x) E) :
    (c • φ).value = c • φ.value := by
  sorry

lemma valueRingHom_injective {X E : Type*}
    [TopologicalSpace X] {x : X} [Semiring E] :
    Function.LeftInverse (fun e : E => (↑(fun _ : X => e) : Germ (𝓝 x) E))
      (Filter.Germ.valueRingHom (X := X) (x := x)) := by
  sorry

lemma value_orderIso_image {E : Type*} [TopologicalSpace X] [LinearOrderedRing E]
    {x : X} :
    StrictMono fun φ : Germ (𝓝 x) E => φ.value := by
  sorry

/-! ### Extra lemmas on `RestrictGermPredicate` -/

open Filter Set

variable {f g : X → Y} {A B : Set X}

lemma RestrictGermPredicate_mono
    {P : ∀ x : X, Germ (𝓝 x) Y → Prop}
    (hAB : A ⊆ B) (x : X) (φ : Germ (𝓝 x) Y) :
    RestrictGermPredicate P B x φ → RestrictGermPredicate P A x φ := by
  sorry

lemma RestrictGermPredicate_inter
    {P : ∀ x : X, Germ (𝓝 x) Y → Prop}
    (A B : Set X) (x : X) (φ : Germ (𝓝 x) Y) :
    RestrictGermPredicate P (A ∩ B) x φ ↔
      (RestrictGermPredicate P A x φ ∧ RestrictGermPredicate P B x φ) := by
  sorry

lemma RestrictGermPredicate_univ
    {P : ∀ x : X, Germ (𝓝 x) Y → Prop}
    (x : X) (φ : Germ (𝓝 x) Y) :
    RestrictGermPredicate P univ x φ ↔ P x φ := by
  sorry

lemma RestrictGermPredicate_empty
    {P : ∀ x : X, Germ (𝓝 x) Y → Prop}
    (x : X) (φ : Germ (𝓝 x) Y) :
    RestrictGermPredicate P ∅ x φ := by
  sorry

lemma RestrictGermPredicate_congr_on
    {P Q : ∀ x : X, Germ (𝓝 x) Y → Prop}
    (hPQ : ∀ᶠ x in 𝓝ˢ A, ∀ φ, P x φ ↔ Q x φ)
    (x : X) (φ : Germ (𝓝 x) Y) :
    RestrictGermPredicate P A x φ ↔ RestrictGermPredicate Q A x φ := by
  sorry

lemma RestrictGermPredicate_imp
    {P Q : ∀ x : X, Germ (𝓝 x) Y → Prop}
    (h : ∀ᶠ x in 𝓝ˢ A, ∀ φ, P x φ → Q x φ)
    (x : X) (φ : Germ (𝓝 x) Y) :
    RestrictGermPredicate P A x φ → RestrictGermPredicate Q A x φ := by
  sorry

lemma forall_restrictGermPredicate_iff_nhdsWithin
    {P : ∀ x : X, Germ (𝓝 x) Y → Prop} :
    (∀ x ∈ A, RestrictGermPredicate P A x f) ↔
      ∀ᶠ x in 𝓝[≤] A, P x f := by
  sorry

lemma RestrictGermPredicate_of_eventually
    {P : ∀ x : X, Germ (𝓝 x) Y → Prop}
    (h : ∀ᶠ x in 𝓝ˢ A, P x f)
    (x : X) (hx : x ∈ A) :
    RestrictGermPredicate P A x f := by
  sorry

lemma RestrictGermPredicate_comp
    {P : ∀ x : X, Germ (𝓝 x) Z → Prop}
    (h : ∀ x, RestrictGermPredicate P A x (fun y => g (f y)))
    (x : X) :
    RestrictGermPredicate P A x (g ∘ f) := by
  sorry

lemma RestrictGermPredicate_and
    {P Q : ∀ x : X, Germ (𝓝 x) Y → Prop}
    (x : X) (φ : Germ (𝓝 x) Y) (A : Set X) :
    RestrictGermPredicate (fun x φ => P x φ ∧ Q x φ) A x φ ↔
      (RestrictGermPredicate P A x φ ∧ RestrictGermPredicate Q A x φ) := by
  sorry

lemma RestrictGermPredicate_or
    {P Q : ∀ x : X, Germ (𝓝 x) Y → Prop}
    (x : X) (φ : Germ (𝓝 x) Y) (A : Set X) :
    RestrictGermPredicate (fun x φ => P x φ ∨ Q x φ) A x φ ↔
      (RestrictGermPredicate P A x φ ∨ RestrictGermPredicate Q A x φ) := by
  sorry

lemma RestrictGermPredicate_not
    {P : ∀ x : X, Germ (𝓝 x) Y → Prop}
    (x : X) (φ : Germ (𝓝 x) Y) (A : Set X) :
    RestrictGermPredicate (fun x φ => ¬ P x φ) A x φ ↔
      (x ∉ A ∨ ¬ RestrictGermPredicate P A x φ) := by
  sorry

/-! ### Extra lemmas on `sliceLeft` and `sliceRight` -/

namespace Filter.Germ

variable [TopologicalSpace Y] {p : X × Y}

lemma sliceLeft_comp
    (P : Germ (𝓝 p) Z) (h : Z → Z) :
    (P.map h).sliceLeft = (P.sliceLeft).map h := by
  sorry

lemma sliceRight_comp
    (P : Germ (𝓝 p) Z) (h : Z → Z) :
    (P.map h).sliceRight = (P.sliceRight).map h := by
  sorry

lemma sliceLeft_value (P : Germ (𝓝 p) Z) :
    (P.sliceLeft).value = P.value := by
  sorry

lemma sliceRight_value (P : Germ (𝓝 p) Z) :
    (P.sliceRight).value = P.value := by
  sorry

lemma sliceLeft_const (z : Z) :
    (Filter.Germ.sliceLeft (p := p) (↑(fun _ => z) : Germ (𝓝 p) Z)) =
      (↑(fun _ : X => z) : Germ (𝓝 p.1) Z) := by
  sorry

lemma sliceRight_const (z : Z) :
    (Filter.Germ.sliceRight (p := p) (↑(fun _ => z) : Germ (𝓝 p) Z)) =
      (↑(fun _ : Y => z) : Germ (𝓝 p.2) Z) := by
  sorry

lemma sliceLeft_isConstant {P : Germ (𝓝 p) Z}
    (h : P.IsConstant) : (P.sliceLeft).IsConstant := by
  sorry

lemma sliceRight_isConstant {P : Germ (𝓝 p) Z}
    (h : P.IsConstant) : (P.sliceRight).IsConstant := by
  sorry

lemma sliceLeft_comp_tendsto {α : Type*} [TopologicalSpace α]
    {p : α × Y} (f : α → X) (hf : ContinuousAt f p.1)
    (P : Germ (𝓝 (f p.1, p.2)) Z) :
    P.sliceLeft.compTendsto f hf = P.compTendsto (fun x => (f x, p.2)) ?_ := by
  sorry

lemma sliceRight_comp_tendsto {β : Type*} [TopologicalSpace β]
    {p : X × β} (g : β → Y) (hg : ContinuousAt g p.2)
    (P : Germ (𝓝 (p.1, g p.2)) Z) :
    P.sliceRight.compTendsto g hg = P.compTendsto (fun y => (p.1, g y)) ?_ := by
  sorry

lemma sliceLeft_eq_of_eq_fst {p q : X × Y} (h : p.1 = q.1) (P : Germ (𝓝 p) Z) :
    P.sliceLeft == (P.compTendsto (fun x => (x, q.2)) ?_).sliceLeft := by
  sorry

lemma sliceRight_eq_of_eq_snd {p q : X × Y} (h : p.2 = q.2) (P : Germ (𝓝 p) Z) :
    P.sliceRight == (P.compTendsto (fun y => (q.1, y)) ?_).sliceRight := by
  sorry

/-! ### Germs and locally constant functions -/

end Filter.Germ

lemma IsLocallyConstant.germ_isConstant
    {X Y : Type*} [TopologicalSpace X] (f : X → Y)
    (hf : IsLocallyConstant f) (x : X) :
    (f : Filter.Germ (𝓝 x) Y).IsConstant := by
  sorry

lemma IsLocallyConstant_of_germ_eq
    {X Y : Type*} [TopologicalSpace X]
    (f : X → Y)
    (h : ∀ x y, (f : Filter.Germ (𝓝 x) Y) = (f : Filter.Germ (𝓝 y) Y)) :
    IsLocallyConstant f := by
  sorry

lemma IsLocallyConstant.comp_germ
    {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (g : Y → Z)
    (hf : IsLocallyConstant f) :
    ∀ x, ((g ∘ f) : Filter.Germ (𝓝 x) Z).IsConstant := by
  sorry

lemma eq_of_germ_isConstant_on_connected
    {X Y : Type*} [TopologicalSpace X]
    [i : ConnectedSpace X]
    {f : X → Y}
    (h : ∀ x, (f : Filter.Germ (𝓝 x) Y).IsConstant) :
    ∀ x y, f x = f y := by
  sorry

lemma eq_of_germ_isConstant_on_subset_connected
    {X Y : Type*} [TopologicalSpace X]
    {s : Set X} (hs : IsConnected s) {f : X → Y}
    (h : ∀ x ∈ s, (f : Filter.Germ (𝓝 x) Y).IsConstant) :
    ∀ x ∈ s, ∀ y ∈ s, f x = f y := by
  sorry

lemma IsLocallyConstant.comp_germ_subtype
    {X Y : Type*} [TopologicalSpace X] {s : Set X}
    (f : X → Y) (hf : IsLocallyConstant f) :
    ∀ x : s, ((f ∘ Subtype.val) : Filter.Germ (𝓝 x) Y).IsConstant := by
  sorry

/-! ### Germs and `Continuous` -/

lemma continuousAt_iff_germ_eq
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (x : X) :
    ContinuousAt f x ↔
      ∀ g : X → X, g x = x → (f ∘ g : Filter.Germ (𝓝 x) Y) =
        (f : Filter.Germ (𝓝 x) Y) := by
  sorry

lemma germ_eq_of_eqOn_nhdset
    {X Y : Type*} [TopologicalSpace X]
    (f g : X → Y) {s : Set X} {x : X}
    (hx : x ∈ s) (hs : s ∈ 𝓝 x) (hfg : EqOn f g s) :
    (f : Filter.Germ (𝓝 x) Y) = (g : Filter.Germ (𝓝 x) Y) := by
  sorry

/-! ### Interaction with `LocallyConstant` -/

namespace LocallyConstant

variable {X Y : Type*} [TopologicalSpace X]

lemma germ_isConstant (f : LocallyConstant X Y) (x : X) :
    ((f : X → Y) : Filter.Germ (𝓝 x) Y).IsConstant := by
  sorry

lemma germ_eq_iff_eq (f g : LocallyConstant X Y) :
    (∀ x, ((f : X → Y) : Filter.Germ (𝓝 x) Y) =
      ((g : X → Y) : Filter.Germ (𝓝 x) Y)) ↔ f = g := by
  sorry

lemma eq_of_germ_eq (f g : LocallyConstant X Y)
    (h : ∀ x, ((f : X → Y) : Filter.Germ (𝓝 x) Y) =
      ((g : X → Y) : Filter.Germ (𝓝 x) Y)) :
    f = g := by
  sorry

end LocallyConstant

/-! ### Germs and order / lattice structures -/

namespace Filter.Germ

variable {E : Type*} [TopologicalSpace X] {x : X}

lemma isMaxOn_of_germ
    [Preorder E] (f : X → E) (x : X)
    (h : ∀ᶠ y in 𝓝 x, f y ≤ f x) :
    IsMaxOn f {x} x := by
  sorry

lemma isMinOn_of_germ
    [Preorder E] (f : X → E) (x : X)
    (h : ∀ᶠ y in 𝓝 x, f x ≤ f y) :
    IsMinOn f {x} x := by
  sorry

lemma value_supr {ι : Sort*} [CompleteLattice E]
    (φ : ι → Germ (𝓝 x) E) :
    (⨆ i, φ i).value = ⨆ i, (φ i).value := by
  sorry

lemma value_infi {ι : Sort*} [CompleteLattice E]
    (φ : ι → Germ (𝓝 x) E) :
    (⨅ i, φ i).value = ⨅ i, (φ i).value := by
  sorry

/-! ### Germs and filter operations -/

lemma map_nhds_germ_eq
    {α β : Type*} [TopologicalSpace α] [TopologicalSpace β]
    (f : α → β) (x : α) :
    (Filter.map (fun g : Germ (𝓝 x) α => (g : α → α) x) ⊥) =
      𝓝 x := by
  sorry

lemma tendsto_iff_germ
    {α β : Type*} [TopologicalSpace α] [TopologicalSpace β]
    (f : α → β) {l : Filter α} {x : α} :
    Tendsto f l (𝓝 x) ↔
      ∀ᶠ g in l, (f : α → β) =ᶠ[𝓝 x] fun _ => f x := by
  sorry

/-! ### More algebra on `Germ` -/

variable {R : Type*} [Semiring R]

lemma value_sum {ι : Type*} (s : Finset ι) (φ : ι → Germ (𝓝 x) R) :
    (∑ i in s, φ i).value = ∑ i in s, (φ i).value := by
  sorry

lemma value_prod {ι : Type*} [Monoid R]
    (s : Finset ι) (φ : ι → Germ (𝓝 x) R) :
    (∏ i in s, φ i).value = ∏ i in s, (φ i).value := by
  sorry

lemma value_map_mul {R S : Type*} [Monoid R] [Monoid S]
    (φ : R →* S) (g : Germ (𝓝 x) R) :
    (g.map φ).value = φ g.value := by
  sorry

lemma value_map_add {R S : Type*} [AddMonoid R] [AddMonoid S]
    (φ : R →+ S) (g : Germ (𝓝 x) R) :
    (g.map φ).value = φ g.value := by
  sorry

lemma value_map_ring {R S : Type*} [Semiring R] [Semiring S]
    (φ : R →+* S) (g : Germ (𝓝 x) R) :
    (g.map φ).value = φ g.value := by
  sorry

/-! ### Germs of compositions and products -/

lemma value_comp_comp
    {α β γ : Type*} [TopologicalSpace X] {x : X}
    (f : α → β) (g : β → γ) (φ : Germ (𝓝 x) α) :
    (φ.map (g ∘ f)).value = g (f φ.value) := by
  sorry

lemma value_prod_mk
    {α β : Type*} [TopologicalSpace X] {x : X}
    (φ : Germ (𝓝 x) α) (ψ : Germ (𝓝 x) β) :
    ((φ, ψ) : Germ (𝓝 x) (α × β)).value = (φ.value, ψ.value) := by
  sorry

lemma value_fst
    {α β : Type*} [TopologicalSpace X] {x : X}
    (φ : Germ (𝓝 x) (α × β)) :
    (φ.map Prod.fst).value = (φ.value).1 := by
  sorry

lemma value_snd
    {α β : Type*} [TopologicalSpace X] {x : X}
    (φ : Germ (𝓝 x) (α × β)) :
    (φ.map Prod.snd).value = (φ.value).2 := by
  sorry

/-! ### Miscellaneous interaction lemmas -/

lemma eq_iff_germ_eq {X Y : Type*} [TopologicalSpace X]
    (f g : X → Y) :
    (∀ x, f x = g x) ↔
      ∀ x, (f : Filter.Germ (𝓝 x) Y) = (g : Filter.Germ (𝓝 x) Y) := by
  sorry

lemma germ_comp_eq
    {X Y Z : Type*} [TopologicalSpace X]
    (f : X → Y) (g : Y → Z) (x : X) :
    ((g ∘ f) : Filter.Germ (𝓝 x) Z) =
      (g : Y → Z) ∘ (f : Filter.Germ (𝓝 x) Y) := by
  sorry

lemma germ_eq_of_eq_on_nhd
    {X Y : Type*} [TopologicalSpace X]
    (f g : X → Y) (x : X)
    (h : ∀ᶠ y in 𝓝 x, f y = g y) :
    (f : Filter.Germ (𝓝 x) Y) = (g : Filter.Germ (𝓝 x) Y) := by
  sorry

/-! ### Extra lemma about `Germ.coe_prod` -/

lemma Germ.coe_sum {α : Type*} (l : Filter α) (R : Type*) [AddCommMonoid R]
    {ι} (f : ι → α → R) (s : Finset ι) :
    ((∑ i in s, f i : α → R) : Germ l R) = ∑ i in s, (f i : Germ l R) := by
  sorry