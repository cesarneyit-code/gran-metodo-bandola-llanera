\version "2.24.4"
#(set-global-staff-size 18.2)

\paper {
  paper-width = 174\mm
  left-margin = 0\mm
  right-margin = 8\mm
  indent = 13\mm
  short-indent = 5\mm
  tagline = ##f
}

bandolaTuning = \stringTuning <a, d a e'>

\score {
  <<
    \new StaffGroup \with {
      instrumentName = \markup { \bold \small "Bandola" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 76
        \key d \major
        \time 4/4
        d8\downbow^\markup { \sans \bold \small "Iniciando abajo (∏ ∨)" } d8\upbow d8\downbow d8\upbow a8\downbow a8\upbow a8\downbow a8\upbow | d8\upbow^\markup { \sans \bold \small "Iniciando ARRIBA (∨ ∏)" } d8\downbow d8\upbow d8\downbow a8\upbow a8\downbow a8\upbow a8\downbow | e'8\upbow^\markup { \sans \bold \small "1ª cuerda (∨ en pulso)" } e'8\downbow e'8\upbow e'8\downbow a8\upbow a8\downbow a8\upbow a8\downbow | d4\downbow^\markup { \sans \bold \small "Equilibrio logrado" } d4\upbow a4\downbow a4\upbow | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 4/4
        <d\3>8 <d\3>8 <d\3>8 <d\3>8 <a\2>8 <a\2>8 <a\2>8 <a\2>8 | <d\3>8 <d\3>8 <d\3>8 <d\3>8 <a\2>8 <a\2>8 <a\2>8 <a\2>8 | <e'\1>8 <e'\1>8 <e'\1>8 <e'\1>8 <a\2>8 <a\2>8 <a\2>8 <a\2>8 | <d\3>4 <d\3>4 <a\2>4 <a\2>4 | \bar "|."
      }
    >>
    
  >>
  \layout {
    \context {
      \TabStaff
      \revert TimeSignature.stencil
    }
  }
}
