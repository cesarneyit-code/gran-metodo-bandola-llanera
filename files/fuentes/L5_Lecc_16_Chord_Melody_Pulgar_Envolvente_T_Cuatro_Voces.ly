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
      instrumentName = \markup { \bold \normalsize "16" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 72
        \key g \major
        \time 3/4
        <b, d b g'>4_\markup { \tiny \italic \bold "P-m-a-c [T]" }^\markup { \sans \bold \small "G ([T] en Tr.2)" } a'4-4_\markup { \italic \bold "c↑>" } g'4-2_\markup { \italic \bold "a↑" } | <b, f b f'>4_\markup { \tiny \italic \bold "P-m-a-c [T]" }^\markup { \sans \bold \small "G7/B → C" } <c e c' e'>4_\markup { \tiny \italic \bold "P-m-a-c [T]" } g'4-3_\markup { \italic \bold "c↑>" } | <a, fis c' e'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "F#m7b5 → B7 ([T])" } <b, dis b fis'>4_\markup { \tiny \italic \bold "P-m-a-c [T]" } a'4-4_\markup { \italic \bold "c↑>" } | <b, e a g'>2_\markup { \tiny \italic \bold "P-m-a-c [T]" }^\markup { \sans \bold \small "Em" } e'4_\markup { \italic \bold "a↑" } | \break <a, e c' g'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Am7 → D7/F#" } a'4-4_\markup { \italic \bold "c↑>" } <fis c' fis'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | <b, d a g'>4_\markup { \tiny \italic \bold "P-m-a-c [T]" }^\markup { \sans \bold \small "G → E7 ([T])" } <b, e b gis'>2_\markup { \tiny \italic \bold "P-m-a-c [T]" } | <a, e c' e'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Am7 → D7" } fis'4-1_\markup { \italic \bold "a↑" } <d c' fis'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | g'4-2_\markup { \italic \bold "c↑>" }^\markup { \sans \bold \small "G" } <b, d b g'>2_\markup { \tiny \italic \bold "P-m-a-c [T]" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <b,\4 d\3 b\2 g'\1>4 <a'\1>4 <g'\1>4 | <b,\4 f\3 b\2 f'\1>4 <c\4 e\3 c'\2 e'\1>4 <g'\1>4 | <a,\4 fis\3 c'\2 e'\1>4 <b,\4 dis\3 b\2 fis'\1>4 <a'\1>4 | <b,\4 e\3 a\2 g'\1>2 <e'\1>4 | <a,\4 e\3 c'\2 g'\1>4 <a'\1>4 <fis\3 c'\2 fis'\1>4 | <b,\4 d\3 a\2 g'\1>4 <b,\4 e\3 b\2 gis'\1>2 | <a,\4 e\3 c'\2 e'\1>4 <fis'\1>4 <d\3 c'\2 fis'\1>4 | <g'\1>4 <b,\4 d\3 b\2 g'\1>2 | \bar "|."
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
