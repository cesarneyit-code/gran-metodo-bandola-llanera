\version "2.24.4"
#(set-global-staff-size 15.8)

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
      instrumentName = \markup { \bold \normalsize "34" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 78
        \key e \minor
        \time 6/8
        b,8-1\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "Em" } e8-1\upbow b'8-4_\markup { \italic \bold "c↑>" } g'8-1\downbow e'8\upbow^\markup { \tiny \bold "USX↗" } b8-1\downbow | b,8-2\downbow^\markup { \tiny \italic "press" }^\markup { \sans \bold \small "B7" } dis8-1\downbow b8-2_\markup { \italic \bold "a↑" } b'8-4_\markup { \italic \bold "c↑>" } fis'8-1_\markup { \italic \bold "a↑" } b8-1_\markup { \italic \bold "m↑" } | e8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em → D7" } e'8_\markup { \italic \bold "a↑" } g'8-2_\markup { \italic \bold "c↑>" } d8\downbow c'8-2_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "c↑>" } | <g d' b'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" }^\markup { \sans \bold \small "G (Relativo Mayor)" } d''8-4_\markup { \italic \bold "c↑>" } b'4.-2_\markup { \italic \bold "a↑>" } | \break fis8-3\downbow^\markup { \sans \bold \small "F#7 → B7" } cis'8-3_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "a↑>" } b,8-2\downbow dis8-1_\markup { \italic \bold "m↑" } fis'8-3_\markup { \italic \bold "c↑>" } | e''8-4\upbow->^\markup { \sans \bold \small "Em (Pos. VII-XII)" } d''8-2\downbow b'8^\markup { \tiny \bold "-1" }\upbow^\markup { \tiny \bold "USX↗" } g'8-4\downbow e'8-1\upbow b8-3\downbow | a,8\downbow^\markup { \sans \bold \small "Am → B7" } e8-1\upbow c'8-2\downbow b,8-2\downbow dis8-1_\markup { \italic \bold "m↑" } fis'8-3_\markup { \italic \bold "c↑>" } | e'8\downbow->^\markup { \sans \bold \small "Em" } b8-1\upbow e8-1\downbow <b, e a e'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <b,\4>8 <e\3>8 <b'\1>8 <g'\1>8 <e'\1>8 <b\2>8 | <b,\4>8 <dis\3>8 <b\2>8 <b'\1>8 <fis'\1>8 <b\2>8 | <e\3>8 <e'\1>8 <g'\1>8 <d\3>8 <c'\2>8 <fis'\1>8 | <g\3 d'\2 b'\1>4 <d''\1>8 <b'\1>4. | <fis\3>8 <cis'\2>8 <fis'\1>8 <b,\4>8 <dis\3>8 <fis'\1>8 | <e''\1>8 <d''\1>8 <b'\1>8 <g'\2>8 <e'\2>8 <b\3>8 | <a,\4>8 <e\3>8 <c'\2>8 <b,\4>8 <dis\3>8 <fis'\1>8 | <e'\1>8 <b\2>8 <e\3>8 <b,\4 e\3 a\2 e'\1>4. | \bar "|."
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
