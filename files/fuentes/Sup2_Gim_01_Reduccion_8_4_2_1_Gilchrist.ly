\version "2.24.4"
#(set-global-staff-size 15.8)

\paper {
  paper-width = 175\mm
  left-margin = 0\mm
  right-margin = 8\mm
  indent = 11\mm
  short-indent = 4\mm
  tagline = ##f
}

bandolaTuning = \stringTuning <a, d a e'>

\score {
  <<
    \new StaffGroup \with {
      instrumentName = \markup { \bold \normalsize "G.1" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 80
        \key d \major
        \time 4/4
        a,8\downbow^\markup { \sans \bold \small "8 golpes: 4ª" } a,8\upbow a,8\downbow a,8\upbow a,8\downbow a,8\upbow a,8\downbow a,8\upbow | d8\downbow^\markup { \sans \bold \small "8 golpes: 3ª" } d8\upbow d8\downbow d8\upbow d8\downbow d8\upbow d8\downbow d8\upbow | a8\downbow^\markup { \sans \bold \small "8 golpes: 2ª" } a8\upbow a8\downbow a8\upbow a8\downbow a8\upbow a8\downbow a8\upbow | e'8\downbow^\markup { \sans \bold \small "8 golpes: 1ª" } e'8\upbow e'8\downbow e'8\upbow e'8\downbow e'8\upbow e'8\downbow e'8\upbow | \break a,8\downbow^\markup { \sans \bold \small "4 golpes (4ª y 3ª)" } a,8\upbow a,8\downbow a,8\upbow d8\downbow d8\upbow d8\downbow d8\upbow | a8\downbow^\markup { \sans \bold \small "4 golpes (2ª y 1ª)" } a8\upbow a8\downbow a8\upbow e'8\downbow e'8\upbow e'8\downbow e'8\upbow | a,8\downbow^\markup { \sans \bold \small "2 golpes por cuerda" } a,8\upbow d8\downbow d8\upbow a8\downbow a8\upbow e'8\downbow e'8\upbow | a,8\downbow^\markup { \sans \bold \small "1 golpe (curva en U)" } d8\upbow a8\downbow e'8\upbow a8\downbow a,8\upbow d4\downbow^\markup { \tiny \italic "ap." } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 4/4
        <a,\4>8 <a,\4>8 <a,\4>8 <a,\4>8 <a,\4>8 <a,\4>8 <a,\4>8 <a,\4>8 | <d\3>8 <d\3>8 <d\3>8 <d\3>8 <d\3>8 <d\3>8 <d\3>8 <d\3>8 | <a\2>8 <a\2>8 <a\2>8 <a\2>8 <a\2>8 <a\2>8 <a\2>8 <a\2>8 | <e'\1>8 <e'\1>8 <e'\1>8 <e'\1>8 <e'\1>8 <e'\1>8 <e'\1>8 <e'\1>8 | <a,\4>8 <a,\4>8 <a,\4>8 <a,\4>8 <d\3>8 <d\3>8 <d\3>8 <d\3>8 | <a\2>8 <a\2>8 <a\2>8 <a\2>8 <e'\1>8 <e'\1>8 <e'\1>8 <e'\1>8 | <a,\4>8 <a,\4>8 <d\3>8 <d\3>8 <a\2>8 <a\2>8 <e'\1>8 <e'\1>8 | <a,\4>8 <d\3>8 <a\2>8 <e'\1>8 <a\2>8 <a,\4>8 <d\3>4 | \bar "|."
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
