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
      instrumentName = \markup { \bold \normalsize "E.3" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 86
        \key g \major
        \time 4/4
        b,8-1\downbow^\markup { \sans \bold \small "G Mayor (ascenso)" } c8-2\upbow d8-4\downbow d8\upbow e8-1\downbow fis8-3\upbow g8-4\downbow a8\upbow | b8-1\downbow c'8-2\upbow d'8-4\downbow e'8\upbow fis'8-1\downbow g'8-2\upbow a'4-4\downbow-> | g'8-2\downbow^\markup { \sans \bold \small "Descenso a Sol3" } fis'8-1\upbow e'8\downbow d'8-4\upbow c'8-2\downbow b8-1\upbow a8\downbow g8-4\upbow | fis8-3\downbow e8-1\upbow d8\downbow b,8-1\upbow g2-4\downbow^\markup { \tiny \italic "ap." } | \break a,8\downbow^\markup { \sans \bold \small "La Mixolidio (con Do#)" } b,8-1\upbow cis8-3\downbow d8\upbow e8-1\downbow fis8-3\upbow g8-4\downbow a8\upbow | b8-1\downbow cis'8-3\upbow d'8-4\downbow e'8\upbow g'8-2\downbow a'8-4\upbow g'4-2\downbow | e'8\downbow d'8-4\upbow cis'8-3\downbow b8-1\upbow a8\downbow g8-4\upbow fis8-3\downbow e8-1\upbow | d8\downbow^\markup { \sans \bold \small "Dominante A7" } cis8-3\upbow b,8-1\downbow a,8\upbow a,2\downbow^\markup { \tiny \italic "ap." } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 4/4
        <b,\4>8 <c\4>8 <d\4>8 <d\3>8 <e\3>8 <fis\3>8 <g\3>8 <a\2>8 | <b\2>8 <c'\2>8 <d'\2>8 <e'\1>8 <fis'\1>8 <g'\1>8 <a'\1>4 | <g'\1>8 <fis'\1>8 <e'\1>8 <d'\2>8 <c'\2>8 <b\2>8 <a\2>8 <g\3>8 | <fis\3>8 <e\3>8 <d\3>8 <b,\4>8 <g\3>2 | <a,\4>8 <b,\4>8 <cis\4>8 <d\3>8 <e\3>8 <fis\3>8 <g\3>8 <a\2>8 | <b\2>8 <cis'\2>8 <d'\2>8 <e'\1>8 <g'\1>8 <a'\1>8 <g'\1>4 | <e'\1>8 <d'\2>8 <cis'\2>8 <b\2>8 <a\2>8 <g\3>8 <fis\3>8 <e\3>8 | <d\3>8 <cis\4>8 <b,\4>8 <a,\4>8 <a,\4>2 | \bar "|."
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
