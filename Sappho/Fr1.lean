import Sappho.Meter

/-
Hand-entered quantities for Sappho fragment 1, stanza 1 (poem lines 1–4).
The Greek is `texts/fr_1.txt` (Dickinson College Commentaries, CC BY-SA).

These quantities are data. Lean checks that they match the pattern. It does
not check that the quantities were read off the Greek correctly.

Prosody used for the reading:
* η, ω, and diphthongs are long. ε and ο are short.
* A short vowel before two or more consonants is long by position.
* Inside the line, one consonant between vowels opens the next syllable,
  including across a word boundary. An apostrophe is elision: that vowel
  is gone.
* In Aeolic, a mute followed by a liquid makes position (Lobel: syllables
  before mute + liquid scan long). ζ, ξ, ψ count as two consonants; μν and
  τν close the syllable as well.
* The last slot of each line is anceps, so a short final syllable still
  matches. See the synapheia note in `Sappho.Meter`.

Syllable strings are the pronounced syllables after elision. A consonant that
closes a syllable, or that opens the next one across a word, is written on
that syllable so the quantity can be checked against the spelling
(λόθ, τἈφ, νἀ, ος, δάμ).

Two seats are flagged below. Everything else is the ordinary rule just stated.
-/

namespace Sappho

/- Line 1. ποικιλόθρον’ ἀθανάτ’ Ἀφρόδιτα
   ποι κι λόθ ρο | νἀ θα νά | τἈφ ρό δι τα -/
def fr1Line1 : Line where
  syllables := [
    ("ποι", .long),
    -- ποι: diphthong οι, long.
    ("κι", .short),
    -- κι: short ι of ποικίλος, one consonant λ before the next vowel, open.
    ("λόθ", .long),
    -- λόθ: short ο, closed by θ. θρ is mute + liquid and is split, so the
    -- syllable is long by position.
    ("ρο", .short),
    -- ρο: short ο. The ν of θρον’ opens ἀ- of the next word, so this syllable
    -- is open. The slot is anceps; the syllable itself is short.
    ("νἀ", .long),
    -- FLAG. νἀ: onset ν from θρον’, then privative ἀ- of ἀθανάτ’.
    -- That alpha is naturally short, as in ordinary ἀθάνατος. It is scanned
    -- long here by metrical lengthening, the usual account of this word in
    -- the fifth seat (a naturally short privative before three shorts).
    -- The quantity entered is the long scansion of the verse, not a claim
    -- that the vowel is long in the lexicon.
    ("θα", .short),
    -- θα: short α of θάνατος, open before ν.
    ("νά", .short),
    -- νά: short α. The τ of ἀθανάτ’ opens the next syllable, so νά is open.
    ("τἈφ", .long),
    -- τἈφ: short initial Ἀ of Ἀφρόδιτα (short in hexameter too), closed by φ.
    -- φρ is mute + liquid and is split, so the syllable is long by position.
    ("ρό", .short),
    -- ρό: short ο, open before δ.
    ("δι", .long),
    -- δι: long ι. Ἀφροδίτη has ῑ (LSJ).
    ("τα", .short),
    -- τα: Lesbian vocative -ᾰ, short. The slot is anceps (brevis in longo).
  ]

/- Line 2. παῖ Δίος δολόπλοκε, λίσσομαί σε
   παῖ Δί ος | δο λόπ λο κε | λίσ σο μαί σε -/
def fr1Line2 : Line where
  syllables := [
    ("παῖ", .long),
    -- παῖ: diphthong αι, long.
    ("Δί", .short),
    -- Δί: short ι, open before ο. The printed acute Δίος (not Δῖος) agrees.
    ("ος", .long),
    -- ος: short ο, closed by σδ at the junction with δολόπλοκε, long by position.
    ("δο", .short),
    -- δο: short ο, open before λ.
    ("λόπ", .long),
    -- λόπ: short ο, closed by π. πλ is mute + liquid and is split.
    ("λο", .short),
    -- λο: short ο, open before κ.
    ("κε", .short),
    -- κε: short ε, open before λ of λίσσομαι.
    ("λίσ", .long),
    -- λίσ: short ι, closed by σσ, long by position.
    ("σο", .short),
    -- σο: short ο, open before μ.
    ("μαί", .long),
    -- μαί: diphthong αι before σε, long. No correption.
    ("σε", .short),
    -- σε: short ε. The slot is anceps (brevis in longo).
  ]

/- Line 3. μή μ’ ἄσαισι μηδ’ ὀνίαισι δάμνα
   μή μἄ σαι σι | μη δὀ νί αι σι | δάμ να
   Elision: μ’ is με, μηδ’ is μηδέ. Those vowels are not syllables. -/
def fr1Line3 : Line where
  syllables := [
    ("μή", .long),
    -- μή: η, long.
    ("μἄ", .short),
    -- μἄ: μ from elided με, then short α of ἄσαισι, open before σ.
    ("σαι", .long),
    -- σαι: diphthong αι before σ, long.
    ("σι", .short),
    -- σι: short ι of the dative ending -σι, open before μ. Anceps slot, short syllable.
    ("μη", .long),
    -- μη: η of μηδ’, long. δ opens the next syllable.
    ("δὀ", .short),
    -- δὀ: short ο of ὀνίαισι, open before ν.
    ("νί", .short),
    -- FLAG. νί: the ι of ὀνία (Aeolic for ἀνία).
    -- LSJ: Homer and Sophocles use ῑ; other poets make the iota long or short
    -- as the verse requires. Seats 6 and 7 of the hendecasyllable are both
    -- short, so only a short syllable fits here. Encoded short. The lexical
    -- length is not fixed.
    ("αι", .long),
    -- αι: diphthong αι before σ, long. Not correpted.
    ("σι", .short),
    -- σι: short ι of -σι, open before δ.
    ("δάμ", .long),
    -- δάμ: short α of δάμνα, closed by μν, long by position.
    ("να", .short),
    -- να: short α. The slot is anceps.
    -- The next line starts with a single consonant (πότνια), so even under
    -- synapheia this syllable stays short. See `Sappho.Meter`.
  ]

/- Line 4, the adonean. πότνια, θῦμον
   πότ νι α θῦ μον -/
def fr1Line4 : Line where
  syllables := [
    ("πότ", .long),
    -- πότ: short ο, closed by τν, long by position. πότνια is three syllables.
    ("νι", .short),
    -- νι: short ι of πότνια, open before the following α.
    ("α", .short),
    -- α: short α of πότνια, open before θ.
    ("θῦ", .long),
    -- θῦ: long υ. The circumflex marks it long.
    ("μον", .short),
    -- μον: short ο. A single final ν does not make position.
    -- The slot is anceps (brevis in longo) at stanza end.
  ]

def fr1Stanza1 : Stanza where
  line1 := fr1Line1
  line2 := fr1Line2
  line3 := fr1Line3
  line4 := fr1Line4

/-
Constructed example, not Sappho.

Each line swaps in other Greek words of the same shape as the corresponding
line of fragment 1, stanza 1. The quantity list is therefore the same list.
Nothing here is offered as a restoration or as a poem of Sappho.

  Line 1, — ⏑ — ⏑ | — ⏑ ⏑ | — ⏑ — ⏑
    ἀργυρόθρον’ for ποικιλόθρον’
    ἄμβροτα for ἀθανάτ’ (the long here is by position before μβ)
    Κύπρι παῖδα for Ἀφρόδιτα
  Line 2, — | ⏑ — | ⏑ — ⏑ ⏑ | — ⏑ — | ⏑
    Ζεῦ φίλος πολύτροπε πείθομαί με for παῖ Δίος δολόπλοκε, λίσσομαί σε
  Line 3, eleven syllables, longs by nature only
    γῆ καλὴ τε πᾶσα τε δῆτα παῖς τε
  Line 4, — ⏑ ⏑ | — ⏑
    δώματα φῶς τε for πότνια, θῦμον
-/
def constructedLine1 : Line where
  syllables := [
    ("ἀρ", .long),
    -- ἀρ: short α, closed by ργ, long by position.
    ("γυ", .short),
    -- γυ: short υ, open before ρ.
    ("ρόθ", .long),
    -- ρόθ: short ο, closed by θ before ρ (mute + liquid split).
    ("ρο", .short),
    -- ρο: short ο. Final ε of -θρονε is elided before ἄμβροτα, and the
    -- single ν opens that vowel, so ρο stays short.
    ("νἄμ", .long),
    -- νἄμ: short α of ἄμβροτα, closed by μβ (three consonants μβρ follow
    -- before the next vowel), long by position.
    ("βρο", .short),
    -- βρο: short ο, open before the single τ.
    ("τα", .short),
    -- τα: short α, open before the single κ of Κύπρι.
    ("Κύπ", .long),
    -- Κύπ: short υ, closed by πρ (mute + liquid split), long by position.
    ("ρι", .short),
    -- ρι: short ι, open before π.
    ("παῖ", .long),
    -- παῖ: diphthong αι, long.
    ("δα", .short),
    -- δα: short α. Anceps slot, short syllable.
  ]

def constructedLine2 : Line where
  syllables := [
    ("Ζεῦ", .long),
    -- Ζεῦ: diphthong ευ, long.
    ("φί", .short),
    -- φί: short ι of φίλος, open before λ.
    ("λος", .long),
    -- λος: short ο, closed by σπ at the junction with πολύτροπε.
    ("πο", .short),
    -- πο: short ο, open before λ.
    ("λύτ", .long),
    -- λύτ: short υ of πολύ, closed by τρ (mute + liquid split).
    ("ρο", .short),
    -- ρο: short ο, open before π.
    ("πε", .short),
    -- πε: short ε, open before π of πείθομαι.
    ("πεί", .long),
    -- πεί: diphthong ει, long.
    ("θο", .short),
    -- θο: short ο, open before μ.
    ("μαί", .long),
    -- μαί: diphthong αι, long. Accent on the ultima before enclitic με.
    ("με", .short),
    -- με: short ε. Anceps slot, short syllable.
  ]

def constructedLine3 : Line where
  syllables := [
    ("γῆ", .long),
    -- γῆ: η, long.
    ("κα", .short),
    -- κα: short α, open before the single λ.
    ("λὴ", .long),
    -- λὴ: η of καλή, long.
    ("τε", .short),
    -- τε: short ε, open before π.
    ("πᾶ", .long),
    -- πᾶ: long α of πᾶσα.
    ("σα", .short),
    -- σα: short α, open before τ.
    ("τε", .short),
    -- τε: short ε, open before δ.
    ("δῆ", .long),
    -- δῆ: η of δῆτα, long.
    ("τα", .short),
    -- τα: short α, open before π.
    ("παῖς", .long),
    -- παῖς: diphthong αι, long.
    ("τε", .short),
    -- τε: short ε. Anceps slot, short syllable.
  ]

def constructedLine4 : Line where
  syllables := [
    ("δῶ", .long),
    -- δῶ: ω, long.
    ("μα", .short),
    -- μα: short α, open before τ.
    ("τα", .short),
    -- τα: short α, open before φ.
    ("φῶς", .long),
    -- φῶς: ω, long.
    ("τε", .short),
    -- τε: short ε. Anceps slot, short syllable.
  ]

def constructedVariant : Stanza where
  line1 := constructedLine1
  line2 := constructedLine2
  line3 := constructedLine3
  line4 := constructedLine4

/-- The encoded quantities of fragment 1, stanza 1, match a Sapphic stanza. -/
theorem fr1_stanza1_scans : fr1Stanza1.scans = true := by
  decide

/--
A passing scan cannot certify authorship.

`fr1Stanza1` is the hand-encoding of fragment 1, stanza 1.
`constructedVariant` is a different list of syllable strings, marked above as
a constructed example and not Sappho, with the same quantity sequence.
Both scan. `scans` only sees quantities, so a successful check does not say
who wrote the line.
-/
theorem passing_scan_does_not_certify_authorship :
    fr1Stanza1.syllableText ≠ constructedVariant.syllableText ∧
    fr1Stanza1.quantityText = constructedVariant.quantityText ∧
    fr1Stanza1.scans = true ∧
    constructedVariant.scans = true := by
  decide

end Sappho
