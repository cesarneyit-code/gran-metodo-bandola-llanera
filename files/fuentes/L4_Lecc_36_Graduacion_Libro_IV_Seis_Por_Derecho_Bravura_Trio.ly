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
      instrumentName = \markup { \bold \normalsize "36" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 80
        \key d \major
        \time 6/8
        \mark \markup { \box \bold \small "I. Llamado en Pos. X" } d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } d''4-4_\markup { \italic \bold "c↑>" } d''8-4\downbow cis''8-3\upbow d''8-4\downbow-> | e''8-4\downbow->^\markup { \sans \bold \small "G" } d''8-2\upbow b'8^\markup { \tiny \bold "-1" }\downbow^\markup { \tiny \bold "DSX↘" } g'8-4\upbow e'8-1\downbow d'8^\markup { \tiny \bold "-1" }\upbow | cis'8^\markup { \tiny \bold "-1" }\downbow^\markup { \sans \bold \small "A7" } e'8-4\upbow^\markup { \tiny \bold "USX↗" } a'8-1\downbow cis''8-4\upbow b'8-2\downbow a'8-1\upbow | g'8-2\downbow^\markup { \sans \bold \small "A7 → D" } fis'8-1\upbow e'8\downbow d'4.-4\downbow^\markup { \tiny \italic "ap." } | \break \mark \markup { \box \bold \small "II. Sweep y Escuadras" } d8-2\downbow^\markup { \tiny \italic "press" }^\markup { \sans \bold \small "D" } fis8-1\downbow d'8-3_\markup { \italic \bold "a↑" } a'8-3_\markup { \italic \bold "c↑>" } cis''8-4_\markup { \italic \bold "c↑>" } a'8-1_\markup { \italic \bold "a↑" } | d8-1\downbow^\markup { \tiny \italic "press" }^\markup { \sans \bold \small "G" } g8-1\downbow d'8-1_\markup { \italic \bold "a↑" } b'8-3_\markup { \italic \bold "c↑>" } d''8-4_\markup { \italic \bold "c↑>" } b'8-2_\markup { \italic \bold "a↑" } | a,8\downbow^\markup { \sans \bold \small "A7 (Crosspicking)" } e8-1\downbow cis'8-3\upbow e8-1\downbow a'8-4\upbow cis'8-3\downbow | g'8-2\downbow^\markup { \sans \bold \small "A7 → D" } e'8\upbow cis'8-3\downbow <d a fis'>4._\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \break \mark \markup { \box \bold \small "III. Bordoneo y P.M." } d8\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "D" } d8-4\upbow a'8-4_\markup { \italic \bold "c↑>" } fis8-3\downbow_\markup { \tiny \italic "P.M." } d8\upbow a'8-4_\markup { \italic \bold "c↑>" } | g8-4\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "G" } e8-1\upbow b'8-4_\markup { \italic \bold "c↑>" } g8-3\downbow_\markup { \tiny \italic "P.M." } d8\upbow g'8-1_\markup { \italic \bold "a↑>" } | a,8\downbow^\markup { \sans \bold \small "A7 (Bordoneo Bravo)" } b,8-1\upbow cis8-3\downbow d8\upbow e8-1\downbow g8-4\upbow | cis'8-3\downbow^\markup { \sans \bold \small "A7 → D" } b8-1\upbow a8\downbow d4.\downbow^\markup { \tiny \italic "ap." } | \break \mark \markup { \box \bold \small "IV. Escobillao y Corte" } <d' b'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "D (Hemiola 3/4)" } <e' cis''>4_\markup { \tiny \italic \bold "P+a↑" } <fis' d''>4_\markup { \tiny \italic \bold "P+a↑" } | <g' d''>8\downbow^\markup { \sans \bold \small "G" } <g' d''>8\upbow <g' d''>8\downbow-> e''8-4\downbow-> d''8-2\upbow b'8^\markup { \tiny \bold "-1" }\downbow | cis''8-4\downbow^\markup { \sans \bold \small "A7" } b'8-2\upbow a'8-1\downbow g'8^\markup { \tiny \bold "-1" }\upbow fis'8^\markup { \tiny \bold "-1" }\downbow e'8\upbow | d''8-4\downbow->^\markup { \sans \bold \small "D (Corte Recio)" } fis'8-3\upbow a8-1\downbow <a fis' d''>4._\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\3>8 <d''\1>4 <d''\1>8 <cis''\1>8 <d''\1>8 | <e''\1>8 <d''\1>8 <b'\1>8 <g'\2>8 <e'\2>8 <d'\2>8 | <cis'\2>8 <e'\2>8 <a'\1>8 <cis''\1>8 <b'\1>8 <a'\1>8 | <g'\1>8 <fis'\1>8 <e'\1>8 <d'\2>4. | <d\4>8 <fis\3>8 <d'\2>8 <a'\1>8 <cis''\1>8 <a'\1>8 | <d\4>8 <g\3>8 <d'\2>8 <b'\1>8 <d''\1>8 <b'\1>8 | <a,\4>8 <e\3>8 <cis'\2>8 <e\3>8 <a'\1>8 <cis'\2>8 | <g'\1>8 <e'\1>8 <cis'\2>8 <d\3 a\2 fis'\1>4. | <d\3>8 <d\4>8 <a'\1>8 <fis\3>8 <d\3>8 <a'\1>8 | <g\3>8 <e\3>8 <b'\1>8 <g\3>8 <d\3>8 <g'\1>8 | <a,\4>8 <b,\4>8 <cis\4>8 <d\3>8 <e\3>8 <g\3>8 | <cis'\2>8 <b\2>8 <a\2>8 <d\3>4. | <d'\2 b'\1>4 <e'\2 cis''\1>4 <fis'\2 d''\1>4 | <g'\2 d''\1>8 <g'\2 d''\1>8 <g'\2 d''\1>8 <e''\1>8 <d''\1>8 <b'\1>8 | <cis''\1>8 <b'\1>8 <a'\1>8 <g'\1>8 <fis'\1>8 <e'\1>8 | <d''\1>8 <fis'\2>8 <a\3>8 <a\3 fis'\2 d''\1>4. | \bar "|."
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
        <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow | <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow | <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow | <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow | <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow | <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow | <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow | <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow | <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow | <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow | <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow | <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow | <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow | <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow | <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow | <a d' fis' a'>2.\downbow |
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
        d,2-> a,4-> | g,2-> d,4-> | a,,2-> e,4-> | a,,2-> d,4-> | d,2-> fis,4-> | g,2-> b,4-> | a,,2-> cis,4-> | e,2-> d,4-> | d,2-> a,4-> | g,2-> d,4-> | a,,2-> e,4-> | a,,2-> d,4-> | d,2-> fis,4-> | g,2-> b,4-> | a,,2-> e,4-> | d,2.-> |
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
