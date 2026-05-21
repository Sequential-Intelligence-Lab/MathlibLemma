import Mathlib

lemma Filter.atTop_antitone {α β} [Preorder α] [IsDirected α (· ≤ ·)] [Preorder β]
    {f g : α → β} (hf : Antitone f) (hg : Antitone g)
    (h : ∀ᶠ x in Filter.atTop, f x ≤ g x) :
    Filter.Tendsto (fun x => f x - g x) Filter.atTop Filter.atTop := by
  sorry

lemma Filter.tendsto_atTop_iff_nat {α} [Preorder α] {f : ℕ → α} {l : Filter α} :
    Filter.Tendsto f Filter.atTop l ↔
      ∀ s ∈ l, ∃ N, ∀ n ≥ N, f n ∈ s := by
  sorry

lemma Filter.tendsto_atBot_iff_nat {α} [Preorder α] {f : ℕ → α} {l : Filter α} :
    Filter.Tendsto f Filter.atBot l ↔
      ∀ s ∈ l, ∃ N, ∀ n ≤ N, f n ∈ s := by
  sorry

lemma Filter.tendsto_atTop_const_iff {α β} [Preorder α] [IsDirected α (· ≤ ·)]
    {c : β} {l : Filter β} :
    Filter.Tendsto (fun _ : α => c) Filter.atTop l ↔ l ≤ Filter.pure c := by
  sorry

lemma Filter.tendsto_atBot_const_iff {α β} [Preorder α] [IsDirected α (· ≥ ·)]
    {c : β} {l : Filter β} :
    Filter.Tendsto (fun _ : α => c) Filter.atBot l ↔ l ≤ Filter.pure c := by
  sorry

lemma Filter.tendsto_atTop_principal_iff_subset {α β} [Preorder α] [IsDirected α (· ≤ ·)]
    {f : α → β} {s : Set β} :
    Filter.Tendsto f Filter.atTop (Filter.principal s) ↔
      ∀ᶠ a in Filter.atTop, f a ∈ s := by
  sorry

lemma Filter.tendsto_atBot_principal_iff_subset {α β} [Preorder α] [IsDirected α (· ≥ ·)]
    {f : α → β} {s : Set β} :
    Filter.Tendsto f Filter.atBot (Filter.principal s) ↔
      ∀ᶠ a in Filter.atBot, f a ∈ s := by
  sorry

lemma Filter.tendsto_atTop_atTop_of_le_const {α β} [Preorder α] [IsDirected α (· ≤ ·)]
    [Preorder β] {f : α → β} {c : β}
    (hf : Monotone f) (hc : ∀ a, c ≤ f a) :
    Filter.Tendsto f Filter.atTop Filter.atTop := by
  sorry

lemma Filter.tendsto_atTop_atTop_of_const_le {α β} [Preorder α] [IsDirected α (· ≤ ·)]
    [Preorder β] {f : α → β} {c : β}
    (hf : Monotone f) (hc : ∀ a, f a ≤ c → False) :
    Filter.Tendsto f Filter.atTop Filter.atTop := by
  sorry

lemma Filter.tendsto_atTop_atBot_of_antitone_unbounded {α β}
    [Preorder α] [IsDirected α (· ≤ ·)] [Preorder β]
    {f : α → β} (hf : Antitone f)
    (h : ∀ b, ∃ a, f a ≤ b) :
    Filter.Tendsto f Filter.atTop Filter.atBot := by
  sorry

lemma Filter.tendsto_atBot_atTop_of_antitone_unbounded {α β}
    [Preorder α] [IsDirected α (· ≥ ·)] [Preorder β]
    {f : α → β} (hf : Antitone f)
    (h : ∀ b, ∃ a, b ≤ f a) :
    Filter.Tendsto f Filter.atBot Filter.atTop := by
  sorry

lemma Filter.atTop_isBoundedUnder_le_iff {α β} [Preorder α] [IsDirected α (· ≤ ·)]
    [Preorder β] {f : α → β} :
    (Filter.atTop.IsBoundedUnder (· ≤ ·) f) ↔ ∃ b, ∀ a, f a ≤ b := by
  sorry

lemma Filter.atTop_isBoundedUnder_ge_iff {α β} [Preorder α] [IsDirected α (· ≤ ·)]
    [Preorder β] {f : α → β} :
    (Filter.atTop.IsBoundedUnder (· ≥ ·) f) ↔ ∃ b, ∀ a, b ≤ f a := by
  sorry

lemma Filter.atBot_isBoundedUnder_le_iff {α β} [Preorder α] [IsDirected α (· ≥ ·)]
    [Preorder β] {f : α → β} :
    (Filter.atBot.IsBoundedUnder (· ≤ ·) f) ↔ ∃ b, ∀ a, f a ≤ b := by
  sorry

lemma Filter.atBot_isBoundedUnder_ge_iff {α β} [Preorder α] [IsDirected α (· ≥ ·)]
    [Preorder β] {f : α → β} :
    (Filter.atBot.IsBoundedUnder (· ≥ ·) f) ↔ ∃ b, ∀ a, b ≤ f a := by
  sorry

lemma Filter.eventually_atTop_of_forall {α} [Preorder α] [IsDirected α (· ≤ ·)]
    {p : α → Prop} (h : ∀ a, p a) :
    (∀ᶠ a in Filter.atTop, p a) := by
  sorry

lemma Filter.eventually_atBot_of_forall {α} [Preorder α] [IsDirected α (· ≥ ·)]
    {p : α → Prop} (h : ∀ a, p a) :
    (∀ᶠ a in Filter.atBot, p a) := by
  sorry

lemma Filter.frequently_atTop_of_frequently {α} [Preorder α] [IsDirected α (· ≤ ·)]
    {p q : α → Prop}
    (hpq : ∀ᶠ a in Filter.atTop, p a → q a)
    (hp : ∃ᶠ a in Filter.atTop, p a) :
    ∃ᶠ a in Filter.atTop, q a := by
  sorry

lemma Filter.frequently_atBot_of_frequently {α} [Preorder α] [IsDirected α (· ≥ ·)]
    {p q : α → Prop}
    (hpq : ∀ᶠ a in Filter.atBot, p a → q a)
    (hp : ∃ᶠ a in Filter.atBot, p a) :
    ∃ᶠ a in Filter.atBot, q a := by
  sorry

lemma Filter.subseq_tendsto_atTop {α β}
    [Preorder α] [IsDirected α (· ≤ ·)]
    {f : α → β} {g : ℕ → α} {l : Filter β}
    (hg : Filter.Tendsto g Filter.atTop Filter.atTop)
    (hf : Filter.Tendsto f Filter.atTop l) :
    Filter.Tendsto (fun n => f (g n)) Filter.atTop l := by
  sorry

lemma Filter.subseq_tendsto_atBot {α β}
    [Preorder α] [IsDirected α (· ≥ ·)]
    {f : α → β} {g : ℕ → α} {l : Filter β}
    (hg : Filter.Tendsto g Filter.atTop Filter.atBot)
    (hf : Filter.Tendsto f Filter.atBot l) :
    Filter.Tendsto (fun n => f (g n)) Filter.atTop l := by
  sorry

lemma Filter.tendsto_atTop_of_subseq_tendsto {α β}
    [Preorder α] [IsDirected α (· ≤ ·)]
    {f : α → β} {g : ℕ → α} {l : Filter β}
    (hg : Filter.Tendsto g Filter.atTop Filter.atTop)
    (hfg : Filter.Tendsto (fun n => f (g n)) Filter.atTop l)
    (hfmono : Monotone f) :
    Filter.Tendsto f Filter.atTop l := by
  sorry

lemma Filter.tendsto_atBot_of_subseq_tendsto {α β}
    [Preorder α] [IsDirected α (· ≥ ·)]
    {f : α → β} {g : ℕ → α} {l : Filter β}
    (hg : Filter.Tendsto g Filter.atTop Filter.atBot)
    (hfg : Filter.Tendsto (fun n => f (g n)) Filter.atTop l)
    (hfmono : Monotone f) :
    Filter.Tendsto f Filter.atBot l := by
  sorry

lemma Filter.map_atTop_le_iff {α β}
    [Preorder α] [IsDirected α (· ≤ ·)]
    {f : α → β} {l : Filter β} :
    Filter.map f Filter.atTop ≤ l ↔
      ∀ s ∈ l, ∃ a, ∀ b ≥ a, f b ∈ s := by
  sorry

lemma Filter.map_atBot_le_iff {α β}
    [Preorder α] [IsDirected α (· ≥ ·)]
    {f : α → β} {l : Filter β} :
    Filter.map f Filter.atBot ≤ l ↔
      ∀ s ∈ l, ∃ a, ∀ b ≤ a, f b ∈ s := by
  sorry

lemma Filter.atTop_sup_eq {α} [SemilatticeSup α] [IsDirected α (· ≤ ·)] :
    (Filter.atTop : Filter α) = Filter.comap (fun a : α × α => a.1 ⊔ a.2) Filter.atTop := by
  sorry

lemma Filter.atBot_inf_eq {α} [SemilatticeInf α] [IsDirected α (· ≥ ·)] :
    (Filter.atBot : Filter α) = Filter.comap (fun a : α × α => a.1 ⊓ a.2) Filter.atBot := by
  sorry

lemma Filter.atTop_prod_atTop_eq {α β}
    [Preorder α] [IsDirected α (· ≤ ·)]
    [Preorder β] [IsDirected β (· ≤ ·)] :
    (Filter.atTop : Filter (α × β)) =
      Filter.comap Prod.fst Filter.atTop ⊓
      Filter.comap Prod.snd Filter.atTop := by
  sorry

lemma Filter.atBot_prod_atBot_eq {α β}
    [Preorder α] [IsDirected α (· ≥ ·)]
    [Preorder β] [IsDirected β (· ≥ ·)] :
    (Filter.atBot : Filter (α × β)) =
      Filter.comap Prod.fst Filter.atBot ⊓
      Filter.comap Prod.snd Filter.atBot := by
  sorry

lemma Filter.tendsto_atTop_prod {α β γ}
    [Preorder α] [IsDirected α (· ≤ ·)]
    [Preorder β] [IsDirected β (· ≤ ·)]
    {f : γ → α} {g : γ → β} {l : Filter γ} :
    Filter.Tendsto (fun x => (f x, g x)) l Filter.atTop ↔
      Filter.Tendsto f l Filter.atTop ∧
      Filter.Tendsto g l Filter.atTop := by
  sorry

lemma Filter.tendsto_atBot_prod {α β γ}
    [Preorder α] [IsDirected α (· ≥ ·)]
    [Preorder β] [IsDirected β (· ≥ ·)]
    {f : γ → α} {g : γ → β} {l : Filter γ} :
    Filter.Tendsto (fun x => (f x, g x)) l Filter.atBot ↔
      Filter.Tendsto f l Filter.atBot ∧
      Filter.Tendsto g l Filter.atBot := by
  sorry

lemma Filter.atTop_of_subseq_eq {α}
    [Preorder α] [IsDirected α (· ≤ ·)]
    {f : ℕ → α} {g : ℕ → ℕ} (hg : StrictMono g)
    (h : Filter.map f Filter.atTop = Filter.map (fun n => f (g n)) Filter.atTop) :
    True := by
  sorry

lemma Filter.atTop_coe_subtype_Icc {α}
    [Preorder α] [IsDirected α (· ≤ ·)]
    {a b : α} (h : a ≤ b) :
    Filter.map (Subtype.val : Set.Icc a b → α) Filter.atTop = Filter.atTop := by
  sorry

lemma Filter.atBot_coe_subtype_Icc {α}
    [Preorder α] [IsDirected α (· ≥ ·)]
    {a b : α} (h : b ≤ a) :
    Filter.map (Subtype.val : Set.Icc b a → α) Filter.atBot = Filter.atBot := by
  sorry

lemma Filter.tendsto_atTop_iff_seq_tendsto_nat {α}
    [Preorder α] [IsDirected α (· ≤ ·)]
    {f : α → ℕ} :
    Filter.Tendsto f Filter.atTop Filter.atTop ↔
      ∀ N, ∃ a, ∀ b ≥ a, N ≤ f b := by
  sorry

lemma Filter.tendsto_atBot_iff_seq_tendsto_nat {α}
    [Preorder α] [IsDirected α (· ≥ ·)]
    {f : α → ℕ} :
    Filter.Tendsto f Filter.atBot Filter.atBot ↔
      ∀ N, ∃ a, ∀ b ≤ a, f b ≤ N := by
  sorry

lemma Filter.atTop_le_atTop_iff {α}
    [Preorder α] [IsDirected α (· ≤ ·)]
    {f g : α → α} :
    Filter.map f Filter.atTop ≤ Filter.map g Filter.atTop ↔
      ∀ s ∈ Filter.atTop, g ⁻¹' s ∈ Filter.map f Filter.atTop := by
  sorry

lemma Filter.atBot_le_atBot_iff {α}
    [Preorder α] [IsDirected α (· ≥ ·)]
    {f g : α → α} :
    Filter.map f Filter.atBot ≤ Filter.map g Filter.atBot ↔
      ∀ s ∈ Filter.atBot, g ⁻¹' s ∈ Filter.map f Filter.atBot := by
  sorry

lemma Filter.tendsto_atTop_iff_eventually_ge {α β}
    [Preorder α] [IsDirected α (· ≤ ·)]
    [Preorder β] {f : α → β} {b : β} :
    Filter.Tendsto f Filter.atTop Filter.atTop ↔
      ∀ b₀, ∀ᶠ a in Filter.atTop, b₀ ≤ f a := by
  sorry

lemma Filter.tendsto_atBot_iff_eventually_le {α β}
    [Preorder α] [IsDirected α (· ≥ ·)]
    [Preorder β] {f : α → β} {b : β} :
    Filter.Tendsto f Filter.atBot Filter.atBot ↔
      ∀ b₀, ∀ᶠ a in Filter.atBot, f a ≤ b₀ := by
  sorry

lemma Filter.tendsto_atTop_mono_left {α β}
    [Preorder α] [IsDirected α (· ≤ ·)]
    {l₁ l₂ : Filter α} {f : α → β}
    (h : l₁ ≤ l₂) :
    Filter.Tendsto f l₂ Filter.atTop →
    Filter.Tendsto f l₁ Filter.atTop := by
  sorry

lemma Filter.tendsto_atBot_mono_left {α β}
    [Preorder α] [IsDirected α (· ≥ ·)]
    {l₁ l₂ : Filter α} {f : α → β}
    (h : l₁ ≤ l₂) :
    Filter.Tendsto f l₂ Filter.atBot →
    Filter.Tendsto f l₁ Filter.atBot := by
  sorry

lemma Filter.atTop_comp_mono_nat {f : ℕ → ℕ}
    (hf : Monotone f) :
    Filter.comap f Filter.atTop = Filter.atTop := by
  sorry

lemma Filter.atTop_comp_strictMono_nat {f : ℕ → ℕ}
    (hf : StrictMono f) :
    Filter.comap f Filter.atTop = Filter.atTop := by
  sorry

lemma Filter.tendsto_atTop_of_sandwich {α β}
    [Preorder α] [IsDirected α (· ≤ ·)]
    [Preorder β] [IsDirected β (· ≤ ·)]
    {f g h : α → β}
    (hg : Filter.Tendsto g Filter.atTop Filter.atTop)
    (hh : Filter.Tendsto h Filter.atTop Filter.atTop)
    (h_between : ∀ᶠ a in Filter.atTop, g a ≤ f a ∧ f a ≤ h a) :
    Filter.Tendsto f Filter.atTop Filter.atTop := by
  sorry

lemma Filter.tendsto_atBot_of_sandwich {α β}
    [Preorder α] [IsDirected α (· ≥ ·)]
    [Preorder β] [IsDirected β (· ≥ ·)]
    {f g h : α → β}
    (hg : Filter.Tendsto g Filter.atBot Filter.atBot)
    (hh : Filter.Tendsto h Filter.atBot Filter.atBot)
    (h_between : ∀ᶠ a in Filter.atBot, g a ≤ f a ∧ f a ≤ h a) :
    Filter.Tendsto f Filter.atBot Filter.atBot := by
  sorry

lemma Filter.tendsto_atTop_of_monotone_subseq_nat {α}
    [Preorder α] [IsDirected α (· ≤ ·)]
    {f : ℕ → α} {φ : ℕ → ℕ}
    (hφ : StrictMono φ)
    (hf : Filter.Tendsto (fun n => f (φ n)) Filter.atTop Filter.atTop) :
    Filter.Tendsto f Filter.atTop Filter.atTop := by
  sorry

lemma Filter.tendsto_atBot_of_monotone_subseq_nat {α}
    [Preorder α] [IsDirected α (· ≥ ·)]
    {f : ℕ → α} {φ : ℕ → ℕ}
    (hφ : StrictMono φ)
    (hf : Filter.Tendsto (fun n => f (φ n)) Filter.atTop Filter.atBot) :
    Filter.Tendsto f Filter.atTop Filter.atBot := by
  sorry

lemma Filter.eventually_atTop_iff_forall_finite {α}
    [Preorder α] [IsDirected α (· ≤ ·)]
    {p : α → Prop} :
    (∀ᶠ a in Filter.atTop, p a) ↔
      ∃ a₀, ∀ a ≥ a₀, p a := by
  sorry

lemma Filter.eventually_atBot_iff_forall_finite {α}
    [Preorder α] [IsDirected α (· ≥ ·)]
    {p : α → Prop} :
    (∀ᶠ a in Filter.atBot, p a) ↔
      ∃ a₀, ∀ a ≤ a₀, p a := by
  sorry

lemma Filter.frequently_atTop_iff_forall_ge {α}
    [Preorder α] [IsDirected α (· ≤ ·)]
    {p : α → Prop} :
    (∃ᶠ a in Filter.atTop, p a) ↔
      ∀ a₀, ∃ a ≥ a₀, p a := by
  sorry

lemma Filter.frequently_atBot_iff_forall_le {α}
    [Preorder α] [IsDirected α (· ≥ ·)]
    {p : α → Prop} :
    (∃ᶠ a in Filter.atBot, p a) ↔
      ∀ a₀, ∃ a ≤ a₀, p a := by
  sorry

lemma Filter.tendsto_atTop_iff_seq_tendsto_real {α}
    [Preorder α] [IsDirected α (· ≤ ·)]
    {f : α → ℝ} :
    Filter.Tendsto f Filter.atTop Filter.atTop ↔
      ∀ M : ℝ, ∃ a, ∀ b ≥ a, M ≤ f b := by
  sorry

lemma Filter.tendsto_atBot_iff_seq_tendsto_real {α}
    [Preorder α] [IsDirected α (· ≥ ·)]
    {f : α → ℝ} :
    Filter.Tendsto f Filter.atBot Filter.atBot ↔
      ∀ M : ℝ, ∃ a, ∀ b ≤ a, f b ≤ M := by
  sorry

lemma Filter.map_atTop_eq_iff {α β}
    [Preorder α] [IsDirected α (· ≤ ·)]
    [Preorder β] [IsDirected β (· ≤ ·)]
    {f : α → β} :
    Filter.map f Filter.atTop = Filter.atTop ↔
      Filter.Tendsto f Filter.atTop Filter.atTop := by
  sorry

lemma Filter.map_atBot_eq_iff {α β}
    [Preorder α] [IsDirected α (· ≥ ·)]
    [Preorder β] [IsDirected β (· ≥ ·)]
    {f : α → β} :
    Filter.map f Filter.atBot = Filter.atBot ↔
      Filter.Tendsto f Filter.atBot Filter.atBot := by
  sorry

lemma Filter.map_atTop_le_atTop_iff {α β}
    [Preorder α] [IsDirected α (· ≤ ·)]
    [Preorder β] [IsDirected β (· ≤ ·)]
    {f : α → β} :
    Filter.map f Filter.atTop ≤ Filter.atTop ↔
      ∀ b, ∀ᶠ a in Filter.atTop, b ≤ f a := by
  sorry

lemma Filter.map_atBot_le_atBot_iff {α β}
    [Preorder α] [IsDirected α (· ≥ ·)]
    [Preorder β] [IsDirected β (· ≥ ·)]
    {f : α → β} :
    Filter.map f Filter.atBot ≤ Filter.atBot ↔
      ∀ b, ∀ᶠ a in Filter.atBot, f a ≤ b := by
  sorry

lemma Filter.tendsto_atTop_of_eventually_ge {α β}
    [Preorder α] [IsDirected α (· ≤ ·)]
    [Preorder β] [IsDirected β (· ≤ ·)]
    {f : α → β}
    (h : ∀ b, ∀ᶠ a in Filter.atTop, b ≤ f a) :
    Filter.Tendsto f Filter.atTop Filter.atTop := by
  sorry

lemma Filter.tendsto_atBot_of_eventually_le {α β}
    [Preorder α] [IsDirected α (· ≥ ·)]
    [Preorder β] [IsDirected β (· ≥ ·)]
    {f : α → β}
    (h : ∀ b, ∀ᶠ a in Filter.atBot, f a ≤ b) :
    Filter.Tendsto f Filter.atBot Filter.atBot := by
  sorry

lemma Filter.atTop_mono_iff_nat {f : ℕ → ℕ} :
    Filter.comap f Filter.atTop = Filter.atTop ↔
      ∀ N, ∃ n ≥ N, N ≤ f n := by
  sorry

lemma Filter.atBot_mono_iff_nat {f : ℕ → ℕ} :
    Filter.comap f Filter.atBot = Filter.atBot ↔
      ∀ N, ∃ n ≤ N, f n ≤ N := by
  sorry

lemma Filter.atTop_eq_iInf_principal_nat :
    (Filter.atTop : Filter ℕ) = ⨅ N : ℕ, Filter.principal {n | N ≤ n} := by
  sorry

lemma Filter.atBot_eq_iInf_principal_int :
    (Filter.atBot : Filter ℤ) = ⨅ N : ℤ, Filter.principal {n | n ≤ N} := by
  sorry

lemma Filter.mem_atTop_sets_iff_nat {s : Set ℕ} :
    s ∈ (Filter.atTop : Filter ℕ) ↔ ∃ N, ∀ n ≥ N, n ∈ s := by
  sorry

lemma Filter.mem_atBot_sets_iff_int {s : Set ℤ} :
    s ∈ (Filter.atBot : Filter ℤ) ↔ ∃ N, ∀ n ≤ N, n ∈ s := by
  sorry

lemma Filter.atTop_le_of_subseq_nat {f : ℕ → ℕ}
    (hf : StrictMono f) :
    Filter.atTop ≤ Filter.comap f Filter.atTop := by
  sorry

lemma Filter.atBot_le_of_subseq_nat {f : ℕ → ℕ}
    (hf : StrictMono f) :
    Filter.atBot ≤ Filter.comap f Filter.atBot := by
  sorry

lemma Filter.eventually_atTop_of_subset {α}
    [Preorder α] [IsDirected α (· ≤ ·)]
    {s t : Set α}
    (hst : s ⊆ t)
    (hs : s ∈ (Filter.atTop : Filter α)) :
    t ∈ (Filter.atTop : Filter α) := by
  sorry

lemma Filter.eventually_atBot_of_subset {α}
    [Preorder α] [IsDirected α (· ≥ ·)]
    {s t : Set α}
    (hst : s ⊆ t)
    (hs : s ∈ (Filter.atBot : Filter α)) :
    t ∈ (Filter.atBot : Filter α) := by
  sorry

lemma Filter.eventually_atTop_comp {α β}
    [Preorder α] [IsDirected α (· ≤ ·)]
    {p : β → Prop} {f : α → β}
    (hp : ∀ᶠ b in Filter.map f Filter.atTop, p b) :
    ∀ᶠ a in Filter.atTop, p (f a) := by
  sorry

lemma Filter.eventually_atBot_comp {α β}
    [Preorder α] [IsDirected α (· ≥ ·)]
    {p : β → Prop} {f : α → β}
    (hp : ∀ᶠ b in Filter.map f Filter.atBot, p b) :
    ∀ᶠ a in Filter.atBot, p (f a) := by
  sorry

lemma Filter.tendsto_atTop_add_const_nat {f : ℕ → ℕ} {c : ℕ} {l : Filter ℕ} :
    Filter.Tendsto (fun n => f (n + c)) Filter.atTop l ↔
      Filter.Tendsto f Filter.atTop l := by
  sorry

lemma Filter.tendsto_atTop_sub_const_nat {f : ℕ → ℕ} {c : ℕ} {l : Filter ℕ} :
    Filter.Tendsto (fun n => f (n - c)) Filter.atTop l ↔
      Filter.Tendsto f Filter.atTop l := by
  sorry

lemma Filter.tendsto_comp_atTop_nat {α}
    {f : ℕ → ℕ} {g : ℕ → α} {l : Filter α}
    (hf : StrictMono f)
    (hg : Filter.Tendsto g Filter.atTop l) :
    Filter.Tendsto (fun n => g (f n)) Filter.atTop l := by
  sorry

lemma Filter.frequently_atTop_mono {α}
    [Preorder α] [IsDirected α (· ≤ ·)]
    {p q : α → Prop}
    (hpq : ∀ᶠ a in Filter.atTop, p a → q a)
    (hp : ∃ᶠ a in Filter.atTop, p a) :
    ∃ᶠ a in Filter.atTop, q a := by
  sorry

lemma Filter.frequently_atBot_mono {α}
    [Preorder α] [IsDirected α (· ≥ ·)]
    {p q : α → Prop}
    (hpq : ∀ᶠ a in Filter.atBot, p a → q a)
    (hp : ∃ᶠ a in Filter.atBot, p a) :
    ∃ᶠ a in Filter.atBot, q a := by
  sorry

lemma Filter.tendsto_atTop_max {α β}
    [Preorder α] [IsDirected α (· ≤ ·)]
    [LinearOrder β]
    {f g : α → β}
    (hf : Filter.Tendsto f Filter.atTop Filter.atTop)
    (hg : Filter.Tendsto g Filter.atTop Filter.atTop) :
    Filter.Tendsto (fun a => max (f a) (g a)) Filter.atTop Filter.atTop := by
  sorry

lemma Filter.tendsto_atBot_min {α β}
    [Preorder α] [IsDirected α (· ≥ ·)]
    [LinearOrder β]
    {f g : α → β}
    (hf : Filter.Tendsto f Filter.atBot Filter.atBot)
    (hg : Filter.Tendsto g Filter.atBot Filter.atBot) :
    Filter.Tendsto (fun a => min (f a) (g a)) Filter.atBot Filter.atBot := by
  sorry

lemma Filter.atTop_isBoundedUnder_lt_iff_nat {f : ℕ → ℕ} :
    (Filter.atTop.IsBoundedUnder (· < ·) f) ↔ ∃ M, ∀ n, f n < M := by
  sorry

lemma Filter.atBot_isBoundedUnder_gt_iff_int {f : ℤ → ℤ} :
    (Filter.atBot.IsBoundedUnder (· > ·) f) ↔ ∃ M, ∀ n, M > f n := by
  sorry

lemma Filter.tendsto_atTop_of_monotone_nat {f : ℕ → ℕ}
    (hf : Monotone f)
    (h_unbounded : ∀ M, ∃ n, M ≤ f n) :
    Filter.Tendsto f Filter.atTop Filter.atTop := by
  sorry

lemma Filter.tendsto_atBot_of_antitone_nat {f : ℕ → ℤ}
    (hf : Antitone f)
    (h_unbounded : ∀ M : ℤ, ∃ n, f n ≤ M) :
    Filter.Tendsto f Filter.atTop Filter.atBot := by
  sorry

lemma Filter.atTop_eq_comap_coe_Ici_nat (n : ℕ) :
    (Filter.atTop : Filter (Set.Ici n)) =
      Filter.comap (Subtype.val : Set.Ici n → ℕ) Filter.atTop := by
  sorry

lemma Filter.atTop_eq_comap_coe_Ioi_nat (n : ℕ) :
    (Filter.atTop : Filter (Set.Ioi n)) =
      Filter.comap (Subtype.val : Set.Ioi n → ℕ) Filter.atTop := by
  sorry

lemma Filter.atBot_eq_comap_coe_Iic_int (z : ℤ) :
    (Filter.atBot : Filter (Set.Iic z)) =
      Filter.comap (Subtype.val : Set.Iic z → ℤ) Filter.atBot := by
  sorry

lemma Filter.atBot_eq_comap_coe_Iio_int (z : ℤ) :
    (Filter.atBot : Filter (Set.Iio z)) =
      Filter.comap (Subtype.val : Set.Iio z → ℤ) Filter.atBot := by
  sorry

lemma Filter.tendsto_comp_val_Ioi_atTop' {α β}
    [Preorder α] [IsDirected α (· ≤ ·)] [NoMaxOrder α]
    {a : α} {f : Ioi a → β} {l : Filter β} :
    Filter.Tendsto f Filter.atTop l ↔
      Filter.Tendsto (fun x : α => f ⟨x, ?_⟩) Filter.atTop l := by
  sorry

lemma Filter.tendsto_comp_val_Iio_atBot' {α β}
    [Preorder α] [IsDirected α (· ≥ ·)] [NoMinOrder α]
    {a : α} {f : Iio a → β} {l : Filter β} :
    Filter.Tendsto f Filter.atBot l ↔
      Filter.Tendsto (fun x : α => f ⟨x, ?_⟩) Filter.atBot l := by
  sorry
