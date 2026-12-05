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
      instrumentName = \markup { \bold \normalsize "19" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 74
        \key g \major
        \time 6/8
        b,8-1\downbow^\markup { \sans \bold \small "G (Economy ↗)" } c8-2\upbow d8-4\downbow^\markup { \tiny \italic "press" } e8-1\downbow fis8-3\upbow g8-4\downbow^\markup { \tiny \italic "press" } | a8\downbow^\markup { \sans \bold \small "C → D7" } b8-1\upbow c'8-2\downbow^\markup { \tiny \italic "press" } e'8\downbow fis'8-1\upbow g'8-2\downbow-> | fis8-1\downbow^\markup { \sans \bold \small "G (Pos. V)" } g8-2\upbow a8-4\downbow^\markup { \tiny \italic "press" } d'8-1\downbow e'8-3\upbow fis'8-4\downbow^\markup { \tiny \italic "press" } | a'8-1\downbow^\markup { \sans \bold \small "D7 → G" } b'8-3\upbow c''8-4\downbow b'4.-3\downbow-> | \break b,8-1\downbow^\markup { \sans \bold \small "Em" } c8-2\upbow d8-4\downbow^\markup { \tiny \italic "press" } e8-1\downbow fis8-3\upbow g8-4\downbow^\markup { \tiny \italic "press" } | b8-1\downbow^\markup { \sans \bold \small "Am → D7" } c'8-2\upbow d'8-4\downbow^\markup { \tiny \italic "press" } fis'8-1\downbow g'8-2\upbow a'8-4\downbow-> | g'8-2\downbow^\markup { \sans \bold \small "G → D7" } fis'8-1\upbow e'8\downbow^\markup { \tiny \bold "DSX↘" } c'8-2\upbow b8-1\downbow a8\upbow | g8-4\downbow^\markup { \sans \bold \small "G" } a8_\markup { \italic \bold "m↑" } g'8-2_\markup { \italic \bold "c↑>" } <b, d b g'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <b,\4>8 <c\4>8 <d\4>8 <e\3>8 <fis\3>8 <g\3>8 | <a\2>8 <b\2>8 <c'\2>8 <e'\1>8 <fis'\1>8 <g'\1>8 | <fis\3>8 <g\3>8 <a\3>8 <d'\2>8 <e'\2>8 <fis'\2>8 | <a'\1>8 <b'\1>8 <c''\1>8 <b'\1>4. | <b,\4>8 <c\4>8 <d\4>8 <e\3>8 <fis\3>8 <g\3>8 | <b\2>8 <c'\2>8 <d'\2>8 <fis'\1>8 <g'\1>8 <a'\1>8 | <g'\1>8 <fis'\1>8 <e'\1>8 <c'\2>8 <b\2>8 <a\2>8 | <g\3>8 <a\2>8 <g'\1>8 <b,\4 d\3 b\2 g'\1>4. | \bar "|."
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
