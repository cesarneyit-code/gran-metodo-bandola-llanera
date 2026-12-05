\version "2.24.4"
#(set-global-staff-size 16.0)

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
      instrumentName = \markup { \bold \normalsize "A.9" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 72
        \key d \major
        \time 3/4
        \mark \markup { \box \bold \small "Re Mayor (3 inv.)" } <d fis a fis'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "D (Pos. II → V → IX)" } <d fis d' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } <fis a e' d''>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \mark \markup { \box \bold \small "Sol Mayor (3 inv.)" } <b, d b g'>4_\markup { \tiny \italic \bold "P-m-a-c [T]" }^\markup { \sans \bold \small "G (Pos. II → V → IX)" } <d g d' b'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } <g b f' d''>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \mark \markup { \box \bold \small "La7 (3 inv.)" } <a, e cis' g'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "A7 (Pos. II → V → IX)" } <cis g cis' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } <fis a f' cis''>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | <fis a e' d''>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "D" } <d fis d' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \break \key d \minor \mark \markup { \box \bold \small "Re Menor (3 inv.)" } <d c' f'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" }^\markup { \sans \bold \small "Dm" } <d a f' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } <a f' d''>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | <bes, d bes g'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Gm" } <d g dis' bes'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } <bes f' d''>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | <a, e cis' g'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "A7" } <cis g cis' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } <a f' cis''>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | <a f' d''>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" }^\markup { \sans \bold \small "Dm" } <d a f' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\4 fis\3 a\2 fis'\1>4 <d\4 fis\3 d'\2 a'\1>4 <fis\4 a\3 e'\2 d''\1>4 | <b,\4 d\3 b\2 g'\1>4 <d\4 g\3 d'\2 b'\1>4 <g\4 b\3 f'\2 d''\1>4 | <a,\4 e\3 cis'\2 g'\1>4 <cis\4 g\3 cis'\2 a'\1>4 <fis\4 a\3 f'\2 cis''\1>4 | <fis\4 a\3 e'\2 d''\1>2 <d\4 fis\3 d'\2 a'\1>4 | <d\3 c'\2 f'\1>4 <d\4 a\3 f'\2 a'\1>4 <a\3 f'\2 d''\1>4 | <bes,\4 d\3 bes\2 g'\1>4 <d\4 g\3 dis'\2 bes'\1>4 <bes\3 f'\2 d''\1>4 | <a,\4 e\3 cis'\2 g'\1>4 <cis\4 g\3 cis'\2 a'\1>4 <a\3 f'\2 cis''\1>4 | <a\3 f'\2 d''\1>4 <d\4 a\3 f'\2 a'\1>2 | \bar "|."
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
