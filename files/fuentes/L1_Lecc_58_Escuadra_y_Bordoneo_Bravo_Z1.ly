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
      instrumentName = \markup { \bold \normalsize "58" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 96
        \key d \minor
        \time 3/4
        d4\downbow^\markup { \box \tiny \bold "Z1" }^\markup { \sans \bold \small "Dm (Z1 Bravo)" } d8\downbow^\markup { \tiny \italic "ap." } a'8-4_\markup { \italic \bold "c↑" } f4-3\downbow^\markup { \tiny \italic "ap." } | bes,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Gm" } d8\downbow g8-4\upbow f4-3\downbow^\markup { \tiny \italic "ap." } | a,8\downbow^\markup { \sans \bold \small "A7" } bes,8-1\upbow cis8-4\downbow e8-2\upbow a4\downbow^\markup { \tiny \italic "ap." } | f8-3\downbow^\markup { \sans \bold \small "Dm" } e8-2\upbow d2\downbow^\markup { \tiny \italic "ap." } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>4 <d\3>8 <a'\1>8 <f\3>4 | <bes,\4>4 <d\3>8 <g\3>8 <f\3>4 | <a,\4>8 <bes,\4>8 <cis\4>8 <e\3>8 <a\2>4 | <f\3>8 <e\3>8 <d\3>2 | \bar "|."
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
