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
      instrumentName = \markup { \bold \normalsize "R.8" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 80
        \key d \major
        \time 6/8
        \mark \markup { \box \bold \small "I. Tema Chipoliao" } d8\downbow^\markup { \sans \bold \small "D (6/8)" } a8_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "c↑>" } fis8-3\downbow a8_\markup { \italic \bold "m↑" } a'8-4_\markup { \italic \bold "c↑>" } | <d' b'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "G → A7 (3/4 Hemiola)" } <cis' a'>4_\markup { \tiny \italic \bold "P+a↑" } <b g'>4_\markup { \tiny \italic \bold "P+a↑" } | d8\downbow^\markup { \sans \bold \small "D (6/8)" } d'8-4_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "a↑" } a'8-4\downbow-> g'8-2\upbow fis'8-1\downbow | <cis' a'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "A7 → D (3/4)" } <cis' e'>4_\markup { \tiny \italic \bold "P+a↑" } <d' fis'>4_\markup { \tiny \italic \bold "P+a↑" } | \break \mark \markup { \box \bold \small "II. Escuadras V-X" } fis8-2\downbow^\markup { \tiny \italic "press" }^\markup { \sans \bold \small "D7 (6/8)" } c'8-1\downbow a'8-3_\markup { \italic \bold "c↑>" } c''8-4\downbow-> a'8-1\upbow e'8-3\downbow^\markup { \tiny \italic "ap." } | <d' b'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "G (3/4)" } <e' cis''>4_\markup { \tiny \italic \bold "P+a↑" } <g' d''>4_\markup { \tiny \italic \bold "P+a↑" } | b,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "E7 → A7 (6/8)" } gis'8-3_\markup { \italic \bold "a↑!" } b8-1_\markup { \italic \bold "m↑" } a,8\downbow^\markup { \tiny \italic "ap." } a'8-4_\markup { \italic \bold "a↑!" } cis'8-3_\markup { \italic \bold "m↑" } | d'8-4\downbow^\markup { \sans \bold \small "D" } d8\downbow <fis d' fis'>8\upbow-.->^\markup { \tiny \bold "ch" } <d fis d' a'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \break \mark \markup { \box \bold \small "III. Bordoneo" } d8\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "D" } d8-4\upbow a'8-4_\markup { \italic \bold "c↑>" } fis8-3\downbow_\markup { \tiny \italic "P.M." } d8\upbow a'8-4_\markup { \italic \bold "c↑>" } | g8-4\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "G" } e8-1\upbow b'8-4_\markup { \italic \bold "c↑>" } <d' b'>4._\markup { \tiny \italic \bold "P+a↑" } | a,8\downbow^\markup { \sans \bold \small "A7" } b,8-1\upbow cis8-3\downbow d8\upbow e8-1\downbow g8-4\upbow | cis'8-3\downbow^\markup { \sans \bold \small "D" } d'4-4\downbow^\markup { \tiny \italic "ap." } d4.\downbow^\markup { \tiny \italic "ap." } | \break \mark \markup { \box \bold \small "IV. Clímax y Corte" } <fis' d''>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "D → G (3/4)" } <g' d''>4_\markup { \tiny \italic \bold "P+a↑" } <d' b'>4_\markup { \tiny \italic \bold "P+a↑" } | cis''8-4\downbow->^\markup { \sans \bold \small "A7 (6/8)" } b'8-2\upbow a'8-1\downbow g'8^\markup { \tiny \bold "-1" }\upbow fis'8-1\downbow e'8\upbow | <d' fis'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "D → G → A7 (3/4)" } <e' g'>4_\markup { \tiny \italic \bold "P+a↑" } <cis' e'>4_\markup { \tiny \italic \bold "P+a↑" } | d'8-4\downbow^\markup { \sans \bold \small "D (Corte)" } d4\downbow <d fis d' a'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\3>8 <a\2>8 <fis'\1>8 <fis\3>8 <a\2>8 <a'\1>8 | <d'\2 b'\1>4 <cis'\2 a'\1>4 <b\2 g'\1>4 | <d\3>8 <d'\2>8 <fis'\1>8 <a'\1>8 <g'\1>8 <fis'\1>8 | <cis'\2 a'\1>4 <cis'\2 e'\1>4 <d'\2 fis'\1>4 | <fis\3>8 <c'\2>8 <a'\1>8 <c''\1>8 <a'\1>8 <e'\2>8 | <d'\2 b'\1>4 <e'\2 cis''\1>4 <g'\2 d''\1>4 | <b,\4>8 <gis'\1>8 <b\2>8 <a,\4>8 <a'\1>8 <cis'\2>8 | <d'\2>8 <d\3>8 <fis\3 d'\2 fis'\1>8 <d\4 fis\3 d'\2 a'\1>4. | <d\3>8 <d\4>8 <a'\1>8 <fis\3>8 <d\3>8 <a'\1>8 | <g\3>8 <e\3>8 <b'\1>8 <d'\2 b'\1>4. | <a,\4>8 <b,\4>8 <cis\4>8 <d\3>8 <e\3>8 <g\3>8 | <cis'\2>8 <d'\2>4 <d\3>4. | <fis'\2 d''\1>4 <g'\2 d''\1>4 <d'\2 b'\1>4 | <cis''\1>8 <b'\1>8 <a'\1>8 <g'\1>8 <fis'\1>8 <e'\1>8 | <d'\2 fis'\1>4 <e'\2 g'\1>4 <cis'\2 e'\1>4 | <d'\2>8 <d\3>4 <d\4 fis\3 d'\2 a'\1>4. | \bar "|."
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
        \time 6/8
        <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow | <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow | <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow | <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow | <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } <a c' d' fis'>8\upbow <a c' d' fis'>8\downbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } <a c' d' fis'>8\upbow <a c' d' fis'>8\downbow | <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow | <b d' e' gis'>8-.->^\markup { \tiny \bold "ch" } <b d' e' gis'>8\upbow <b d' e' gis'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow | <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow | <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow | <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow | <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow | <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow | <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow | <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow | <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow | <a d' fis' a'>2.\downbow |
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
        \time 6/8
        d,2-> a,4-> | g,2-> a,,4-> | d,2-> a,4-> | a,,2-> d,4-> | d,2-> fis,4-> | g,2-> b,4-> | e,2-> a,,4-> | d,2-> a,4-> | d,2-> fis,4-> | g,2-> d,4-> | a,,2-> e,4-> | d,2-> a,4-> | d,2-> g,4-> | a,,2-> e,4-> | g,2-> a,,4-> | d,2.-> |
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
