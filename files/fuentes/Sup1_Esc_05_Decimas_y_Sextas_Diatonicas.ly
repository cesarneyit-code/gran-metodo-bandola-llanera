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
      instrumentName = \markup { \bold \normalsize "E.5" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 74
        \key d \major
        \time 3/4
        <d fis'>4_\markup { \halign #0.45 \tiny \italic \bold "P+c" }^\markup { \sans \bold \small "Décimas (P+c)" } <e g'>4_\markup { \halign #0.45 \tiny \italic \bold "P+c" } <fis a'>4_\markup { \halign #0.45 \tiny \italic \bold "P+c" } | <g b'>4_\markup { \halign #0.45 \tiny \italic \bold "P+c" } <fis a'>4_\markup { \halign #0.45 \tiny \italic \bold "P+c" } <e g'>4_\markup { \halign #0.45 \tiny \italic \bold "P+c" } | <d fis'>4_\markup { \halign #0.45 \tiny \italic \bold "P+c" } <cis e'>4_\markup { \halign #0.45 \tiny \italic \bold "P+c" } <d fis'>4_\markup { \halign #0.45 \tiny \italic \bold "P+c" } | <d fis'>2._\markup { \halign #0.45 \tiny \italic \bold "P+c" }^\markup { \sans \bold \small "Reposo en 10ª" } | \break <a fis'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" }^\markup { \sans \bold \small "Sextas (P+a)" } <b g'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } <cis' a'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } | <d' b'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } <cis' a'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } <b g'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } | <a fis'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } <cis' e'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } <a fis'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } | <a fis'>2._\markup { \halign #0.45 \tiny \italic \bold "P+a" }^\markup { \sans \bold \small "Reposo en 6ª" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3 fis'\1>4 <e\3 g'\1>4 <fis\3 a'\1>4 | <g\3 b'\1>4 <fis\3 a'\1>4 <e\3 g'\1>4 | <d\3 fis'\1>4 <cis\4 e'\1>4 <d\3 fis'\1>4 | <d\3 fis'\1>2. | <a\2 fis'\1>4 <b\2 g'\1>4 <cis'\2 a'\1>4 | <d'\2 b'\1>4 <cis'\2 a'\1>4 <b\2 g'\1>4 | <a\2 fis'\1>4 <cis'\2 e'\1>4 <a\2 fis'\1>4 | <a\2 fis'\1>2. | \bar "|."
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
