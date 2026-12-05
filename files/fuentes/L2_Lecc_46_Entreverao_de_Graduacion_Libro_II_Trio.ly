\version "2.24.4"
#(set-global-staff-size 15.4)

\paper {
  paper-width = 175\mm
  left-margin = 0\mm
  right-margin = 8\mm
  indent = 12\mm
  short-indent = 5\mm
  tagline = ##f
}

bandolaTuning = \stringTuning <a, d a e'>

\score {
  <<
    \new StaffGroup \with {
      instrumentName = \markup { \bold \normalsize "46" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 96
        \key d \major
        \time 3/4
        \mark \markup { \box \bold \small "I. Pasaje" } d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D (Pos. V-VII)" } <d' b'>4_\markup { \tiny \italic \bold "P+a↑" }\glissando <e' cis''>4_\markup { \tiny \italic \bold "P+a↑" } | <d g d' b'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "G/D (CV)" } \tuplet 3/2 { a'16-1\downbow(^\markup { \tiny \bold "Mord." } b'16-3 a'16)-1 } g'8^\markup { \tiny \bold "-2" }\upbow fis'4-1\downbow | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } \tuplet 3/2 { cis'8-3\downbow b8-1\upbow a8\downbow } e'4_\markup { \italic \bold "a↑" } | d'4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <d fis d' a'>4\downbow^\markup { \tiny \bold "0°/90°" } <d fis d' a'>4\downbow-.->^\markup { \tiny \bold "ch" } | \break \mark \markup { \box \bold \small "II. Corrío" } b,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bm (CII)" } fis'8-1_\markup { \italic \bold "a↑" } fis8-3\downbow^\markup { \tiny \italic "ap." } a'8-4_\markup { \italic \bold "c↑" } b'4-4\downbow-> | e4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em" } a'8-3\downbow(^\markup { \tiny \bold "P.O." } g'8)-1 d'4-3\downbow | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } a8-3\downbow^\markup { \circle \tiny \bold "3" } a8_\markup { \italic \bold "m↑" } cis'8-1\downbow e'8_\markup { \italic \bold "a↑" } a'8-3_\markup { \italic \bold "c↑" } | d'4-4\downbow^\markup { \sans \bold \small "D → D7" } d4\downbow fis4-3\downbow | \break \key d \minor \mark \markup { \box \bold \small "III. Pajarillo" } d8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Gm (CV Jalao)" } bes'8-2_\markup { \italic \bold "c↑" } g8-1\downbow^\markup { \tiny \italic "ap." } bes'8-2_\markup { \italic \bold "c↑" } bes8-4\downbow^\markup { \tiny \italic "ap." } bes'8-2_\markup { \italic \bold "c↑" } | d8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm (CV→X)" } a'8-1_\markup { \italic \bold "c↑" } a8-3\downbow^\markup { \tiny \italic "ap." } c''8-4_\markup { \italic \bold "c↑" } d''4-4\downbow-> | <c e c' e'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "C → Bb" } d'8-4\downbow <bes, d bes f'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | a,8\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "A7" } e'8_\markup { \italic \bold "a↑" } cis8-4\downbow_\markup { \tiny \italic "P.M." } e'8_\markup { \italic \bold "a↑" } e8-2\downbow_\markup { \tiny \italic "P.M." } cis'8-4_\markup { \italic \bold "m↑" } | \break \key d \major \mark \markup { \box \bold \small "IV. Coda" } d8-1\downbow^\markup { \sans \bold \small "G (Sweep)" } g8-1\downbow d'8-1\downbow b'8-3\upbow cis''4-4\downbow-> | fis8-1\downbow^\markup { \sans \bold \small "D/F#" } d'8-2_\markup { \italic \bold "m↑" } a'8-2_\markup { \italic \bold "a↑" } d''4.-4\downbow-> | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7 (Repique)" } cis'16-3\downbow cis'16-3\upbow cis'8-3\downbow a'4-4\downbow | <d fis d' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "D" } <a'\harmonic>4-3^\markup { \tiny \italic \bold "Arm. VII" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>4 <d'\2 b'\1>4\glissando <e'\2 cis''\1>4 | <d\4 g\3 d'\2 b'\1>4 \tuplet 3/2 { <a'\1>16( <b'\1>16 <a'\1>16) } <g'\1>8 <fis'\1>4 | <a,\4>4 \tuplet 3/2 { <cis'\2>8 <b\2>8 <a\2>8 } <e'\1>4 | <d'\2>4 <d\4 fis\3 d'\2 a'\1>4 <d\4 fis\3 d'\2 a'\1>4 | <b,\4>8 <fis'\1>8 <fis\3>8 <a'\1>8 <b'\1>4 | <e\3>4 <a'\1>8( <g'\1>8) <d'\2>4 | <a,\4>8 <a\3>8 <a\2>8 <cis'\2>8 <e'\1>8 <a'\1>8 | <d'\2>4 <d\3>4 <fis\3>4 | <d\4>8 <bes'\1>8 <g\3>8 <bes'\1>8 <bes\3>8 <bes'\1>8 | <d\4>8 <a'\1>8 <a\3>8 <c''\1>8 <d''\1>4 | <c\4 e\3 c'\2 e'\1>4 <d'\2>8 <bes,\4 d\3 bes\2 f'\1>4. | <a,\4>8 <e'\1>8 <cis\4>8 <e'\1>8 <e\3>8 <cis'\2>8 | <d\4>8 <g\3>8 <d'\2>8 <b'\1>8 <cis''\1>4 | <fis\3>8 <d'\2>8 <a'\1>8 <d''\1>4. | <a,\4>4 <cis'\2>16 <cis'\2>16 <cis'\2>8 <a'\1>4 | <d\4 fis\3 d'\2 a'\1>2 <a\harmonic\3>4 | \bar "|."
      }
    >>
    \new StaffGroup << 
      \new Staff \with {
        instrumentName = \markup { \small "Cuatro" }
        shortInstrumentName = \markup { \tiny "Ctro." }
        midiInstrument = "acoustic guitar (nylon)"
        fontSize = #-2.5
        \override StaffSymbol.staff-space = #(magstep -2.5)
      } {
        \clef "treble"
        \key d \major
        \time 3/4
        <a d' fis' a'>4\downbow <a d' fis' a'>8\upbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow | <b d' g' b'>4\downbow <b d' g' b'>8\upbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow | <a cis' e' g'>4\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow | <a d' fis' a'>8\downbow <a d' fis' a'>8\upbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } | <b d' fis' b'>8\downbow <b d' fis' b'>8\upbow <b d' fis' b'>8-.->^\markup { \tiny \bold "ch" } <b d' fis' b'>8\upbow <b d' fis' b'>8\downbow <b d' fis' b'>8-.->^\markup { \tiny \bold "ch" } | <b e' g' b'>8\downbow <b e' g' b'>8\upbow <b e' g' b'>8-.->^\markup { \tiny \bold "ch" } <b e' g' b'>8\upbow <b e' g' b'>8\downbow <b e' g' b'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' g'>8\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | <a c' d' fis'>8\downbow <a c' d' fis'>8\upbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } <a c' d' fis'>8\upbow <a c' d' fis'>8\downbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } | \key d \minor  <bes d' g'>8\downbow <bes d' g'>8\upbow <bes d' g'>8-.->^\markup { \tiny \bold "ch" } <bes d' g'>8\upbow <bes d' g'>8\downbow <bes d' g'>8-.->^\markup { \tiny \bold "ch" } | <a d' f' a'>8\downbow <a d' f' a'>8\upbow <a d' f' a'>8-.->^\markup { \tiny \bold "ch" } <a d' f' a'>8\upbow <a d' f' a'>8\downbow <a d' f' a'>8-.->^\markup { \tiny \bold "ch" } | <bes d' f' bes'>8\downbow <bes d' f' bes'>8\upbow <bes d' f' bes'>8-.->^\markup { \tiny \bold "ch" } <bes d' f' bes'>8\upbow <bes d' f' bes'>8\downbow <bes d' f' bes'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' g'>8\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | \key d \major  <b d' g' b'>8\downbow <b d' g' b'>8\upbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } | <a d' fis' a'>8\downbow <a d' fis' a'>8\upbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' g'>8\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | <a d' fis' a'>2.\downbow |
        \bar "|."
      }
      \new Staff \with {
        instrumentName = \markup { \small "Bajo" }
        shortInstrumentName = \markup { \tiny "Bajo" }
        midiInstrument = "acoustic bass"
        fontSize = #-2.5
        \override StaffSymbol.staff-space = #(magstep -2.5)
      } {
        \clef "bass"
        \key d \major
        \time 3/4
        r4 a,4 d,4-> | r4 d,4 g,4-> | r4 e,4 a,,4-> | r4 a,4 d,4-> | r4 fis,4 b,4-> | r4 b,4 e,4-> | r4 e,4 a,,4-> | r4 d,4 fis,4-> | \key d \minor  r4 d,4 g,4-> | r4 a,4 d,4-> | r4 c,4 bes,,4-> | r4 e,4 a,,4-> | \key d \major  r4 d,4 g,4-> | r4 fis,4 d,4-> | r4 a,,4 cis,4-> | d,2.-> |
        \bar "|."
      } >>
  >>
  \layout {
    \context {
      \Voice
      \override TupletBracket.direction = #DOWN
    }
    \context {
      \TabStaff
      \revert TimeSignature.stencil
    }
    \context {
      \TabVoice
      \override TextScript.stencil = #ly:text-interface::print
      \override TextScript.direction = #UP
      \override TextScript.staff-padding = #0.9
    }
  }
}
