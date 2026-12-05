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
      instrumentName = \markup { \bold \normalsize "E.16" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 72
        \key d \major
        \time 3/4
        \mark \markup { \box \bold \small "Terceras" } <d' fis'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "D (↗ Pos. IX)" } <e' g'>4_\markup { \tiny \italic \bold "P+a↑" } <fis' a'>4_\markup { \tiny \italic \bold "P+a↑" } | <g' b'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "G → A7" } <a' cis''>4_\markup { \tiny \italic \bold "P+a↑" } <g' b'>4_\markup { \tiny \italic \bold "P+a↑" } | <fis' a'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "D → A7" } <e' g'>4_\markup { \tiny \italic \bold "P+a↑" } <cis' e'>4_\markup { \tiny \italic \bold "P+a↑" } | <d' fis'>2_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "D" } d4\downbow^\markup { \tiny \italic "ap." } | \break \mark \markup { \box \bold \small "Sextas" } <a fis'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "D → G" } <b g'>4_\markup { \tiny \italic \bold "P+a↑" } <cis' a'>4_\markup { \tiny \italic \bold "P+a↑" } | <d' b'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "D → A7" } <e' cis''>4_\markup { \tiny \italic \bold "P+a↑" } <fis' d''>4_\markup { \tiny \italic \bold "P+a↑" } | <e' cis''>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "G → A7" } <d' b'>4_\markup { \tiny \italic \bold "P+a↑" } <cis' a'>4_\markup { \tiny \italic \bold "P+a↑" } | <a fis'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "D" } <d fis d' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d'\2 fis'\1>4 <e'\2 g'\1>4 <fis'\2 a'\1>4 | <g'\2 b'\1>4 <a'\2 cis''\1>4 <g'\2 b'\1>4 | <fis'\2 a'\1>4 <e'\2 g'\1>4 <cis'\2 e'\1>4 | <d'\2 fis'\1>2 <d\3>4 | <a\2 fis'\1>4 <b\2 g'\1>4 <cis'\2 a'\1>4 | <d'\2 b'\1>4 <e'\2 cis''\1>4 <fis'\2 d''\1>4 | <e'\2 cis''\1>4 <d'\2 b'\1>4 <cis'\2 a'\1>4 | <a\2 fis'\1>4 <d\4 fis\3 d'\2 a'\1>2 | \bar "|."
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
