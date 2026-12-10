import Mathlib.Combinatorics.SimpleGraph.LineGraph
import Mathlib.Combinatorics.SimpleGraph.Acyclic
import Mathlib.Data.Set.Card.Arithmetic

open scoped Sym2

/-- The edges of the root graph incident to a given vertex. -/
abbrev ZhengWuIncident {V : Type*} (F : SimpleGraph V) (v : V) :=
  {e : F.edgeSet // v ∈ e.val}

/-- One partition of the incident edges at each root vertex. -/
def ZhengWuEndpointPartition {V : Type*} (F : SimpleGraph V) :=
  (v : V) → Setoid (ZhengWuIncident F v)

/-- A partition block tagged by its root vertex. -/
abbrev ZhengWuEndpointPartition.Block {V : Type*} {F : SimpleGraph V}
    (P : ZhengWuEndpointPartition F) :=
  Σ v : V, Quotient (P v)

def ZhengWuEndpointPartition.blockOf {V : Type*} {F : SimpleGraph V}
    (P : ZhengWuEndpointPartition F) (v : V) (e : ZhengWuIncident F v) : P.Block :=
  ⟨v, Quotient.mk (P v) e⟩

def ZhengWuEndpointPartition.splitPair {V : Type*} {F : SimpleGraph V}
    (P : ZhengWuEndpointPartition F) (e : F.edgeSet) : Sym2 P.Block :=
  e.val.pmap (fun v hv => P.blockOf v ⟨e, hv⟩) (fun _ hv => hv)

/-- Join the two tagged blocks of each original edge. -/
def ZhengWuEndpointPartition.splitGraph {V : Type*} {F : SimpleGraph V}
    (P : ZhengWuEndpointPartition F) : SimpleGraph P.Block :=
  SimpleGraph.fromEdgeSet (Set.range P.splitPair)

/-- The odd spanning tree criterion for line graphs. -/
def wishpool_target_prop : Prop :=
  ∀ (V : Type) [Finite V] (F : SimpleGraph V),
    (∃ H : SimpleGraph F.edgeSet, H ≤ F.lineGraph ∧ H.IsTree ∧
      ∀ e, Odd (Nat.card (H.neighborSet e))) ↔
    (0 < Nat.card F.edgeSet ∧ Even (Nat.card F.edgeSet) ∧
      ∃ P : ZhengWuEndpointPartition F, P.splitGraph.IsTree ∧
        ∀ b : P.Block, 2 ≤ Nat.card (P.splitGraph.neighborSet b) →
          2 ≤ Nat.card {C : (P.splitGraph.induce {x | x ≠ b}).ConnectedComponent //
            Odd (Nat.card C.supp)})
