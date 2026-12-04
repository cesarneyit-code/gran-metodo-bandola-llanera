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
        \tempo 4 = 72
        \key d \major
        \time 4/4
        a,4\downbow^\markup { \sans \bold \small "Saltos externos (4ª↔1ª)" } e'4\upbow a,4\downbow e'4\upbow | a,4\downbow^\markup { \sans \bold \small "Saltos medios (4ª↔2ª, 3ª↔1ª)" } a4\upbow d4\downbow e'4\upbow | a,4\downbow^\markup { \sans \bold \small "Vecinas (4ª↔3ª, 3ª↔2ª)" } d4\upbow d4\downbow a4\upbow | a4\downbow^\markup { \sans \bold \small "Vecinas (2ª↔1ª) y reposo" } e'4\upbow a4\downbow a,4\downbow^\markup { \tiny \italic "ap." } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 4/4
        <a,\4>4 <e'\1>4 <a,\4>4 <e'\1>4 | <a,\4>4 <a\2>4 <d\3>4 <e'\1>4 | <a,\4>4 <d\3>4 <d\3>4 <a\2>4 | <a\2>4 <e'\1>4 <a\2>4 <a,\4>4 | \bar "|."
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
