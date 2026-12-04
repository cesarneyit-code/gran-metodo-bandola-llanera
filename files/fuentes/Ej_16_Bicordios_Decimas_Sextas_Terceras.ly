\version "2.24.4"
#(set-global-staff-size 18.2)

\paper {
  paper-width = 174\mm
  left-margin = 0\mm
  right-margin = 8\mm
  indent = 13\mm
  short-indent = 5\mm
  tagline = ##f
}

bandolaTuning = \stringTuning <a, d a e'>

\score {
  <<
    \new StaffGroup \with {
      instrumentName = \markup { \bold \small "Bandola" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 74
        \key d \major
        \time 3/4
        <d fis'>4_\markup { \halign #0.45 \tiny \italic \bold "P+c" }^\markup { \sans \bold \small "Décimas (3ª+1ª: P+c)" } <e g'>4_\markup { \halign #0.45 \tiny \italic \bold "P+c" } <fis a'>4_\markup { \halign #0.45 \tiny \italic \bold "P+c" } | <a fis'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" }^\markup { \sans \bold \small "Sextas (2ª+1ª: P+a)" } <b g'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } <cis' a'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } | <d fis>4_\markup { \halign #0.45 \tiny \italic \bold "P+m" }^\markup { \sans \bold \small "Terceras (4ª+3ª: P+m)" } <cis e>4_\markup { \halign #0.45 \tiny \italic \bold "P+m" } <b, d>4_\markup { \halign #0.45 \tiny \italic \bold "P+m" } | <cis a>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" }^\markup { \sans \bold \small "Cadencia A7 → D" } <d fis'>2_\markup { \halign #0.45 \tiny \italic \bold "P+c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3 fis'\1>4 <e\3 g'\1>4 <fis\3 a'\1>4 | <a\2 fis'\1>4 <b\2 g'\1>4 <cis'\2 a'\1>4 | <d\4 fis\3>4 <cis\4 e\3>4 <b,\4 d\3>4 | <cis\4 a\2>4 <d\3 fis'\1>2 | \bar "|."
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
