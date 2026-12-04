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
      instrumentName = \markup { \bold \normalsize "E.12" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 78
        \key d \major
        \time 3/4
        <a, a>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" }^\markup { \sans \bold \small "Mismo traste en 4ª y 2ª (P+a)" } <b, b>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } <cis cis'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } | <d d'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" }\glissando <e e'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" }\glissando <fis fis'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } | <e e'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" }^\markup { \sans \bold \small "Regreso" } <d d'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } <cis cis'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } | <b, b>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } <d d'>2_\markup { \halign #0.45 \tiny \italic \bold "P+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <a,\4 a\2>4 <b,\4 b\2>4 <cis\4 cis'\2>4 | <d\4 d'\2>4\glissando <e\4 e'\2>4\glissando <fis\4 fis'\2>4 | <e\4 e'\2>4 <d\4 d'\2>4 <cis\4 cis'\2>4 | <b,\4 b\2>4 <d\4 d'\2>2 | \bar "|."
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
