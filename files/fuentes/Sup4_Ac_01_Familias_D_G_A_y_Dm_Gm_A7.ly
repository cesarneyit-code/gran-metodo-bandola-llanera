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
      instrumentName = \markup { \bold \normalsize "A.1" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 72
        \key d \major
        \time 4/4
        <d d a fis'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "D   |   G/B   |   A7   |   Bm(½CII)" } <b, d b g'>4 <a, e cis' g'>4 <b, fis b fis'>4 | <b, d b g'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "G   |   C   |   D7   |   E7" } <c e c' e'>4 <d c' fis'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } <b, d b gis'>4 | \key d \minor <d d a f'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Dm   |   Gm/Bb   |   Bb   |   F" } <bes, d bes g'>4 <bes, d bes f'>4 <c f a f'>4 | <c e c' e'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "C   |   Bb   |   A7   |   Dm" } <bes, d bes f'>4 <a, e cis' g'>4 <d d a f'>4 | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 4/4
        <d\4 d\3 a\2 fis'\1>4 <b,\4 d\3 b\2 g'\1>4 <a,\4 e\3 cis'\2 g'\1>4 <b,\4 fis\3 b\2 fis'\1>4 | <b,\4 d\3 b\2 g'\1>4 <c\4 e\3 c'\2 e'\1>4 <d\3 c'\2 fis'\1>4 <b,\4 d\3 b\2 gis'\1>4 | <d\4 d\3 a\2 f'\1>4 <bes,\4 d\3 bes\2 g'\1>4 <bes,\4 d\3 bes\2 f'\1>4 <c\4 f\3 a\2 f'\1>4 | <c\4 e\3 c'\2 e'\1>4 <bes,\4 d\3 bes\2 f'\1>4 <a,\4 e\3 cis'\2 g'\1>4 <d\4 d\3 a\2 f'\1>4 | \bar "|."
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
