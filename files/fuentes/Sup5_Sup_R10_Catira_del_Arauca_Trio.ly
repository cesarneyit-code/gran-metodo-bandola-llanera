\version "2.24.4"
#(set-global-staff-size 15.0)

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
      instrumentName = \markup { \bold \normalsize "R.10" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 82
        \key e \minor
        \time 6/8
        \mark \markup { \box \bold \small "I. Llamado Felino" } b,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em" } b'4-4_\markup { \italic \bold "c↑>" } b'8-4\downbow g'8-1\upbow e'8\downbow | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Am" } c'8-2_\markup { \italic \bold "m↑" } a'8-4_\markup { \italic \bold "c↑>" } c''8-4\downbow-> a'8-1\upbow e'8\downbow | b,8-2\downbow^\markup { \sans \bold \small "B7" } dis8-1_\markup { \italic \bold "m↑" } fis'8-3_\markup { \italic \bold "a↑!" } b'8-4\downbow-> a'8-2\upbow fis'8-1\downbow | cis'8-3\downbow^\markup { \sans \bold \small "B7 → Em" } b8-1\upbow e'8\downbow e4.-1\downbow^\markup { \tiny \italic "ap." } | \break \mark \markup { \box \bold \small "II. Campanellas" } e'8-1\downbow^\markup { \circle \tiny \bold "2" }^\markup { \sans \bold \small "Em" } e'8_\markup { \italic \bold "c↑" } fis'8-3\downbow^\markup { \circle \tiny \bold "2" } e'8_\markup { \italic \bold "c↑" } g'8-4\downbow^\markup { \circle \tiny \bold "2" } e'8_\markup { \italic \bold "c↑" } | a'8-4\downbow^\markup { \circle \tiny \bold "2" }^\markup { \sans \bold \small "Am" } e'8_\markup { \italic \bold "c↑" } g'8-2\downbow^\markup { \circle \tiny \bold "2" } e'8_\markup { \italic \bold "c↑" } c''4-1_\markup { \italic \bold "c↑>" } | b'8-3\downbow^\markup { \sans \bold \small "B7" } a'8-1\upbow g'8^\markup { \tiny \bold "-2" }\downbow fis'8-1\upbow cis'8-3\downbow fis'8-1\upbow-> | e'8\downbow->^\markup { \sans \bold \small "Em" } b8-1\upbow e8-1\downbow^\markup { \tiny \italic "ap." } <e''\harmonic>4.^\markup { \tiny \italic \bold "Arm. XII" } | \break \mark \markup { \box \bold \small "III. Salida a Sol" } d8\downbow^\markup { \sans \bold \small "D7 → G" } c'8-2_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "c↑>" } <b, d a g'>4._\markup { \tiny \italic \bold "P-m-a-c [T]" } | <c e c' g'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "C → B7" } <b, dis b fis'>4._\markup { \tiny \italic \bold "P-m-a-c [T]" } | b,8-1\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "Em (P.M.)" } e8-1\upbow g'8-2_\markup { \italic \bold "a↑!" } b,8-1\downbow_\markup { \tiny \italic "P.M." } e8-1\upbow b'8-4_\markup { \italic \bold "a↑!" } | a,8\downbow^\markup { \sans \bold \small "Am → B7" } e8-1\upbow c'8-2\downbow b,8-2\downbow dis8-1_\markup { \italic \bold "m↑" } fis'8-3_\markup { \italic \bold "c↑>" } | \break \mark \markup { \box \bold \small "IV. Hemiola y Corte" } <d' b'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "Em → Am (3/4)" } <e' c''>4_\markup { \tiny \italic \bold "P+a↑" } <c' a'>4_\markup { \tiny \italic \bold "P+a↑" } | b'16-4\downbow(^\markup { \tiny \bold "P.O." }^\markup { \sans \bold \small "B7 (6/8)" } a'16)-2 g'16-2\upbow(^\markup { \tiny \bold "P.O." } fis'16)-1 cis'8-3\downbow b,4.-1\downbow^\markup { \tiny \italic "ap." } | e8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em → Am → B7" } e'8_\markup { \italic \bold "c↑" } a,8\downbow^\markup { \tiny \italic "ap." } a'8-4_\markup { \italic \bold "c↑>" } b,8-2\downbow^\markup { \tiny \italic "ap." } fis'8-3_\markup { \italic \bold "c↑>" } | e'8\downbow->^\markup { \sans \bold \small "Em (Corte)" } b8-1\upbow e8-1\downbow <b, e a e'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <b,\4>8 <b'\1>4 <b'\1>8 <g'\1>8 <e'\1>8 | <a,\4>8 <c'\2>8 <a'\1>8 <c''\1>8 <a'\1>8 <e'\1>8 | <b,\4>8 <dis\3>8 <fis'\1>8 <b'\1>8 <a'\1>8 <fis'\1>8 | <cis'\2>8 <b\2>8 <e'\1>8 <e\3>4. | <e'\2>8 <e'\1>8 <fis'\2>8 <e'\1>8 <g'\2>8 <e'\1>8 | <a'\2>8 <e'\1>8 <g'\2>8 <e'\1>8 <c''\1>4 | <b'\1>8 <a'\1>8 <g'\1>8 <fis'\1>8 <cis'\2>8 <fis'\1>8 | <e'\1>8 <b\2>8 <e\3>8 <e''\harmonic\1>4. | <d\3>8 <c'\2>8 <fis'\1>8 <b,\4 d\3 a\2 g'\1>4. | <c\4 e\3 c'\2 g'\1>4. <b,\4 dis\3 b\2 fis'\1>4. | <b,\4>8 <e\3>8 <g'\1>8 <b,\4>8 <e\3>8 <b'\1>8 | <a,\4>8 <e\3>8 <c'\2>8 <b,\4>8 <dis\3>8 <fis'\1>8 | <d'\2 b'\1>4 <e'\2 c''\1>4 <c'\2 a'\1>4 | <b'\1>16( <a'\1>16) <g'\1>16( <fis'\1>16) <cis'\2>8 <b,\4>4. | <e\3>8 <e'\1>8 <a,\4>8 <a'\1>8 <b,\4>8 <fis'\1>8 | <e'\1>8 <b\2>8 <e\3>8 <b,\4 e\3 a\2 e'\1>4. | \bar "|."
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
        \key e \minor
        \time 6/8
        <b e' g' b'>8-.->^\markup { \tiny \bold "ch" } <b e' g' b'>8\upbow <b e' g' b'>8\downbow <b e' g' b'>8-.->^\markup { \tiny \bold "ch" } <b e' g' b'>8\upbow <b e' g' b'>8\downbow | <a c' e' a'>8-.->^\markup { \tiny \bold "ch" } <a c' e' a'>8\upbow <a c' e' a'>8\downbow <a c' e' a'>8-.->^\markup { \tiny \bold "ch" } <a c' e' a'>8\upbow <a c' e' a'>8\downbow | <a b dis' fis'>8-.->^\markup { \tiny \bold "ch" } <a b dis' fis'>8\upbow <a b dis' fis'>8\downbow <a b dis' fis'>8-.->^\markup { \tiny \bold "ch" } <a b dis' fis'>8\upbow <a b dis' fis'>8\downbow | <a b dis' fis'>8-.->^\markup { \tiny \bold "ch" } <a b dis' fis'>8\upbow <a b dis' fis'>8\downbow <b e' g' b'>8-.->^\markup { \tiny \bold "ch" } <b e' g' b'>8\upbow <b e' g' b'>8\downbow | <b e' g' b'>8-.->^\markup { \tiny \bold "ch" } <b e' g' b'>8\upbow <b e' g' b'>8\downbow <b e' g' b'>8-.->^\markup { \tiny \bold "ch" } <b e' g' b'>8\upbow <b e' g' b'>8\downbow | <a c' e' a'>8-.->^\markup { \tiny \bold "ch" } <a c' e' a'>8\upbow <a c' e' a'>8\downbow <a c' e' a'>8-.->^\markup { \tiny \bold "ch" } <a c' e' a'>8\upbow <a c' e' a'>8\downbow | <a b dis' fis'>8-.->^\markup { \tiny \bold "ch" } <a b dis' fis'>8\upbow <a b dis' fis'>8\downbow <a b dis' fis'>8-.->^\markup { \tiny \bold "ch" } <a b dis' fis'>8\upbow <a b dis' fis'>8\downbow | <b e' g' b'>8-.->^\markup { \tiny \bold "ch" } <b e' g' b'>8\upbow <b e' g' b'>8\downbow <b e' g' b'>8-.->^\markup { \tiny \bold "ch" } <b e' g' b'>8\upbow <b e' g' b'>8\downbow | <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } <a c' d' fis'>8\upbow <a c' d' fis'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow | <c' e' g' c''>8-.->^\markup { \tiny \bold "ch" } <c' e' g' c''>8\upbow <c' e' g' c''>8\downbow <a b dis' fis'>8-.->^\markup { \tiny \bold "ch" } <a b dis' fis'>8\upbow <a b dis' fis'>8\downbow | <b e' g' b'>8-.->^\markup { \tiny \bold "ch" } <b e' g' b'>8\upbow <b e' g' b'>8\downbow <b e' g' b'>8-.->^\markup { \tiny \bold "ch" } <b e' g' b'>8\upbow <b e' g' b'>8\downbow | <a c' e' a'>8-.->^\markup { \tiny \bold "ch" } <a c' e' a'>8\upbow <a c' e' a'>8\downbow <a b dis' fis'>8-.->^\markup { \tiny \bold "ch" } <a b dis' fis'>8\upbow <a b dis' fis'>8\downbow | <b e' g' b'>8-.->^\markup { \tiny \bold "ch" } <b e' g' b'>8\upbow <b e' g' b'>8\downbow <a c' e' a'>8-.->^\markup { \tiny \bold "ch" } <a c' e' a'>8\upbow <a c' e' a'>8\downbow | <a b dis' fis'>8-.->^\markup { \tiny \bold "ch" } <a b dis' fis'>8\upbow <a b dis' fis'>8\downbow <a b dis' fis'>8-.->^\markup { \tiny \bold "ch" } <a b dis' fis'>8\upbow <a b dis' fis'>8\downbow | <a c' e' a'>8-.->^\markup { \tiny \bold "ch" } <a c' e' a'>8\upbow <a c' e' a'>8\downbow <a b dis' fis'>8-.->^\markup { \tiny \bold "ch" } <a b dis' fis'>8\upbow <a b dis' fis'>8\downbow | <b e' g' b'>2.\downbow |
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
        \key e \minor
        \time 6/8
        e,2-> b,4-> | a,,2-> e,4-> | b,2-> fis,4-> | b,2-> e,4-> | e,2-> g,4-> | a,,2-> e,4-> | b,2-> dis,4-> | e,2-> b,4-> | d,2-> g,4-> | c,2-> b,4-> | e,2-> g,4-> | a,,2-> b,4-> | e,2-> a,,4-> | b,2-> dis,4-> | a,,2-> b,4-> | e,2.-> |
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
