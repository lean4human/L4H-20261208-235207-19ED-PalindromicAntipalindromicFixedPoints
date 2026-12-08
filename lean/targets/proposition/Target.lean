import Mathlib.Computability.Partrec

/-- The images of 0 and 1 determine a morphism of the binary free monoid. -/
abbrev PalAntipal.Morphism := List Bool × List Bool

def PalAntipal.apply (φ : PalAntipal.Morphism) (w : List Bool) : List Bool :=
  w.flatMap fun b => if b then φ.2 else φ.1

/-- The contiguous factor of length `n` starting at position `i`. -/
def PalAntipal.factor (u : Nat → Bool) (i n : Nat) : List Bool :=
  List.ofFn fun j : Fin n => u (i + j.val)

/-- The infinite concatenation of the letter images exists and equals `u`. -/
def PalAntipal.IsFixedPoint (φ : PalAntipal.Morphism) (u : Nat → Bool) : Prop :=
  ∀ n : Nat, ∃ k : Nat,
    n ≤ (PalAntipal.apply φ (PalAntipal.factor u 0 k)).length ∧
      (PalAntipal.apply φ (PalAntipal.factor u 0 k)).take n =
        PalAntipal.factor u 0 n

def PalAntipal.IsFactor (w : List Bool) (u : Nat → Bool) : Prop :=
  ∃ i : Nat, PalAntipal.factor u i w.length = w

/-- Both kinds of factor have unbounded length in one fixed point. -/
def PalAntipal.HasFixedPoint (φ : PalAntipal.Morphism) : Prop :=
  ∃ u : Nat → Bool,
    PalAntipal.IsFixedPoint φ u ∧
      (∀ n : Nat, ∃ w : List Bool,
        n ≤ w.length ∧ PalAntipal.IsFactor w u ∧ w = w.reverse) ∧
      (∀ n : Nat, ∃ w : List Bool,
        n ≤ w.length ∧ PalAntipal.IsFactor w u ∧ w = w.reverse.map Bool.not)

/-- A computable criterion on the two finite letter images. -/
def wishpool_target_prop : Prop :=
  ∃ classify : PalAntipal.Morphism → Bool,
    Computable classify ∧
      ∀ φ : PalAntipal.Morphism, classify φ = true ↔ PalAntipal.HasFixedPoint φ
