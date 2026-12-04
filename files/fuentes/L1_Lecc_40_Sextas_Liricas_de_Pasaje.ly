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
      instrumentName = \markup { \bold \normalsize "40" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 80
        \key d \major
        \time 3/4
        <a fis'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" }^\markup { \sans \bold \small "D" } <b g'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } <cis' a'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } | <b g'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" }^\markup { \sans \bold \small "G → D" } <a fis'>2_\markup { \halign #0.45 \tiny \italic \bold "P+a" } | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } <b g'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } <a fis'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } | <fis d'>4_\markup { \halign #0.45 \tiny \italic \bold "P+m" }^\markup { \sans \bold \small "D" } <d a fis'>2_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <a\2 fis'\1>4 <b\2 g'\1>4 <cis'\2 a'\1>4 | <b\2 g'\1>4 <a\2 fis'\1>2 | <a,\4>4 <b\2 g'\1>4 <a\2 fis'\1>4 | <fis\3 d'\2>4 <d\3 a\2 fis'\1>2 | \bar "|."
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
