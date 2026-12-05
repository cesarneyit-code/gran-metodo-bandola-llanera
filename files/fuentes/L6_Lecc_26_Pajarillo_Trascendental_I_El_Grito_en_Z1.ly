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
      instrumentName = \markup { \bold \normalsize "26" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 84
        \key d \minor
        \time 6/8
        d8\downbow^\markup { \sans \bold \small "Dm (Grito Z1)" } d''4-3\downbow^\markup { \box \tiny \bold "Z1" } d''4.-3_\markup { \italic \bold "c↑>" } | d''8-3\downbow->^\markup { \sans \bold \small "Gm" } e''8-4\upbow d''8-3\downbow c''8-1\upbow bes'8^\markup { \tiny \bold "-1" }\downbow a'8^\markup { \tiny \bold "-1" }\upbow | cis''4-4\downbow^\markup { \box \tiny \bold "Z1" }^\markup { \sans \bold \small "A7" } a'8-1\upbow g'8-2\downbow f'8-1\upbow e'8\downbow | cis'8-3\downbow^\markup { \sans \bold \small "A7 → Dm" } c'8-2\upbow a8\downbow d4.\downbow^\markup { \tiny \italic "ap." } | \break <a f' d''>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" }^\markup { \sans \bold \small "Dm" } d''8-4\downbow c''8-2\upbow bes'8^\markup { \tiny \bold "-1" }\downbow a'8-1\upbow | <g d' bes'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" }^\markup { \sans \bold \small "Gm" } d''8-4_\markup { \italic \bold "c↑>" } bes'8-2\downbow g'8^\markup { \tiny \bold "-1" }\upbow d'8-3\downbow | a,8\downbow^\markup { \sans \bold \small "A7" } e8-1\downbow cis'8-3\upbow a'8-4\downbow-> g'8-2\upbow e'8\downbow | d'8-4\downbow^\markup { \sans \bold \small "Dm" } d4\downbow^\markup { \tiny \italic "ap." } <d a f' a'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\3>8 <d''\1>4 <d''\1>4. | <d''\1>8 <e''\1>8 <d''\1>8 <c''\1>8 <bes'\1>8 <a'\1>8 | <cis''\1>4 <a'\1>8 <g'\1>8 <f'\1>8 <e'\1>8 | <cis'\2>8 <c'\2>8 <a\2>8 <d\3>4. | <a\3 f'\2 d''\1>4 <d''\1>8 <c''\1>8 <bes'\1>8 <a'\1>8 | <g\3 d'\2 bes'\1>4 <d''\1>8 <bes'\1>8 <g'\1>8 <d'\2>8 | <a,\4>8 <e\3>8 <cis'\2>8 <a'\1>8 <g'\1>8 <e'\1>8 | <d'\2>8 <d\3>4 <d\4 a\3 f'\2 a'\1>4. | \bar "|."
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
