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
      instrumentName = \markup { \bold \normalsize "9" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 78
        \key d \major
        \time 4/4
        a,4\downbow a,4\upbow b,4-1\downbow b,4-1\upbow | cis4-3\downbow cis4-3\upbow d4\downbow d4\upbow | e4-1\downbow e4-1\upbow fis4-3\downbow fis4-3\upbow | g4-4\downbow g4-4\upbow fis4-3\downbow e4-1\upbow | d2\downbow^\markup { \tiny \italic "ap." } cis4-3\downbow d4\downbow^\markup { \tiny \italic "ap." } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 4/4
        <a,\4>4 <a,\4>4 <b,\4>4 <b,\4>4 | <cis\4>4 <cis\4>4 <d\3>4 <d\3>4 | <e\3>4 <e\3>4 <fis\3>4 <fis\3>4 | <g\3>4 <g\3>4 <fis\3>4 <e\3>4 | <d\3>2 <cis\4>4 <d\3>4 | \bar "|."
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
