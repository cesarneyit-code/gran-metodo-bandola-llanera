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
      instrumentName = \markup { \bold \normalsize "33" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 80
        \key g \major
        \time 3/4
        g'8-2\downbow(^\markup { \tiny \bold "P.O." }^\markup { \sans \bold \small "G (Prepara ambos dedos)" } fis'8)-1 fis'8-1\downbow(^\markup { \tiny \bold "P.O." } e'8) b4-1\downbow | c'8-2\downbow(^\markup { \tiny \bold "P.O." }^\markup { \sans \bold \small "Am" } b8)-1 b8-1\downbow(^\markup { \tiny \bold "P.O." } a8) e4-1\downbow | d'8-4\downbow(^\markup { \tiny \bold "P.O." }^\markup { \sans \bold \small "D7" } c'8)-2 b8-1\downbow(^\markup { \tiny \bold "P.O." } a8) fis4-3\downbow | g4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G" } <b, d b g'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <g'\1>8( <fis'\1>8) <fis'\1>8( <e'\1>8) <b\2>4 | <c'\2>8( <b\2>8) <b\2>8( <a\2>8) <e\3>4 | <d'\2>8( <c'\2>8) <b\2>8( <a\2>8) <fis\3>4 | <g\3>4 <b,\4 d\3 b\2 g'\1>2 | \bar "|."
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
