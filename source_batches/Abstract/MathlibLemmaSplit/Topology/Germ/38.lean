import Mathlib


/-! ### Extra lemmas about `Filter.Germ.value` and algebraic structures -/

variable {X Y Z : Type*} [TopologicalSpace X] {x : X}

namespace Filter.Germ
lemma RestrictGermPredicate_not
    {P : ∀ x : X, Germ (𝓝 x) Y → Prop}
    (x : X) (φ : Germ (𝓝 x) Y) (A : Set X) :
    RestrictGermPredicate (fun x φ => ¬ P x φ) A x φ ↔
      (x ∉ A ∨ ¬ RestrictGermPredicate P A x φ) := by
  sorry

/-! ### Extra lemmas on `sliceLeft` and `sliceRight` -/

namespace Filter.Germ

variable [TopologicalSpace Y] {p : X × Y}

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
