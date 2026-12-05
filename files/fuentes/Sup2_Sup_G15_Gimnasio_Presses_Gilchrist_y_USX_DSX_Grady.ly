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
      instrumentName = \markup { \bold \normalsize "G.15" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 74
        \key g \major
        \time 6/8
        b,8-1\downbow^\markup { \tiny \italic "press" }^\markup { \sans \bold \small "G (Presses)" } d8\downbow a8\upbow g8-4\downbow^\markup { \tiny \italic "press" } a8\downbow g'8-2\upbow | g'8-2\downbow^\markup { \sans \bold \small "C (USX↗)" } e'8\upbow^\markup { \tiny \bold "USX↗" } c'8-2\downbow a8\upbow^\markup { \tiny \bold "USX↗" } e8-1\downbow d8\upbow^\markup { \tiny \bold "USX↗" } | a,8\downbow^\markup { \sans \bold \small "D7 (DSX↘)" } b,8-1\upbow c8-2\downbow^\markup { \tiny \bold "DSX↘" } d8\upbow e8-1\downbow fis8-3\upbow | a8\downbow^\markup { \sans \bold \small "G" } b8-1\upbow^\markup { \tiny \bold "USX↗" } e'8\downbow g'4.-2\upbow-> | \break b,8-1\downbow^\markup { \tiny \italic "press" }^\markup { \sans \bold \small "Em (Press + USX)" } e8-1\downbow b8-1\upbow^\markup { \tiny \bold "USX↗" } e'8\downbow g'8-2\upbow b'8-4\downbow-> | a'8-4\downbow^\markup { \sans \bold \small "Am → D7" } fis'8-1\upbow^\markup { \tiny \bold "USX↗" } c'8-2\downbow a8\upbow^\markup { \tiny \bold "USX↗" } fis8-3\downbow d8\upbow | g8-4\downbow^\markup { \tiny \italic "press" }^\markup { \sans \bold \small "G → D7" } a8\downbow g'8-2\upbow fis'8-1\downbow e'8\upbow c'8-2\downbow | g8-4\downbow^\markup { \sans \bold \small "G" } a8_\markup { \italic \bold "m↑" } g'8-2_\markup { \italic \bold "c↑>" } <b, d b g'>4._\markup { \tiny \italic \bold "P-m-a-c [T]" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <b,\4>8 <d\3>8 <a\2>8 <g\3>8 <a\2>8 <g'\1>8 | <g'\1>8 <e'\1>8 <c'\2>8 <a\2>8 <e\3>8 <d\3>8 | <a,\4>8 <b,\4>8 <c\4>8 <d\3>8 <e\3>8 <fis\3>8 | <a\2>8 <b\2>8 <e'\1>8 <g'\1>4. | <b,\4>8 <e\3>8 <b\2>8 <e'\1>8 <g'\1>8 <b'\1>8 | <a'\1>8 <fis'\1>8 <c'\2>8 <a\2>8 <fis\3>8 <d\3>8 | <g\3>8 <a\2>8 <g'\1>8 <fis'\1>8 <e'\1>8 <c'\2>8 | <g\3>8 <a\2>8 <g'\1>8 <b,\4 d\3 b\2 g'\1>4. | \bar "|."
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
