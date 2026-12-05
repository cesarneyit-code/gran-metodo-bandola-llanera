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
        \tempo 4 = 74
        \key g \major
        \time 2/4
        b,16-1\downbow^\markup { \sans \bold \small "G (I → XII)" } d16_\markup { \italic \bold "m↑" } b16-1_\markup { \italic \bold "a↑" } g'16-2_\markup { \italic \bold "c↑" } d'16-1\downbow b'16-3_\markup { \italic \bold "a↑" } d''8-4_\markup { \italic \bold "c↑>" } | e''16-4\downbow->^\markup { \sans \bold \small "C" } c''16-1\upbow g'16-3\downbow c'16-3\upbow e8-1\downbow^\markup { \tiny \italic "ap." } e'8_\markup { \italic \bold "c↑" } | a,16\downbow^\markup { \sans \bold \small "Am7 → D7" } e16-1_\markup { \italic \bold "m↑" } c'16-2_\markup { \italic \bold "a↑" } a'16-4_\markup { \italic \bold "c↑>" } d16\downbow c'16-2_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "a↑>" } | g8-4\downbow^\markup { \sans \bold \small "G" } a8_\markup { \italic \bold "m↑" } g'4-2_\markup { \italic \bold "c↑>" } | \break b,16-1\downbow^\markup { \sans \bold \small "Em (I → XII)" } e16-1_\markup { \italic \bold "m↑" } b16-1_\markup { \italic \bold "a↑" } g'16-2_\markup { \italic \bold "c↑" } b'16-1\downbow e''8.-4_\markup { \italic \bold "c↑>" } | d''16-4\downbow^\markup { \sans \bold \small "Bm7 → E7" } b'16-1\upbow e'8-1\downbow b,16-1\downbow e16-1_\markup { \italic \bold "m↑" } b16-1_\markup { \italic \bold "a↑" } gis'16-3_\markup { \italic \bold "c↑>" } | a,16\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Am7 → D7" } c'16-2_\markup { \italic \bold "m↑" } e'16_\markup { \italic \bold "a↑" } a'16-4_\markup { \italic \bold "c↑>" } d16\downbow c'16-2_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "a↑>" } | g8-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G" } g'8-2_\markup { \italic \bold "c↑>" } <b, d b g'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 2/4
        <b,\4>16 <d\3>16 <b\2>16 <g'\1>16 <d'\2>16 <b'\1>16 <d''\1>8 | <e''\1>16 <c''\1>16 <g'\2>16 <c'\3>16 <e\4>8 <e'\1>8 | <a,\4>16 <e\3>16 <c'\2>16 <a'\1>16 <d\3>16 <c'\2>16 <fis'\1>8 | <g\3>8 <a\2>8 <g'\1>4 | <b,\4>16 <e\3>16 <b\2>16 <g'\1>16 <b'\1>16 <e''\1>8. | <d''\1>16 <b'\1>16 <e'\2>8 <b,\4>16 <e\3>16 <b\2>16 <gis'\1>16 | <a,\4>16 <c'\2>16 <e'\1>16 <a'\1>16 <d\3>16 <c'\2>16 <fis'\1>8 | <g\3>8 <g'\1>8 <b,\4 d\3 b\2 g'\1>4 | \bar "|."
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
