import Mathlib.Data.Fin.Basic

/-- A finite simple digraph can contain both arcs between two distinct vertices. -/
structure LeiLiuMagnantShiOrdinaryRainbow.Digraph (n : ℕ) where
  arc : Fin n → Fin n → Prop
  loopless : ∀ v, ¬ arc v v

abbrev LeiLiuMagnantShiOrdinaryRainbow.Digraph.Arc {n : ℕ} (D : Digraph n) :=
  {uv : Fin n × Fin n // D.arc uv.1 uv.2}

/-- A directed path visits distinct vertices in the order given by its arcs. -/
structure LeiLiuMagnantShiOrdinaryRainbow.Path {n : ℕ}
    (D : Digraph n) (u v : Fin n) (length : ℕ) where
  vertex : Fin (length + 1) → Fin n
  start : vertex 0 = u
  finish : vertex (Fin.last length) = v
  distinct : Function.Injective vertex
  step : ∀ i : Fin length, D.arc (vertex i.castSucc) (vertex i.succ)

/-- The colour of the arc at each step of the path. -/
def LeiLiuMagnantShiOrdinaryRainbow.Path.arcColours {n length colours : ℕ}
    {D : Digraph n} {u v : Fin n} (p : Path D u v length)
    (colour : D.Arc → Fin colours) : Fin length → Fin colours :=
  fun i => colour ⟨(p.vertex i.castSucc, p.vertex i.succ), p.step i⟩

/-- The colours at positions 1 through length minus 1. -/
def LeiLiuMagnantShiOrdinaryRainbow.Path.internalColours {n length colours : ℕ}
    {D : Digraph n} {u v : Fin n} (p : Path D u v length)
    (colour : Fin n → Fin colours) : Fin (length - 1) → Fin colours :=
  fun i => colour (p.vertex ⟨i.val + 1, by omega⟩)

def LeiLiuMagnantShiOrdinaryRainbow.Digraph.hasRainbowArcColouring {n : ℕ}
    (D : Digraph n) (colours : ℕ) : Prop :=
  ∃ colour : D.Arc → Fin colours,
    ∀ u v : Fin n, ∃ (length : ℕ) (p : Path D u v length),
      Function.Injective (p.arcColours colour)

def LeiLiuMagnantShiOrdinaryRainbow.Digraph.hasRainbowVertexColouring {n : ℕ}
    (D : Digraph n) (colours : ℕ) : Prop :=
  ∃ colour : Fin n → Fin colours,
    ∀ u v : Fin n, ∃ (length : ℕ) (p : Path D u v length),
      Function.Injective (p.internalColours colour)

def LeiLiuMagnantShiOrdinaryRainbow.Digraph.hasTotalRainbowColouring {n : ℕ}
    (D : Digraph n) (colours : ℕ) : Prop :=
  ∃ (arcColour : D.Arc → Fin colours) (vertexColour : Fin n → Fin colours),
    ∀ u v : Fin n, ∃ (length : ℕ) (p : Path D u v length),
      Function.Injective (Sum.elim (p.arcColours arcColour) (p.internalColours vertexColour))

/-- Problem 10, first question, arXiv:1701.04283v2, printed page 11. -/
def wishpool_target_prop : Prop :=
  ∃ bound : ℕ, 0 < bound ∧ ∀ cutoff : ℕ,
    ∃ (n : ℕ) (D : LeiLiuMagnantShiOrdinaryRainbow.Digraph n),
      0 < n ∧ D.hasRainbowArcColouring bound ∧ D.hasRainbowVertexColouring bound ∧
        ¬ D.hasTotalRainbowColouring cutoff
