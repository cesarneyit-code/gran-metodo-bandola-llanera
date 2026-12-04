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
      instrumentName = \markup { \bold \normalsize "A.3" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 88
        \key d \minor
        \time 3/4
        d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "1) Dm → Gm" } e4-2\downbow fis4-4\downbow | g4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "2) Gm → C7" } f4-3\downbow e4-1\downbow | f4-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "3) F → Bb" } c4-3\downbow a,4\downbow | bes,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "4) Bb → A7 → Dm" } a,8\downbow cis8-4\upbow d4\downbow^\markup { \tiny \italic "ap." } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>4 <e\3>4 <fis\3>4 | <g\3>4 <f\3>4 <e\3>4 | <f\3>4 <c\4>4 <a,\4>4 | <bes,\4>4 <a,\4>8 <cis\4>8 <d\3>4 | \bar "|."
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
