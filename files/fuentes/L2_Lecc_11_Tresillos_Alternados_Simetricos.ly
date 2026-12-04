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
      instrumentName = \markup { \bold \normalsize "11" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 74
        \key d \major
        \time 2/4
        \tuplet 3/2 { d8\downbow^\markup { \sans \bold \small "D (1º: ∏∨∏  |  2º: ∨∏∨)" } fis8-3\upbow a8\downbow } \tuplet 3/2 { d'8-4\upbow fis'8-1\downbow a'8-4\upbow } | \tuplet 3/2 { b'8-3\downbow^\markup { \sans \bold \small "Pos. V" } a'8-1\upbow e'8-3\downbow } \tuplet 3/2 { d'8-1\upbow a8-3\downbow fis8-1\upbow } | \tuplet 3/2 { a,8\downbow^\markup { \sans \bold \small "A7" } e8-1\upbow cis'8-3\downbow } \tuplet 3/2 { g'8-2\upbow e'8\downbow cis'8-3\upbow } | \tuplet 3/2 { d'8-4\downbow^\markup { \sans \bold \small "D" } a8\upbow fis8-3\downbow } d4\downbow^\markup { \tiny \italic "ap." } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 2/4
        \tuplet 3/2 { <d\3>8 <fis\3>8 <a\2>8 } \tuplet 3/2 { <d'\2>8 <fis'\1>8 <a'\1>8 } | \tuplet 3/2 { <b'\1>8 <a'\1>8 <e'\2>8 } \tuplet 3/2 { <d'\2>8 <a\3>8 <fis\3>8 } | \tuplet 3/2 { <a,\4>8 <e\3>8 <cis'\2>8 } \tuplet 3/2 { <g'\1>8 <e'\1>8 <cis'\2>8 } | \tuplet 3/2 { <d'\2>8 <a\2>8 <fis\3>8 } <d\3>4 | \bar "|."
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
