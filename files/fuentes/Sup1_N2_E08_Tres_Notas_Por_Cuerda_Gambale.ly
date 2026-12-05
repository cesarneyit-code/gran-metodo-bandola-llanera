\version "2.24.4"
#(set-global-staff-size 17.6)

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
      instrumentName = \markup { \bold \normalsize "E.8" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 64
        \key g \major
        \time 6/8
        b,8-1\downbow^\markup { \sans \bold \small "Ascenso 3-por-cuerda" } c8-2\upbow d8-4\downbow e8-1\downbow fis8-3\upbow g8-4\downbow | b8-1\downbow c'8-2\upbow d'8-4\downbow fis'8-1\downbow g'8-2\upbow a'8-4\downbow | b'8-4\downbow->^\markup { \sans \bold \small "Cumbre y descenso" } a'8-2\upbow g'8-1\downbow fis'8^\markup { \tiny \bold "-1" }\upbow d'8-4\downbow c'8-2\upbow | b8-1\downbow g8-4\upbow fis8-3\downbow e8-1\upbow d8-4\downbow c8-2\upbow | \break b,8-1\downbow->^\markup { \sans \bold \small "Secuencia en espejo (Pos. II)" } d8-4\upbow e8-1\downbow g8-4\upbow b8-1\downbow d'8-4\upbow | fis'8-1\downbow-> a'8-4\upbow g'8-2\downbow d'8-4\upbow c'8-2\downbow g8-4\upbow | fis8-3\downbow->^\markup { \sans \bold \small "D7 → G" } c'8-2\upbow fis'8-1\downbow a'8-4\upbow g'8-2\downbow a8\upbow | g4.-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G" } <d g d' b'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <b,\4>8 <c\4>8 <d\4>8 <e\3>8 <fis\3>8 <g\3>8 | <b\2>8 <c'\2>8 <d'\2>8 <fis'\1>8 <g'\1>8 <a'\1>8 | <b'\1>8 <a'\1>8 <g'\1>8 <fis'\1>8 <d'\2>8 <c'\2>8 | <b\2>8 <g\3>8 <fis\3>8 <e\3>8 <d\4>8 <c\4>8 | <b,\4>8 <d\4>8 <e\3>8 <g\3>8 <b\2>8 <d'\2>8 | <fis'\1>8 <a'\1>8 <g'\1>8 <d'\2>8 <c'\2>8 <g\3>8 | <fis\3>8 <c'\2>8 <fis'\1>8 <a'\1>8 <g'\1>8 <a\2>8 | <g\3>4. <d\4 g\3 d'\2 b'\1>4. | \bar "|."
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
