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
        a,8\downbow^\markup { \sans \bold \small "8 por cuerda" } a,8\upbow a,8\downbow a,8\upbow a,8\downbow a,8\upbow a,8\downbow a,8\upbow | d8\downbow^\markup { \sans \bold \small "4 por cuerda" } d8\upbow d8\downbow d8\upbow a8\downbow a8\upbow a8\downbow a8\upbow | a,8\downbow^\markup { \sans \bold \small "2 por cuerda" } a,8\upbow d8\downbow d8\upbow a8\downbow a8\upbow e'8\downbow e'8\upbow | a,8\downbow^\markup { \sans \bold \small "1 por cuerda (continuo)" } d8\upbow a8\downbow e'8\upbow a8\downbow d8\upbow a,4\downbow^\markup { \tiny \italic "ap." } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 4/4
        <a,\4>8 <a,\4>8 <a,\4>8 <a,\4>8 <a,\4>8 <a,\4>8 <a,\4>8 <a,\4>8 | <d\3>8 <d\3>8 <d\3>8 <d\3>8 <a\2>8 <a\2>8 <a\2>8 <a\2>8 | <a,\4>8 <a,\4>8 <d\3>8 <d\3>8 <a\2>8 <a\2>8 <e'\1>8 <e'\1>8 | <a,\4>8 <d\3>8 <a\2>8 <e'\1>8 <a\2>8 <d\3>8 <a,\4>4 | \bar "|."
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
