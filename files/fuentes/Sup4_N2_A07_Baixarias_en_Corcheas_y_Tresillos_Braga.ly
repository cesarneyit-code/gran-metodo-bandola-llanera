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
      instrumentName = \markup { \bold \normalsize "A.7" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 88
        \key d \minor
        \time 3/4
        d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm → C" } f8-3\downbow e8-2\upbow d8\downbow cis8-4\upbow | c4-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "C → Bb" } \tuplet 3/2 { e8-2\downbow d8\upbow c8-3\downbow } b,4-2\downbow | bes,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bb → A7" } d8\downbow c8-3\upbow bes,4-1\downbow | a,8\downbow^\markup { \sans \bold \small "A7 → Dm" } bes,8-1\upbow cis8-4\downbow e8-2\upbow d4\downbow^\markup { \tiny \italic "ap." } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>4 <f\3>8 <e\3>8 <d\3>8 <cis\4>8 | <c\4>4 \tuplet 3/2 { <e\3>8 <d\3>8 <c\4>8 } <b,\4>4 | <bes,\4>4 <d\3>8 <c\4>8 <bes,\4>4 | <a,\4>8 <bes,\4>8 <cis\4>8 <e\3>8 <d\3>4 | \bar "|."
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
