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
      instrumentName = \markup { \bold \normalsize "34" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 84
        \key g \major
        \time 3/4
        g4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G" } a8\downbow(^\markup { \tiny \bold "H" } b8)-1 g'4-2\downbow | g'8-3\downbow(^\markup { \tiny \bold "P.O." }^\markup { \sans \bold \small "Em" } e'8) b4-2\downbow e4-1\downbow^\markup { \tiny \italic "ap." } | c4-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "C" } a8\downbow(^\markup { \tiny \bold "H" } c'8)-3 e'4\downbow | d'8-4\downbow(^\markup { \tiny \bold "P.O." }^\markup { \sans \bold \small "D7" } c'8)-2 a2\downbow^\markup { \tiny \italic "ap." } | \break e'8\downbow(^\markup { \tiny \bold "H" }^\markup { \sans \bold \small "G (Clímax)" } fis'8)-1 g'4-2\downbow a'4-4\downbow-> | g'8-2\downbow(^\markup { \tiny \bold "P.O." }^\markup { \sans \bold \small "Am" } e'8) c'4-2\downbow a4\downbow | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D7" } b8-1\downbow(^\markup { \tiny \bold "H" } c'8)-2 fis'4-1\downbow | g'4-3\downbow->^\markup { \sans \bold \small "G" } <b, d b g'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <g\3>4 <a\2>8( <b\2>8) <g'\1>4 | <g'\1>8( <e'\1>8) <b\2>4 <e\3>4 | <c\4>4 <a\2>8( <c'\2>8) <e'\1>4 | <d'\2>8( <c'\2>8) <a\2>2 | <e'\1>8( <fis'\1>8) <g'\1>4 <a'\1>4 | <g'\1>8( <e'\1>8) <c'\2>4 <a\2>4 | <d\3>4 <b\2>8( <c'\2>8) <fis'\1>4 | <g'\1>4 <b,\4 d\3 b\2 g'\1>2 | \bar "|."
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
