\version "2.24.4"
#(set-global-staff-size 17.6)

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
      instrumentName = \markup { \bold \normalsize "15" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 76
        \key d \minor
        \time 3/4
        <d a f'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" }^\markup { \sans \bold \small "Dm (Destaca la voz aguda)" } <d a g'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } <d a f' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | <d g d' bes'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Gm (CV)" } <d g d' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | <c e c' g'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "C → F" } f'4-1_\markup { \italic \bold "a↑" } <c f a f'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | <a, e cis' g'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "A7" } e'4_\markup { \italic \bold "c↑" } <a, e b e'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \break <d a f' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Dm → D7/F#" } c''4-4_\markup { \italic \bold "c↑" } <fis d' c''>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | <d g d' bes'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Gm (CV)" } a'4-1_\markup { \italic \bold "c↑" } <g c' g'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | <a, f d' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Dm/A → A7" } <a, e cis' g'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } e'4_\markup { \italic \bold "c↑" } | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } <d a f' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3 a\2 f'\1>4 <d\3 a\2 g'\1>4 <d\4 a\3 f'\2 a'\1>4 | <d\4 g\3 d'\2 bes'\1>2 <d\4 g\3 d'\2 a'\1>4 | <c\4 e\3 c'\2 g'\1>4 <f'\1>4 <c\4 f\3 a\2 f'\1>4 | <a,\4 e\3 cis'\2 g'\1>4 <e'\1>4 <a,\4 e\3 b\2 e'\1>4 | <d\4 a\3 f'\2 a'\1>4 <c''\1>4 <fis\3 d'\2 c''\1>4 | <d\4 g\3 d'\2 bes'\1>4 <a'\1>4 <g\3 c'\2 g'\1>4 | <a,\4 f\3 d'\2 a'\1>4 <a,\4 e\3 cis'\2 g'\1>4 <e'\1>4 | <d\3>4 <d\4 a\3 f'\2 a'\1>2 | \bar "|."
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
