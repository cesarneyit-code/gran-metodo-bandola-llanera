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
      instrumentName = \markup { \bold \normalsize "32" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 80
        \key g \major
        \time 3/4
        d8\downbow(^\markup { \tiny \bold "H" }^\markup { \sans \bold \small "G (Martillo 0→2)" } e8)-1 a8\downbow(^\markup { \tiny \bold "H" } b8)-1 e'8\downbow(^\markup { \tiny \bold "H" } fis'8)-1 | b8-1\downbow(^\markup { \tiny \bold "H" }^\markup { \sans \bold \small "C (Martillo 2→3)" } c'8)-2 fis'8-1\downbow(^\markup { \tiny \bold "H" } g'8)-2 e'4\downbow | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D7" } a8\downbow(^\markup { \tiny \bold "H" } c'8)-2 b8-1\downbow(^\markup { \tiny \bold "H" } d'8)-4 | b8-1\downbow^\markup { \sans \bold \small "G" } a8\upbow g2-4\downbow^\markup { \tiny \italic "ap." } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>8( <e\3>8) <a\2>8( <b\2>8) <e'\1>8( <fis'\1>8) | <b\2>8( <c'\2>8) <fis'\1>8( <g'\1>8) <e'\1>4 | <d\3>4 <a\2>8( <c'\2>8) <b\2>8( <d'\2>8) | <b\2>8 <a\2>8 <g\3>2 | \bar "|."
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
