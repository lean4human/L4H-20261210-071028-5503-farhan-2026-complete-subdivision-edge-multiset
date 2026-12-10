import Mathlib

/-- One midpoint for each unordered pair of distinct original vertices. -/
abbrev FarhanSubdivisionMidpoint (n : ℕ) := {e : Sym2 (Fin n) // ¬ e.IsDiag}

/-- The original vertices and all midpoints together form the full vertex type. -/
abbrev FarhanSubdivisionVertex (n : ℕ) := Fin n ⊕ FarhanSubdivisionMidpoint n

/-- Each midpoint is joined to its two original vertices. -/
def farhanSubdivisionGraph (n : ℕ) : SimpleGraph (FarhanSubdivisionVertex n) where
  Adj x y := match x, y with
    | .inl u, .inr e => u ∈ e.val
    | .inr e, .inl u => u ∈ e.val
    | _, _ => False
  symm.symm x y := by cases x <;> cases y <;> simp
  loopless.irrefl x := by cases x <;> simp

/-- Every landmark set gives the same distance multiset to two distinct graph edges. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ), 3 ≤ n → ∀ S : Set (FarhanSubdivisionVertex n),
    ∃ a b c d : FarhanSubdivisionVertex n,
      (farhanSubdivisionGraph n).Adj a b ∧
        (farhanSubdivisionGraph n).Adj c d ∧
        s(a,b) ≠ s(c,d) ∧
        S.toFinite.toFinset.val.map
          (fun z => min ((farhanSubdivisionGraph n).dist z a) ((farhanSubdivisionGraph n).dist z b)) =
        S.toFinite.toFinset.val.map
          (fun z => min ((farhanSubdivisionGraph n).dist z c) ((farhanSubdivisionGraph n).dist z d))
