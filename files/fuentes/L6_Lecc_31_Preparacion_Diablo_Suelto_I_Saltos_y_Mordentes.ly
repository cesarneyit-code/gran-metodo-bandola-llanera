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
      instrumentName = \markup { \bold \normalsize "31" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 84
        \key g \major
        \time 3/4
        b'8-3\downbow(^\markup { \tiny \bold "Mord." }^\markup { \sans \bold \small "G" } c''16-4 b'16)-3 a'8-1\upbow g'8^\markup { \tiny \bold "-1" }\downbow d'8-3\upbow b8-1\downbow | c'8-2\downbow^\markup { \sans \bold \small "D7" } fis'8-1_\markup { \italic \bold "c↑>" } a8_\markup { \italic \bold "m↑" } a'8-4_\markup { \italic \bold "c↑>" } fis4-3\downbow^\markup { \tiny \italic "ap." } | a'8-2\downbow(^\markup { \tiny \bold "Mord." }^\markup { \sans \bold \small "D7" } b'16-4 a'16)-2 g'8-1\upbow fis'8^\markup { \tiny \bold "-1" }\downbow c'8-2\upbow a8\downbow | b8-1\downbow^\markup { \sans \bold \small "G" } g'8-2_\markup { \italic \bold "c↑>" } a8_\markup { \italic \bold "m↑" } b'4.-4_\markup { \italic \bold "c↑>" } | \break b,8\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \bold "[T]" }^\markup { \sans \bold \small "G7 → C" } f'8-1_\markup { \italic \bold "a↑>" } b8-2_\markup { \italic \bold "m↑" } <c e c' g'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7 → D7" } a'8-4_\markup { \italic \bold "c↑>" } cis'8-3_\markup { \italic \bold "m↑" } d8\downbow^\markup { \tiny \italic "ap." } fis'4-1_\markup { \italic \bold "a↑>" } | <a g'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "G → C → D7" } <c' e'>4_\markup { \tiny \italic \bold "P+a↑" } <c' fis'>4_\markup { \tiny \italic \bold "P+a↑" } | g4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G" } <b, d b g'>2_\markup { \tiny \italic \bold "P-m-a-c [T]" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <b'\1>8( <c''\1>16 <b'\1>16) <a'\1>8 <g'\1>8 <d'\2>8 <b\2>8 | <c'\2>8 <fis'\1>8 <a\2>8 <a'\1>8 <fis\3>4 | <a'\1>8( <b'\1>16 <a'\1>16) <g'\1>8 <fis'\1>8 <c'\2>8 <a\2>8 | <b\2>8 <g'\1>8 <a\2>8 <b'\1>4. | <b,\4>8 <f'\1>8 <b\2>8 <c\4 e\3 c'\2 g'\1>4. | <a,\4>8 <a'\1>8 <cis'\2>8 <d\3>8 <fis'\1>4 | <a\2 g'\1>4 <c'\2 e'\1>4 <c'\2 fis'\1>4 | <g\3>4 <b,\4 d\3 b\2 g'\1>2 | \bar "|."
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
