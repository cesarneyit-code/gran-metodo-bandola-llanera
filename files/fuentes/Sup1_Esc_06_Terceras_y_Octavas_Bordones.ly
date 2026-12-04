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
      instrumentName = \markup { \bold \normalsize "E.6" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 74
        \key d \major
        \time 3/4
        <d fis>4_\markup { \halign #0.45 \tiny \italic \bold "P+m" }^\markup { \sans \bold \small "Terceras (P+m)" } <cis e>4_\markup { \halign #0.45 \tiny \italic \bold "P+m" } <b, d>4_\markup { \halign #0.45 \tiny \italic \bold "P+m" } | <cis e>4_\markup { \halign #0.45 \tiny \italic \bold "P+m" } <d fis>2_\markup { \halign #0.45 \tiny \italic \bold "P+m" } | <a, a>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" }^\markup { \sans \bold \small "Octavas espejo (P+a)" } <b, b>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } <cis cis'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } | <d d'>2_\markup { \halign #0.45 \tiny \italic \bold "P+a" } <d d'>4_\markup { \halign #0.45 \tiny \italic \bold "P+m" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\4 fis\3>4 <cis\4 e\3>4 <b,\4 d\3>4 | <cis\4 e\3>4 <d\4 fis\3>2 | <a,\4 a\2>4 <b,\4 b\2>4 <cis\4 cis'\2>4 | <d\4 d'\2>2 <d\3 d'\2>4 | \bar "|."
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
