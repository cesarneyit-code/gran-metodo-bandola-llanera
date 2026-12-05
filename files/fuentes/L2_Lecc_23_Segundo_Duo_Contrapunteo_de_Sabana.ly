\version "2.24.4"
#(set-global-staff-size 16.4)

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
      instrumentName = \markup { \bold \normalsize "23 (I)" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 62
        \key d \major
        \time 6/8
        d8\downbow->^\markup { \sans \bold \small "D (Pregunta I)" } a8\upbow fis'8-1\downbow a'4.-4\downbow-> | b'4.-3\downbow->^\markup { \sans \bold \small "G (Respuesta II)" } a'8-1\downbow g'8^\markup { \tiny \bold "-2" }\upbow fis'8-1\downbow | cis'8-3\downbow->^\markup { \sans \bold \small "A7 (Terceras unidas)" } b8-1\upbow a8\downbow g'8-2\downbow-> e'8\upbow cis'8-3\downbow | d'4.-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D → D7" } c'8-2\downbow fis'8-1\upbow a'8-4\downbow | \break b'8-1\downbow->^\markup { \sans \bold \small "G (Pos. V)" } cis''8-3\upbow d''8-4\downbow b'4.-1\downbow-> | cis''4.-3\downbow->^\markup { \sans \bold \small "D/F#" } b'8-1\downbow a'8^\markup { \tiny \bold "-1" }\upbow e'8-3\downbow | g'8-2\downbow->^\markup { \sans \bold \small "Em → A7" } fis'8-1\upbow e'8\downbow cis'8-3\downbow-> b8-1\upbow e'8_\markup { \italic \bold "a↑" } | d'4.-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <d' b'>4._\markup { \halign #0.45 \tiny \italic \bold "P+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\3>8 <a\2>8 <fis'\1>8 <a'\1>4. | <b'\1>4. <a'\1>8 <g'\1>8 <fis'\1>8 | <cis'\2>8 <b\2>8 <a\2>8 <g'\1>8 <e'\1>8 <cis'\2>8 | <d'\2>4. <c'\2>8 <fis'\1>8 <a'\1>8 | <b'\1>8 <cis''\1>8 <d''\1>8 <b'\1>4. | <cis''\1>4. <b'\1>8 <a'\1>8 <e'\2>8 | <g'\1>8 <fis'\1>8 <e'\1>8 <cis'\2>8 <b\2>8 <e'\1>8 | <d'\2>4. <d'\2 b'\1>4. | \bar "|."
      }
    >>
    
    \new StaffGroup \with {
      instrumentName = \markup { \bold \small "Bdla. II" }
      shortInstrumentName = \markup { \tiny "B.II" }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
        fontSize = #-1.5
        \override StaffSymbol.staff-space = #(magstep -1.5)
      } {
        \clef "treble_8"
        \key d \major
        \time 6/8
        d4.-4\downbow^\markup { \tiny \italic "ap." } d8\downbow-> a8\upbow d'8-4\downbow | g8-4\downbow-> b8-1\upbow d'8-4\downbow g4.-4\downbow^\markup { \tiny \italic "ap." } | e8-1\downbow-> d8\upbow cis8-3\downbow a8\downbow-> fis8-3\upbow e8-1\downbow | d4.\downbow^\markup { \tiny \italic "ap." } fis4.-3\downbow^\markup { \tiny \italic "ap." } | g4.-1\downbow^\markup { \tiny \italic "ap." } d'8-1\downbow-> e'8-3\upbow fis'8-4\downbow | fis8-1\downbow-> d'8-2\upbow e'8-4\downbow fis4.-1\downbow^\markup { \tiny \italic "ap." } | e8-1\downbow-> d8\upbow b,8-1\downbow a,8\downbow-> e8-1\upbow fis8-3\downbow | d4.\downbow^\markup { \tiny \italic "ap." } <d fis>4._\markup { \halign #0.45 \tiny \italic \bold "P+m" } |
        \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        fontSize = #-1.5
        \override StaffSymbol.staff-space = #(magstep -1.5)
      } {
        \time 6/8
        <d\4>4. <d\3>8 <a\2>8 <d'\2>8 | <g\3>8 <b\2>8 <d'\2>8 <g\3>4. | <e\3>8 <d\3>8 <cis\4>8 <a\2>8 <fis\3>8 <e\3>8 | <d\3>4. <fis\3>4. | <g\3>4. <d'\2>8 <e'\2>8 <fis'\2>8 | <fis\3>8 <d'\2>8 <e'\2>8 <fis\3>4. | <e\3>8 <d\3>8 <b,\4>8 <a,\4>8 <e\3>8 <fis\3>8 | <d\3>4. <d\4 fis\3>4. |
        \bar "|."
      }
    >>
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
