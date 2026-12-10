import Mathlib

open Finset

abbrev TorusColumnCell (n k : ℕ) := ZMod n × ZMod k

def torusColumnInitial (n k : ℕ) (q : TorusColumnCell n k) : ℤ := if q = 0 then 0 else 4

def torusColumnNeighbours {n k : ℕ} (p : TorusColumnCell n k) : List (TorusColumnCell n k) :=
  [(p.1 + 1, p.2), (p.1 - 1, p.2), (p.1, p.2 + 1), (p.1, p.2 - 1)]

def torusColumnTopple {n k : ℕ} (c : TorusColumnCell n k → ℤ) (p : TorusColumnCell n k) (q : TorusColumnCell n k) : ℤ :=
  c q - (if q = p then 4 else 0) +
    (if q = 0 then 0 else ((torusColumnNeighbours p).count q : ℤ))

def torusColumnRun {n k : ℕ} (L : List (TorusColumnCell n k)) : TorusColumnCell n k → ℤ := L.foldl torusColumnTopple (torusColumnInitial n k)

def torusColumnLegal {n k : ℕ} (L : List (TorusColumnCell n k)) : Prop :=
  ∀ (i : ℕ) (h : i < L.length), 4 ≤ torusColumnRun (L.take i) (L.get ⟨i, h⟩)

def torusColumnStable {n k : ℕ} (c : TorusColumnCell n k → ℤ) : Prop := ∀ q, c q < 4

def torusColumnA023855 (m : ℕ) : ℕ := ∑ j ∈ Finset.Icc 1 ((m + 1) / 2), j * (m + 1 - j)

def wishpool_target_prop : Prop := ∀ n : ℕ, 2 ≤ n →
  (∃ L : List (TorusColumnCell n 1), torusColumnLegal L ∧ torusColumnStable (torusColumnRun L)) ∧
    ∀ L : List (TorusColumnCell n 1), torusColumnLegal L → torusColumnStable (torusColumnRun L) → L.length = torusColumnA023855 (n - 1)
