\version "2.24.4"
#(set-global-staff-size 15.6)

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
      instrumentName = \markup { \bold \normalsize "X" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 80
        \key g \major
        \time 6/8
        \mark \markup { \box \bold \small "Allegro fluido" } b,8-1\downbow^\markup { \tiny \italic "press" }^\markup { \sans \bold \small "G" } d8\downbow b8-1\upbow^\markup { \tiny \bold "USX↗" } e'8\downbow g'8-2\upbow b'8-4\downbow-> | c''8-4\downbow->^\markup { \sans \bold \small "C" } b'8-3\upbow a'8-1\downbow g'8^\markup { \tiny \bold "-1" }\upbow^\markup { \tiny \bold "USX↗" } d'8-3\downbow c'8-1\upbow | fis8-1\downbow^\markup { \sans \bold \small "D7" } a8-4\upbow^\markup { \tiny \bold "USX↗" } d'8-1\downbow e'8-3\upbow^\markup { \tiny \bold "USX↗" } a'8-1\downbow c''8-4\upbow-> | b'8-1\downbow->^\markup { \sans \bold \small "G" } g'8-4\upbow b8-3\downbow <g d' b'>4._\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \break e''8-4\upbow->^\markup { \sans \bold \small "Em (Pos. XII)" } d''8-2\downbow b'8^\markup { \tiny \bold "-1" }\upbow^\markup { \tiny \bold "USX↗" } g'8-4\downbow e'8-1\upbow b8-3\downbow | a,8\downbow^\markup { \sans \bold \small "Am7 → D7" } e8-1\downbow c'8-2\upbow d8\downbow fis'8-1\upbow a'8-4\downbow-> | <d' b'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "G → E7" } g'8-1_\markup { \italic \bold "a↑" } <b gis'>4._\markup { \tiny \italic \bold "P+a↑" } | a'8-4\downbow^\markup { \sans \bold \small "Am7 → D7" } g'8-2\upbow fis'8-1\downbow e'8\upbow c'8-2\downbow a8\upbow | \break b,8-1\downbow^\markup { \sans \bold \small "G (Crosspicking)" } d8\downbow a8\upbow g8-4\downbow g'8-2\upbow a8\downbow | c8-2\downbow^\markup { \sans \bold \small "C → A7" } e8-1\downbow e'8\upbow a,8\downbow cis'8-3_\markup { \italic \bold "m↑" } g'8-2_\markup { \italic \bold "c↑>" } | d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G/D → D7" } b'8-4_\markup { \italic \bold "c↑>" } a'8-2_\markup { \italic \bold "a↑" } g'8-2\downbow fis'8-1\upbow c'8-2\downbow | g'8-2\downbow->^\markup { \sans \bold \small "G" } a8\upbow g8-4\downbow^\markup { \tiny \italic "ap." } <b, d b g'>4._\markup { \tiny \italic \bold "P-m-a-c [T]" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <b,\4>8 <d\3>8 <b\2>8 <e'\1>8 <g'\1>8 <b'\1>8 | <c''\1>8 <b'\1>8 <a'\1>8 <g'\1>8 <d'\2>8 <c'\2>8 | <fis\3>8 <a\3>8 <d'\2>8 <e'\2>8 <a'\1>8 <c''\1>8 | <b'\1>8 <g'\2>8 <b\3>8 <g\3 d'\2 b'\1>4. | <e''\1>8 <d''\1>8 <b'\1>8 <g'\2>8 <e'\2>8 <b\3>8 | <a,\4>8 <e\3>8 <c'\2>8 <d\3>8 <fis'\1>8 <a'\1>8 | <d'\2 b'\1>4 <g'\1>8 <b\2 gis'\1>4. | <a'\1>8 <g'\1>8 <fis'\1>8 <e'\1>8 <c'\2>8 <a\2>8 | <b,\4>8 <d\3>8 <a\2>8 <g\3>8 <g'\1>8 <a\2>8 | <c\4>8 <e\3>8 <e'\1>8 <a,\4>8 <cis'\2>8 <g'\1>8 | <d\3>8 <b'\1>8 <a'\1>8 <g'\1>8 <fis'\1>8 <c'\2>8 | <g'\1>8 <a\2>8 <g\3>8 <b,\4 d\3 b\2 g'\1>4. | \bar "|."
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
