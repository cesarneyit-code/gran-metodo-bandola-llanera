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
      instrumentName = \markup { \bold \normalsize "36" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 62
        \key a \major
        \time 6/8
        a,8\downbow->^\markup { \sans \bold \small "A" } a8\upbow cis'8-3\downbow a'8-4\downbow-> fis'8-1\upbow cis'8-3\downbow | d8\downbow->^\markup { \sans \bold \small "D" } a8\upbow fis'8-1\downbow d'8-4\downbow-> b8-1\upbow a8\downbow | b,8-1\downbow->^\markup { \sans \bold \small "E7" } d8\upbow b8-2\downbow gis'8-4\downbow-> fis'8-1\upbow e'8\downbow | cis'8-3\downbow->^\markup { \sans \bold \small "A" } b8-1\upbow a8\downbow a,4.\downbow^\markup { \tiny \italic "ap." } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <a,\4>8 <a\2>8 <cis'\2>8 <a'\1>8 <fis'\1>8 <cis'\2>8 | <d\3>8 <a\2>8 <fis'\1>8 <d'\2>8 <b\2>8 <a\2>8 | <b,\4>8 <d\3>8 <b\2>8 <gis'\1>8 <fis'\1>8 <e'\1>8 | <cis'\2>8 <b\2>8 <a\2>8 <a,\4>4. | \bar "|."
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
