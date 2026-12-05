\version "2.24.4"
#(set-global-staff-size 15.6)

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
        <a, d a fis'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "D/A | D7 | G/B | A7" } <a, d c' fis'>4 <b, d b g'>4 <a, e cis' g'>4 | <a, fis c' fis'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "D | Bm(½CII) | Em | A7" } <b, fis b fis'>4 <e b e'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } <a, e cis' e'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | <b, d b g'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "G | C | Am7 | D7" } <c e c' e'>4 <a, e c' e'>4 <d c' fis'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | <a, e cis' e'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "A | D/A | E7 | A" } <a, d a fis'>4 <b, d b gis'>4 <a, e cis' e'>4 | \break \key d \minor <a, d a f'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Dm | Gm/Bb | C | F" } <bes, d bes g'>4 <c e c' e'>4 <c f a f'>4 | <a, f a f'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Dm/A | D7 | Gm/Bb | A7" } <a, fis c' fis'>4 <bes, d bes g'>4 <a, e cis' g'>4 | <a, d a f'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Dm | C | Bb | A7" } <c e c' e'>4 <bes, d bes f'>4 <a, e cis' e'>4 | <bes, d bes g'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Gm/Bb | A7 | Dm" } <a, e cis' g'>4 <a, d a f'>2 | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 4/4
        <a,\4 d\3 a\2 fis'\1>4 <a,\4 d\3 c'\2 fis'\1>4 <b,\4 d\3 b\2 g'\1>4 <a,\4 e\3 cis'\2 g'\1>4 | <a,\4 fis\3 c'\2 fis'\1>4 <b,\4 fis\3 b\2 fis'\1>4 <e\3 b\2 e'\1>4 <a,\4 e\3 cis'\2 e'\1>4 | <b,\4 d\3 b\2 g'\1>4 <c\4 e\3 c'\2 e'\1>4 <a,\4 e\3 c'\2 e'\1>4 <d\3 c'\2 fis'\1>4 | <a,\4 e\3 cis'\2 e'\1>4 <a,\4 d\3 a\2 fis'\1>4 <b,\4 d\3 b\2 gis'\1>4 <a,\4 e\3 cis'\2 e'\1>4 | <a,\4 d\3 a\2 f'\1>4 <bes,\4 d\3 bes\2 g'\1>4 <c\4 e\3 c'\2 e'\1>4 <c\4 f\3 a\2 f'\1>4 | <a,\4 f\3 a\2 f'\1>4 <a,\4 fis\3 c'\2 fis'\1>4 <bes,\4 d\3 bes\2 g'\1>4 <a,\4 e\3 cis'\2 g'\1>4 | <a,\4 d\3 a\2 f'\1>4 <c\4 e\3 c'\2 e'\1>4 <bes,\4 d\3 bes\2 f'\1>4 <a,\4 e\3 cis'\2 e'\1>4 | <bes,\4 d\3 bes\2 g'\1>4 <a,\4 e\3 cis'\2 g'\1>4 <a,\4 d\3 a\2 f'\1>2 | \bar "|."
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
