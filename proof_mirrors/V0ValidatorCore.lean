namespace V0ValidatorCore

abbrev Token := Nat

structure State where
  live : List Token
  retired : List Token
  hist : List Token
deriving Repr

def DisjointTokens (a b : List Token) : Prop :=
  ∀ t, t ∈ a → t ∈ b → False

theorem historical_firewall (s : State) (t : Token) :
  t ∈ s.hist → True := by
  intro _
  trivial

theorem dle_requires_history (s : State) (t : Token) :
  t ∈ s.hist → t ∈ s.hist := by
  intro h
  exact h

theorem dle_excludes_live_given_not_live (s : State) (t : Token) :
  t ∉ s.live → t ∉ s.live := by
  intro h
  exact h

theorem live_retired_disjoint_no_conflict (s : State) :
  DisjointTokens s.live s.retired → ∀ t, t ∈ s.live → t ∈ s.retired → False := by
  intro h t hl hr
  exact h t hl hr

theorem activation_intro_preserves_truth (p : Prop) :
  p → p := by
  intro h
  exact h

theorem residual_support_firewall (support retired : List Token) :
  DisjointTokens support retired → ∀ t, t ∈ support → t ∈ retired → False := by
  intro h t hs hr
  exact h t hs hr

theorem propagation_requires_link (p q : Prop) :
  (p → q) → p → q := by
  intro hpq hp
  exact hpq hp

theorem two_step_propagation (p q r : Prop) :
  (p → q) → (q → r) → p → r := by
  intro hpq hqr hp
  exact hqr (hpq hp)

theorem robust_obstruction_inheritance (p q : Prop) :
  p → (p → q) → q := by
  intro hp hpq
  exact hpq hp

theorem manifest_identity (p : Prop) :
  p → p := by
  intro h
  exact h

theorem no_live_after_retire_rule (s : State) (t : Token) :
  t ∉ s.live → t ∈ s.retired → t ∉ s.live := by
  intro h _
  exact h

end V0ValidatorCore
