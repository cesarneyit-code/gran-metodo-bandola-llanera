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
      instrumentName = \markup { \bold \normalsize "40" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 86
        \key bes \major
        \time 3/4
        <d g d' bes'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Gm (CV)" } a'8-1\downbow g'8^\markup { \tiny \bold "-1" }\upbow d'4-3\downbow | fis4-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D7" } c'8-1\downbow fis'8-1\upbow a'4-4\downbow-> | g'4-1\downbow^\markup { \sans \bold \small "Gm → F7" } c'4-1\downbow <c f d' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | d4-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bb (Pos. III)" } <f c' bes'>2_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \break bes,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bb" } <bes f'>4_\markup { \tiny \italic \bold "P+a↑" } c'4^\markup { \tiny \bold "-3" }\downbow | a'8-3\downbow(^\markup { \tiny \bold "P.O." }^\markup { \sans \bold \small "F7 (CIII)" } g'8)-1 f'4^\markup { \tiny \bold "-1" }\downbow c'4-3\downbow | c4-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Cm → D7" } g8-4\downbow fis8-3\upbow c'4-2\downbow | g4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Gm" } <bes, d bes g'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\4 g\3 d'\2 bes'\1>4 <a'\1>8 <g'\1>8 <d'\2>4 | <fis\3>4 <c'\2>8 <fis'\1>8 <a'\1>4 | <g'\1>4 <c'\2>4 <c\4 f\3 d'\2 a'\1>4 | <d\4>4 <f\3 c'\2 bes'\1>2 | <bes,\4>4 <bes\2 f'\1>4 <c'\2>4 | <a'\1>8( <g'\1>8) <f'\1>4 <c'\2>4 | <c\4>4 <g\3>8 <fis\3>8 <c'\2>4 | <g\3>4 <bes,\4 d\3 bes\2 g'\1>2 | \bar "|."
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
