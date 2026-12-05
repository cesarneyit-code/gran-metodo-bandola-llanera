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
      instrumentName = \markup { \bold \normalsize "11" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 76
        \key g \major
        \time 6/8
        b,8-1\downbow^\markup { \tiny \italic "press" }^\markup { \sans \bold \small "G" } d8\downbow a8\upbow g8-4\downbow^\markup { \tiny \italic "press" } a8\downbow g'8-2\upbow | c8-2\downbow^\markup { \tiny \italic "press" }^\markup { \sans \bold \small "C" } e8-1\downbow c'8-3\upbow e8-1\downbow^\markup { \tiny \italic "press" } c'8-3\downbow e'8\upbow | d8\downbow^\markup { \tiny \italic "press" }^\markup { \sans \bold \small "D7" } c'8-2\downbow fis'8-1\upbow fis8-3\downbow^\markup { \tiny \italic "press" } c'8-2\downbow a'8-4\upbow-> | g8-4\downbow^\markup { \tiny \italic "press" }^\markup { \sans \bold \small "G" } a8\downbow g'8-2\upbow b'4.-4_\markup { \italic \bold "c↑>" } | \break b,8-1\downbow^\markup { \tiny \italic "press" }^\markup { \sans \bold \small "Em" } e8-1\downbow a8\upbow e8-1\downbow^\markup { \tiny \italic "press" } b8-2\downbow e'8\upbow | a,8\downbow^\markup { \tiny \italic "press" }^\markup { \sans \bold \small "Am7 → D7" } e8-1\downbow c'8-2\upbow d8\downbow^\markup { \tiny \italic "press" } a8\downbow fis'8-1\upbow | g8-4\downbow^\markup { \tiny \italic "press" }^\markup { \sans \bold \small "G → C → D7" } a8\downbow e'8\upbow c'8-2\downbow fis'8-1\upbow a8\downbow | g8-4\downbow^\markup { \sans \bold \small "G" } a8_\markup { \italic \bold "m↑" } g'8-2_\markup { \italic \bold "c↑>" } <b, d b g'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <b,\4>8 <d\3>8 <a\2>8 <g\3>8 <a\2>8 <g'\1>8 | <c\4>8 <e\3>8 <c'\2>8 <e\3>8 <c'\2>8 <e'\1>8 | <d\3>8 <c'\2>8 <fis'\1>8 <fis\3>8 <c'\2>8 <a'\1>8 | <g\3>8 <a\2>8 <g'\1>8 <b'\1>4. | <b,\4>8 <e\3>8 <a\2>8 <e\3>8 <b\2>8 <e'\1>8 | <a,\4>8 <e\3>8 <c'\2>8 <d\3>8 <a\2>8 <fis'\1>8 | <g\3>8 <a\2>8 <e'\1>8 <c'\2>8 <fis'\1>8 <a\2>8 | <g\3>8 <a\2>8 <g'\1>8 <b,\4 d\3 b\2 g'\1>4. | \bar "|."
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
