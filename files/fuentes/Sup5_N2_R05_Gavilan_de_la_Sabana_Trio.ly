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
      instrumentName = \markup { \bold \normalsize "R.5" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 64
        \key g \major
        \time 6/8
        \mark \markup { \box \bold \small "Llamado" } <d' b'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "G" } <d' b'>8_\markup { \tiny \italic \bold "P+a↑" } <c' a'>4_\markup { \tiny \italic \bold "P+a↑" } <b g'>8_\markup { \tiny \italic \bold "P+a↑" } | g8-4\downbow->^\markup { \sans \bold \small "G" } a8\upbow g'8-2\downbow b'4.-4\downbow-> | <d' c''>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "C" } <c' a'>8_\markup { \tiny \italic \bold "P+a↑" } g'8-1\downbow e'8\upbow c'8-2\downbow | d8\downbow->^\markup { \sans \bold \small "D7" } fis8-3\upbow a8\downbow c'4.-2\downbow^\markup { \tiny \italic "ap." } | \break g8-1\downbow->^\markup { \sans \bold \small "G (Pos. V)" } d'8-1\upbow b'8-3\downbow d''8-4\downbow-> b'8-1\upbow g'8-4\downbow | c8-1\downbow^\markup { \sans \bold \small "C (Pos. III)" } d'8-3\downbow g'8-1\upbow a'8-3\downbow-> g'8-1\upbow c'8-1\downbow | a'8-4\downbow->^\markup { \sans \bold \small "D7" } g'8-2\upbow fis'8-1\downbow c'8-2\upbow a8\downbow fis8-3\upbow | g4.-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G" } <d g d' b'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \break \mark \markup { \box \bold \small "Jalao" } g8-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G" } g'8-2_\markup { \italic \bold "c↑" } fis8-3\downbow^\markup { \tiny \italic "ap." } g'8-2_\markup { \italic \bold "c↑" } e8-1\downbow^\markup { \tiny \italic "ap." } g'8-2_\markup { \italic \bold "c↑" } | g8-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G7 (I7 → IV)" } f'8-1_\markup { \italic \bold "a↑" } f8-2\downbow^\markup { \tiny \italic "ap." } f'8-1_\markup { \italic \bold "a↑" } d8\downbow^\markup { \tiny \italic "ap." } f'8-1_\markup { \italic \bold "a↑" } | c8-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "C" } e'8_\markup { \italic \bold "c↑" } e8-1\downbow^\markup { \tiny \italic "ap." } e'8_\markup { \italic \bold "c↑" } c'8-3\downbow e'8_\markup { \italic \bold "c↑" } | d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D7" } fis'8-1_\markup { \italic \bold "a↑" } fis8-3\downbow^\markup { \tiny \italic "ap." } fis'8-1_\markup { \italic \bold "a↑" } a,8\downbow^\markup { \tiny \italic "ap." } c'8-2_\markup { \italic \bold "m↑" } | \break \mark \markup { \box \bold \small "Coda" } e8-1\downbow^\markup { \sans \bold \small "Em → C" } a8_\markup { \italic \bold "m↑" } g'8-2_\markup { \italic \bold "a↑" } c8-2\downbow^\markup { \tiny \italic "ap." } c'8-3_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "a↑" } | d8\downbow^\markup { \sans \bold \small "D7 (Roll)" } a8_\markup { \italic \bold "m↑" } c'8-2_\markup { \italic \bold "a↑" } fis'8-1_\markup { \italic \bold "c↑" } c'8-2_\markup { \italic \bold "a↑" } a8_\markup { \italic \bold "m↑" } | g8-4\downbow->^\markup { \sans \bold \small "G → D7" } a8\upbow g'8-2\downbow fis'8-1\upbow c'8-2\downbow fis8-3\upbow | g8-1\downbow^\markup { \sans \bold \small "G" } d'8-1_\markup { \italic \bold "m↑" } b'8-3_\markup { \italic \bold "a↑" } <d g d' b'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d'\2 b'\1>4 <d'\2 b'\1>8 <c'\2 a'\1>4 <b\2 g'\1>8 | <g\3>8 <a\2>8 <g'\1>8 <b'\1>4. | <d'\2 c''\1>4 <c'\2 a'\1>8 <g'\1>8 <e'\1>8 <c'\2>8 | <d\3>8 <fis\3>8 <a\2>8 <c'\2>4. | <g\3>8 <d'\2>8 <b'\1>8 <d''\1>8 <b'\1>8 <g'\2>8 | <c\4>8 <d'\2>8 <g'\1>8 <a'\1>8 <g'\1>8 <c'\2>8 | <a'\1>8 <g'\1>8 <fis'\1>8 <c'\2>8 <a\2>8 <fis\3>8 | <g\3>4. <d\4 g\3 d'\2 b'\1>4. | <g\3>8 <g'\1>8 <fis\3>8 <g'\1>8 <e\3>8 <g'\1>8 | <g\3>8 <f'\1>8 <f\3>8 <f'\1>8 <d\3>8 <f'\1>8 | <c\4>8 <e'\1>8 <e\3>8 <e'\1>8 <c'\2>8 <e'\1>8 | <d\3>8 <fis'\1>8 <fis\3>8 <fis'\1>8 <a,\4>8 <c'\2>8 | <e\3>8 <a\2>8 <g'\1>8 <c\4>8 <c'\2>8 <e'\1>8 | <d\3>8 <a\2>8 <c'\2>8 <fis'\1>8 <c'\2>8 <a\2>8 | <g\3>8 <a\2>8 <g'\1>8 <fis'\1>8 <c'\2>8 <fis\3>8 | <g\3>8 <d'\2>8 <b'\1>8 <d\4 g\3 d'\2 b'\1>4. | \bar "|."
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
        \key g \major
        \time 6/8
        <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow | <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow | <c' e' g' c''>8-.->^\markup { \tiny \bold "ch" } <c' e' g' c''>8\upbow <c' e' g' c''>8\downbow <c' e' g' c''>8-.->^\markup { \tiny \bold "ch" } <c' e' g' c''>8\upbow <c' e' g' c''>8\downbow | <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } <a c' d' fis'>8\upbow <a c' d' fis'>8\downbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } <a c' d' fis'>8\upbow <a c' d' fis'>8\downbow | <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow | <c' e' g' c''>8-.->^\markup { \tiny \bold "ch" } <c' e' g' c''>8\upbow <c' e' g' c''>8\downbow <c' e' g' c''>8-.->^\markup { \tiny \bold "ch" } <c' e' g' c''>8\upbow <c' e' g' c''>8\downbow | <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } <a c' d' fis'>8\upbow <a c' d' fis'>8\downbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } <a c' d' fis'>8\upbow <a c' d' fis'>8\downbow | <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow | <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow | <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow | <c' e' g' c''>8-.->^\markup { \tiny \bold "ch" } <c' e' g' c''>8\upbow <c' e' g' c''>8\downbow <c' e' g' c''>8-.->^\markup { \tiny \bold "ch" } <c' e' g' c''>8\upbow <c' e' g' c''>8\downbow | <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } <a c' d' fis'>8\upbow <a c' d' fis'>8\downbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } <a c' d' fis'>8\upbow <a c' d' fis'>8\downbow | <c' e' g' c''>8-.->^\markup { \tiny \bold "ch" } <c' e' g' c''>8\upbow <c' e' g' c''>8\downbow <c' e' g' c''>8-.->^\markup { \tiny \bold "ch" } <c' e' g' c''>8\upbow <c' e' g' c''>8\downbow | <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } <a c' d' fis'>8\upbow <a c' d' fis'>8\downbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } <a c' d' fis'>8\upbow <a c' d' fis'>8\downbow | <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } <a c' d' fis'>8\upbow <a c' d' fis'>8\downbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } <a c' d' fis'>8\upbow <a c' d' fis'>8\downbow | <b d' g' b'>2.\downbow |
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
        \key g \major
        \time 6/8
        g,2-> d,4-> | g,2-> d,4-> | c,2-> g,4-> | d,2-> fis,4-> | g,2-> d,4-> | c,2-> g,4-> | d,2-> a,4-> | g,2-> d,4-> | g,2-> d,4-> | g,2-> f,4-> | c,2-> g,4-> | d,2-> a,4-> | e,2-> c,4-> | d,2-> a,4-> | g,2-> d,4-> | g,2.-> |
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
