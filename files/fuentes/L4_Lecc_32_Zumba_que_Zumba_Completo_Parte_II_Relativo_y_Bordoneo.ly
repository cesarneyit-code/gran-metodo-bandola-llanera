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
      instrumentName = \markup { \bold \normalsize "32" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 88
        \key d \minor
        \time 3/4
        <c e c' bes'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "C7" } c''8-4\downbow bes'8-2\upbow a'4-1\downbow | <c f c' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "F (III Mayor)" } c''4-4_\markup { \italic \bold "c↑>" } e''4-4\downbow-> | d''8-4\downbow^\markup { \sans \bold \small "Bb" } c''8-2\upbow bes'8^\markup { \tiny \bold "-1" }\downbow a'8^\markup { \tiny \bold "-1" }\upbow d'4-2\downbow^\markup { \tiny \italic "ap." } | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } e'8-3\downbow a'8-1\upbow cis''4-4\downbow-> | \break d8\downbow^\markup { \sans \bold \small "Dm (Bordoneo)" } d8-4\upbow c8-2\downbow bes,8-1\upbow a,4\downbow^\markup { \tiny \italic "ap." } | d8-4\downbow^\markup { \sans \bold \small "Gm" } g8-4\upbow f8-2\downbow e8-1\upbow d4\downbow^\markup { \tiny \italic "ap." } | a,8\downbow^\markup { \sans \bold \small "A7" } bes,8-1\upbow cis8-4\downbow e8-1\upbow cis'4-3\downbow^\markup { \tiny \italic "ap." } | d''4-4\downbow->^\markup { \sans \bold \small "Dm (Corte)" } <a f' d''>2_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <c\4 e\3 c'\2 bes'\1>4 <c''\1>8 <bes'\1>8 <a'\1>4 | <c\4 f\3 c'\2 a'\1>4 <c''\1>4 <e''\1>4 | <d''\1>8 <c''\1>8 <bes'\1>8 <a'\1>8 <d'\2>4 | <a,\4>4 <e'\2>8 <a'\1>8 <cis''\1>4 | <d\3>8 <d\4>8 <c\4>8 <bes,\4>8 <a,\4>4 | <d\4>8 <g\3>8 <f\3>8 <e\3>8 <d\3>4 | <a,\4>8 <bes,\4>8 <cis\4>8 <e\3>8 <cis'\2>4 | <d''\1>4 <a\3 f'\2 d''\1>2 | \bar "|."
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
