/-
Sapphic stanza meter, as a decidable check on syllable quantities.

A line is a list of quantities. A slot is long, short, or anceps. Anceps
accepts either quantity. `scans` checks one line against one pattern.
`scansStanza` checks three Sapphic hendecasyllables followed by an adonean.

The hendecasyllable is — ⏑ — × — ⏑ ⏑ — ⏑ — ×.
The adonean is — ⏑ ⏑ — ×.
Both patterns already end in anceps. That last anceps is brevis in longo:
the final syllable of a line may be short and still match.

Synapheia. A stricter description (West) treats the third hendecasyllable and
the adonean as one period, so the end of line 3 is not a place for brevis in
longo, and consonants at the start of the adonean can close the last syllable
of line 3. This checker does not model that. Every line, including line 3,
is scanned on its own, and its last slot is anceps. Hiatus between line 3 and
the adonean is not rejected. For fragment 1, stanza 1, the choice is idle:
line 3 ends in a short open syllable (να) and the adonean begins with a single
consonant, so the syllable is short either way, and anceps accepts it.
-/

namespace Sappho

inductive Quantity where
  | long
  | short
  deriving DecidableEq, Repr

inductive Slot where
  | long
  | short
  | anceps
  deriving DecidableEq, Repr

/-- `anceps` accepts either quantity. A long slot accepts only a long syllable. -/
def Slot.accepts (s : Slot) (q : Quantity) : Bool :=
  match s, q with
  | .long, .long => true
  | .short, .short => true
  | .anceps, _ => true
  | .long, .short => false
  | .short, .long => false

/-- — ⏑ — × — ⏑ ⏑ — ⏑ — ×. Eleven slots. The last is anceps (brevis in longo). -/
def sapphicHendecasyllable : List Slot :=
  [ .long, .short, .long, .anceps, .long
  , .short, .short, .long, .short, .long, .anceps ]

/-- — ⏑ ⏑ — ×. Five slots. The last is anceps (brevis in longo). -/
def adonean : List Slot :=
  [ .long, .short, .short, .long, .anceps ]

/-- Decidable scan of one line against a slot pattern.
The line must have the same number of syllables as the pattern, and each
quantity must fit its slot. -/
def scans (pattern : List Slot) (qs : List Quantity) : Bool :=
  decide (pattern.length = qs.length) &&
    (pattern.zip qs).all fun pq => pq.1.accepts pq.2

/-- Decidable scan of a stanza: three hendecasyllables, then one adonean. -/
def scansStanza (a b c d : List Quantity) : Bool :=
  scans sapphicHendecasyllable a &&
    scans sapphicHendecasyllable b &&
    scans sapphicHendecasyllable c &&
    scans adonean d

theorem scans_same_length {pattern : List Slot} {qs : List Quantity}
    (h : scans pattern qs = true) : pattern.length = qs.length := by
  unfold scans at h
  cases hlen : decide (pattern.length = qs.length) with
  | false =>
      rw [hlen] at h
      cases h
  | true =>
      exact of_decide_eq_true hlen

/-- A line that scans as a Sapphic hendecasyllable has 11 syllables.
A line that scans as an adonean has 5. -/
theorem scans_line_has_eleven_or_five (qs : List Quantity) :
    (scans sapphicHendecasyllable qs = true → qs.length = 11) ∧
    (scans adonean qs = true → qs.length = 5) := by
  refine ⟨?_, ?_⟩
  · intro h
    calc
      qs.length = sapphicHendecasyllable.length := (scans_same_length h).symm
      _ = 11 := rfl
  · intro h
    calc
      qs.length = adonean.length := (scans_same_length h).symm
      _ = 5 := rfl

/-- Both checks are computable: each returns `true` or `false` on every input.
Equality of that `Bool` with `true` is therefore decidable. -/
theorem scans_is_decidable (pattern : List Slot) (qs : List Quantity)
    (a b c d : List Quantity) :
    (scans pattern qs = true ∨ scans pattern qs = false) ∧
    (scansStanza a b c d = true ∨ scansStanza a b c d = false) := by
  refine ⟨?_, ?_⟩
  · cases scans pattern qs with
    | true => exact Or.inl rfl
    | false => exact Or.inr rfl
  · cases scansStanza a b c d with
    | true => exact Or.inl rfl
    | false => exact Or.inr rfl

/-- The pattern, not the data, makes the last slot of each line anceps. -/
theorem final_slot_is_anceps :
    sapphicHendecasyllable.getLast? = some Slot.anceps ∧
    adonean.getLast? = some Slot.anceps := by
  decide

/-- One line of a text, kept beside the quantities a human assigned to it. -/
structure Line where
  syllables : List (String × Quantity)
  deriving DecidableEq, Repr

def Line.syllableText (l : Line) : List String :=
  l.syllables.map (·.1)

def Line.quantities (l : Line) : List Quantity :=
  l.syllables.map (·.2)

/-- Three hendecasyllables and an adonean, as syllable strings plus quantities. -/
structure Stanza where
  line1 : Line
  line2 : Line
  line3 : Line
  line4 : Line
  deriving DecidableEq, Repr

def Stanza.syllableText (s : Stanza) : List (List String) :=
  [s.line1.syllableText, s.line2.syllableText, s.line3.syllableText, s.line4.syllableText]

def Stanza.quantityText (s : Stanza) : List (List Quantity) :=
  [s.line1.quantities, s.line2.quantities, s.line3.quantities, s.line4.quantities]

def Stanza.scans (s : Stanza) : Bool :=
  scansStanza s.line1.quantities s.line2.quantities s.line3.quantities s.line4.quantities

end Sappho
