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
      instrumentName = \markup { \bold \normalsize "3" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 62
        \key d \major
        \time 3/4
        <d fis d' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "D → Dsus4 → D" } <d g d' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } <d fis d' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | <d g d' b'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Gmaj7 → Em7" } a'8-1_\markup { \italic \bold "c↑" } <b, e d' g'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | <a, e d' g'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "A7sus4 → A7" } <a, e cis' g'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | <d fis d' fis'>2._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "D" } | \break <b, fis b a'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Bm7 → E7" } gis'8-3_\markup { \italic \bold "c↑" } <b, e b gis'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | <a, e cis' a'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "A → D7" } g'8-2_\markup { \italic \bold "a↑" } <a, fis c' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | <b, d b g'>4_\markup { \tiny \italic \bold "P-m-a-c [T]" }^\markup { \sans \bold \small "G → A7" } <a, e d' e'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } <a, e cis' e'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | <d fis d' a'>2._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "D" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\4 fis\3 d'\2 a'\1>4 <d\4 g\3 d'\2 a'\1>4 <d\4 fis\3 d'\2 a'\1>4 | <d\4 g\3 d'\2 b'\1>4. <a'\1>8 <b,\4 e\3 d'\2 g'\1>4 | <a,\4 e\3 d'\2 g'\1>2 <a,\4 e\3 cis'\2 g'\1>4 | <d\4 fis\3 d'\2 fis'\1>2. | <b,\4 fis\3 b\2 a'\1>4. <gis'\1>8 <b,\4 e\3 b\2 gis'\1>4 | <a,\4 e\3 cis'\2 a'\1>4. <g'\1>8 <a,\4 fis\3 c'\2 a'\1>4 | <b,\4 d\3 b\2 g'\1>4 <a,\4 e\3 d'\2 e'\1>4 <a,\4 e\3 cis'\2 e'\1>4 | <d\4 fis\3 d'\2 a'\1>2. | \bar "|."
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
