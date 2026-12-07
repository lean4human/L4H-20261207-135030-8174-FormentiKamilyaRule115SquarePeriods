import Mathlib

/-!
The local map and least-period predicate follow Formenti and Kamilya,
"The Curious Case of Reversible Elementary Second Order Cellular Automaton 115",
§§2–3. Definitions adapted from trureturing (Apache-2.0), revision
636132c3fea5c6148a16256b744192a16a0143cc.
-/

def Rule115Square.Config := (ℤ → Bool) × (ℤ → Bool)

def Rule115Square.step (s : Rule115Square.Config) : Rule115Square.Config :=
  (s.2, fun i =>
    Bool.xor (s.1 i) (!(s.2 i) || (s.2 (i - 1) && !(s.2 (i + 1)))))

def Rule115Square.RealizesLeastPeriod (p : ℕ) : Prop :=
  0 < p ∧ ∃ s : Rule115Square.Config, Set.Finite {i : ℤ | s.1 i = true ∨ s.2 i = true} ∧
    Rule115Square.step^[p] s = s ∧ ∀ q : ℕ, 0 < q → q < p → Rule115Square.step^[q] s ≠ s

def wishpool_target_prop : Prop :=
  ∀ p : ℕ, Rule115Square.RealizesLeastPeriod p → Rule115Square.RealizesLeastPeriod (p ^ 2)
