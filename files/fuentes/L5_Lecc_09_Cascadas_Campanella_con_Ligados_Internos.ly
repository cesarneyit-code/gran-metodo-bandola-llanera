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
      instrumentName = \markup { \bold \normalsize "9" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 76
        \key g \major
        \time 3/4
        g8-4\downbow^\markup { \sans \bold \small "G" } a8_\markup { \italic \bold "m↑" }(^\markup { \tiny \bold "H" } b8)-1 e'8_\markup { \italic \bold "c↑" } d'4-4_\markup { \italic \bold "a↑>" } | c8-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "C" } c'8-3_\markup { \italic \bold "m↑" }(^\markup { \tiny \bold "P.O." } a8) e'8_\markup { \italic \bold "c↑" } g'4-3_\markup { \italic \bold "c↑>" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Am7" } b8-1_\markup { \italic \bold "m↑" }(^\markup { \tiny \bold "H" } c'8)-2 e'8_\markup { \italic \bold "c↑" } a'4-4_\markup { \italic \bold "c↑>" } | d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D7" } g'8-2_\markup { \italic \bold "a↑" }(^\markup { \tiny \bold "P.O." } fis'8)-1 a8_\markup { \italic \bold "m↑" } fis4-3\downbow^\markup { \tiny \italic "ap." } | \break b,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em" } a8_\markup { \italic \bold "m↑" }(^\markup { \tiny \bold "H" } b8)-2 e'8_\markup { \italic \bold "c↑" } g'4-3_\markup { \italic \bold "c↑>" } | c8-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "C → A7" } c'8-3_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "c↑" } a,8\downbow^\markup { \tiny \italic "ap." } cis'4-3_\markup { \italic \bold "m↑>" } | d8\downbow^\markup { \sans \bold \small "G/D → D7" } d'8-4_\markup { \italic \bold "m↑" }(^\markup { \tiny \bold "P.O." } b8)-1 e'8_\markup { \italic \bold "c↑" } fis'4-1_\markup { \italic \bold "a↑>" } | g4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G" } <b, d b g'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <g\3>8 <a\2>8( <b\2>8) <e'\1>8 <d'\2>4 | <c\4>8 <c'\2>8( <a\2>8) <e'\1>8 <g'\1>4 | <a,\4>8 <b\2>8( <c'\2>8) <e'\1>8 <a'\1>4 | <d\3>8 <g'\1>8( <fis'\1>8) <a\2>8 <fis\3>4 | <b,\4>8 <a\2>8( <b\2>8) <e'\1>8 <g'\1>4 | <c\4>8 <c'\2>8 <e'\1>8 <a,\4>8 <cis'\2>4 | <d\3>8 <d'\2>8( <b\2>8) <e'\1>8 <fis'\1>4 | <g\3>4 <b,\4 d\3 b\2 g'\1>2 | \bar "|."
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
