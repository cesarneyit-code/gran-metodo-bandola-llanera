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
      instrumentName = \markup { \bold \normalsize "5" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 76
        \key d \minor
        \time 3/4
        <d a f' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Dm (CV)" } bes'8-2\downbow a'8-1\upbow d''4-4\downbow-> | <g d' bes'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" }^\markup { \sans \bold \small "Gm (Escuadra V)" } d''4-4_\markup { \italic \bold "c↑>" } bes'4-2_\markup { \italic \bold "a↑" } | <a g' cis''>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" }^\markup { \sans \bold \small "A7 (Escuadra IX)" } e''4-4_\markup { \italic \bold "c↑>" } cis''4-2_\markup { \italic \bold "a↑" } | d''2-3\downbow->^\markup { \sans \bold \small "Dm" } d4\downbow^\markup { \tiny \italic "ap." } | \break <g d' bes'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" }^\markup { \sans \bold \small "C7 → F" } c''4-4_\markup { \italic \bold "c↑>" } <f d' a'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | <g d' bes'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" }^\markup { \sans \bold \small "Gm → Bb" } a'8-1\downbow g'8^\markup { \tiny \bold "-1" }\upbow d'4-4\downbow^\markup { \tiny \italic "ap." } | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } cis'8-1\downbow e'8-4\upbow cis''4-4\downbow-> | d''4-4\downbow->^\markup { \sans \bold \small "Dm" } <a f' d''>2_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\4 a\3 f'\2 a'\1>4 <bes'\1>8 <a'\1>8 <d''\1>4 | <g\3 d'\2 bes'\1>4 <d''\1>4 <bes'\1>4 | <a\3 g'\2 cis''\1>4 <e''\1>4 <cis''\1>4 | <d''\1>2 <d\3>4 | <g\3 d'\2 bes'\1>4 <c''\1>4 <f\3 d'\2 a'\1>4 | <g\3 d'\2 bes'\1>4 <a'\1>8 <g'\1>8 <d'\2>4 | <a,\4>4 <cis'\2>8 <e'\2>8 <cis''\1>4 | <d''\1>4 <a\3 f'\2 d''\1>2 | \bar "|."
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
