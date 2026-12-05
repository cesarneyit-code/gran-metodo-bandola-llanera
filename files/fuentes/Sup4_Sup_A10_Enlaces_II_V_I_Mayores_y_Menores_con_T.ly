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
      instrumentName = \markup { \bold \normalsize "A.10" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 70
        \key g \major
        \time 3/4
        <a, g c' b'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Am9 → D13" } <fis c' b'>4._\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | <b, d b fis'>2_\markup { \tiny \italic \bold "P-m-a-c [T]" }^\markup { \sans \bold \small "Gmaj7 ([T])" } g'4-2_\markup { \italic \bold "c↑" } | <b, e d' g'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Em7 → A7" } <a, e cis' g'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | <d fis cis' a'>2._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Dmaj7" } | \break <a, fis c' e'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "F#m7b5 → B7(b9)" } <b, dis c' fis'>4._\markup { \tiny \italic \bold "P-m-a-c [T]" } | <b, g d' fis'>2._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Em9" } | <a, e c' g'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Am7 → D7(b9)" } <a, dis c' fis'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | <b, e a g'>2._\markup { \tiny \italic \bold "P-m-a-c [T]" }^\markup { \sans \bold \small "G6/9 ([T])" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <a,\4 g\3 c'\2 b'\1>4. <fis\3 c'\2 b'\1>4. | <b,\4 d\3 b\2 fis'\1>2 <g'\1>4 | <b,\4 e\3 d'\2 g'\1>4. <a,\4 e\3 cis'\2 g'\1>4. | <d\4 fis\3 cis'\2 a'\1>2. | <a,\4 fis\3 c'\2 e'\1>4. <b,\4 dis\3 c'\2 fis'\1>4. | <b,\4 g\3 d'\2 fis'\1>2. | <a,\4 e\3 c'\2 g'\1>4. <a,\4 dis\3 c'\2 fis'\1>4. | <b,\4 e\3 a\2 g'\1>2. | \bar "|."
      }
    >>
    
  >>
  \layout {
    \context {
      \Voice
      \override TupletBracket.direction = #DOWN
    }
    \context {
      \TabStaff
      \revert TimeSignature.stencil
    }
    \context {
      \TabVoice
      \override TextScript.stencil = #ly:text-interface::print
      \override TextScript.direction = #UP
      \override TextScript.staff-padding = #0.9
    }
  }
}
