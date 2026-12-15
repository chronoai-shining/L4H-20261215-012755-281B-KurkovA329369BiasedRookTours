import Mathlib

/-- The source count on permutations of width + 1 positions, with the recorded zero term.
For positive n, n < 2 ^ width ensures that width binary digits suffice. -/
noncomputable def kurkovA329369Rook_sequenceCount (n width : ℕ) : ℕ :=
  if n = 0 then 1
  else
    Nat.card { p : Equiv.Perm (Fin (width + 1)) //
      ∀ i : Fin width, i.castSucc < p i.castSucc ↔
        Nat.testBit n (width - 1 - i.val) = true }

/-- The cell indices increase from left to right, starting with the most significant bit. -/
def kurkovA329369Rook_blackCell (n : ℕ) (i : Fin (Nat.log2 (2 * n) + 1)) : Bool :=
  Nat.testBit (2 * n) (Nat.log2 (2 * n) - i.val)

/-- Valid visiting orders of the board for a positive index n. -/
noncomputable def kurkovA329369Rook_tourCount (n : ℕ) (_positive : 0 < n) : ℕ :=
  let last := Nat.log2 (2 * n)
  Nat.card { tour : Equiv.Perm (Fin (last + 1)) //
    kurkovA329369Rook_blackCell n (tour (Fin.last last)) = false ∧
      ∀ i : Fin last,
        if kurkovA329369Rook_blackCell n (tour i.castSucc) then
          tour i.castSucc < tour i.succ
        else
          tour i.succ < tour i.castSucc }

/-- Mikhail Kurkov, OEIS A329369, COMMENTS Conjecture 1, 18 May 2021. -/
def wishpool_target_prop : Prop :=
  ∀ (n width : ℕ) (positive : 0 < n), n < 2 ^ width →
    kurkovA329369Rook_sequenceCount n width = kurkovA329369Rook_tourCount n positive
