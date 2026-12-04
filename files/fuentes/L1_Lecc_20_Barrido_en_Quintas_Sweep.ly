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
      instrumentName = \markup { \bold \normalsize "20" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 60
        \key d \major
        \time 6/8
        d8\downbow^\markup { \sans \bold \small "D (∏ ∏ ∨)" } a8\downbow fis'8-1\upbow fis8-3\downbow a8\downbow fis'8-1\upbow | b,8-1\downbow^\markup { \sans \bold \small "G/B" } d8\downbow b8-2\upbow d8\downbow b8-2\downbow g'8-3\upbow | a,8\downbow^\markup { \sans \bold \small "A7" } e8-1\downbow cis'8-3\upbow e8-1\downbow cis'8-3\downbow g'8-2\upbow | d8\downbow^\markup { \sans \bold \small "D" } a8\downbow fis'8-1\upbow d'4.-4\downbow^\markup { \tiny \italic "ap." } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\3>8 <a\2>8 <fis'\1>8 <fis\3>8 <a\2>8 <fis'\1>8 | <b,\4>8 <d\3>8 <b\2>8 <d\3>8 <b\2>8 <g'\1>8 | <a,\4>8 <e\3>8 <cis'\2>8 <e\3>8 <cis'\2>8 <g'\1>8 | <d\3>8 <a\2>8 <fis'\1>8 <d'\2>4. | \bar "|."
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
