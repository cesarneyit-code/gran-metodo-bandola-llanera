\version "2.24.4"
#(set-global-staff-size 17.8)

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
      instrumentName = \markup { \bold \normalsize "12" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 84
        \key d \major
        \time 3/4
        r8^\markup { \tiny \italic "(∏)" }^\markup { \sans \bold \small "D" } d8\upbow e8-1\downbow fis8-3\upbow g4-4\downbow | g4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G" } fis4-3\downbow e4-1\downbow | r8^\markup { \tiny \italic "(∏)" }^\markup { \sans \bold \small "A7" } a,8\upbow b,8-1\downbow cis8-3\upbow e4-1\downbow | d2.\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        s8 <d\3>8 <e\3>8 <fis\3>8 <g\3>4 | <g\3>4 <fis\3>4 <e\3>4 | s8 <a,\4>8 <b,\4>8 <cis\4>8 <e\3>4 | <d\3>2. | \bar "|."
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
