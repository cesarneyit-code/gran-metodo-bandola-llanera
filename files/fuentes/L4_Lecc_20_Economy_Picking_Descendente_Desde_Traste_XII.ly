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
      instrumentName = \markup { \bold \normalsize "20" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 74
        \key e \minor
        \time 6/8
        e''8-4\upbow->^\markup { \sans \bold \small "Em (Traste XII ↘)" } d''8-2\downbow c''8-1\upbow^\markup { \tiny \italic "press" } g'8-4\upbow fis'8-3\downbow e'8-1\upbow^\markup { \tiny \italic "press" } | b8-4\upbow^\markup { \sans \bold \small "Am → B7" } a8-2\downbow g8-1\upbow^\markup { \tiny \italic "press" } e8-3\upbow dis8-2\downbow e8-3\upbow-> | g'8-2\upbow->^\markup { \sans \bold \small "Em (Pos. II)" } fis'8-1\downbow e'8\upbow^\markup { \tiny \italic "press" } c'8-2\upbow b8-1\downbow a8\upbow^\markup { \tiny \italic "press" } | e8-2\upbow^\markup { \sans \bold \small "B7 → Em" } dis8-1\downbow e8-2\upbow b,4.-1\downbow^\markup { \tiny \italic "ap." } | \break d''8-4\upbow->^\markup { \sans \bold \small "G" } c''8-2\downbow b'8-1\upbow^\markup { \tiny \italic "press" } g'8-4\upbow fis'8-3\downbow e'8-1\upbow^\markup { \tiny \italic "press" } | b8-3\upbow^\markup { \sans \bold \small "D7 → G" } a8-1\downbow g8^\markup { \tiny \bold "-1" }\upbow a4.\downbow^\markup { \tiny \italic "ap." } | a'8-4\upbow->^\markup { \sans \bold \small "Am → B7" } g'8-2\downbow fis'8-1\upbow^\markup { \tiny \italic "press" } cis'8-3\upbow b8-1\downbow fis'8-2\upbow-> | e'8\downbow->^\markup { \sans \bold \small "Em" } b8-1\upbow e8-1\downbow <b, e a e'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <e''\1>8 <d''\1>8 <c''\1>8 <g'\2>8 <fis'\2>8 <e'\2>8 | <b\3>8 <a\3>8 <g\3>8 <e\4>8 <dis\4>8 <e\4>8 | <g'\1>8 <fis'\1>8 <e'\1>8 <c'\2>8 <b\2>8 <a\2>8 | <e\3>8 <dis\3>8 <e\3>8 <b,\4>4. | <d''\1>8 <c''\1>8 <b'\1>8 <g'\2>8 <fis'\2>8 <e'\2>8 | <b\3>8 <a\3>8 <g\3>8 <a\2>4. | <a'\1>8 <g'\1>8 <fis'\1>8 <cis'\2>8 <b\2>8 <fis'\1>8 | <e'\1>8 <b\2>8 <e\3>8 <b,\4 e\3 a\2 e'\1>4. | \bar "|."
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
