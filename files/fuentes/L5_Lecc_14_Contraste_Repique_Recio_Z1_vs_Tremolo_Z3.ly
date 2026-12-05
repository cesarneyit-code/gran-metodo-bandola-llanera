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
      instrumentName = \markup { \bold \normalsize "14" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 64
        \key e \minor
        \time 2/4
        b'16-4\downbow^\markup { \box \tiny \bold "Z1" }^\markup { \sans \bold \small "Em (Z1 Púa)" } b'16-4\upbow b'16-4\downbow b'16-4\upbow a'16-2\downbow a'16-2\upbow g'8-1\downbow-> | b,16-1\downbow^\markup { \box \tiny \bold "Z3" }^\markup { \sans \bold \small "Em (Z3 Trémolo)" } e'16_\markup { \italic \bold "c↑" } e'16_\markup { \italic \bold "a↑" } e'16_\markup { \italic \bold "m↑" } e16-1\downbow^\markup { \tiny \italic "ap." } e'16_\markup { \italic \bold "c↑" } e'16_\markup { \italic \bold "a↑" } e'16_\markup { \italic \bold "m↑" } | a'16-4\downbow^\markup { \box \tiny \bold "Z1" }^\markup { \sans \bold \small "Am (Z1 Púa)" } a'16-4\upbow a'16-4\downbow a'16-4\upbow g'16-2\downbow g'16-2\upbow e'8\downbow-> | b,16-2\downbow^\markup { \box \tiny \bold "Z3" }^\markup { \sans \bold \small "B7 (Z3 Trémolo)" } fis'16-3_\markup { \italic \bold "c↑" } fis'16-3_\markup { \italic \bold "a↑" } fis'16-3_\markup { \italic \bold "m↑" } dis16-1\downbow^\markup { \tiny \italic "ap." } fis'16-3_\markup { \italic \bold "c↑" } fis'16-3_\markup { \italic \bold "a↑" } fis'16-3_\markup { \italic \bold "m↑" } | \break d''16-4\downbow^\markup { \box \tiny \bold "Z1" }^\markup { \sans \bold \small "G → D7 (Z1)" } d''16-4\upbow c''16-2\downbow b'16-1\upbow a'8^\markup { \tiny \bold "-1" }\downbow-> fis'8^\markup { \tiny \bold "-1" }\downbow | g16-4\downbow^\markup { \box \tiny \bold "Z3" }^\markup { \sans \bold \small "G (Z3)" } g'16-2_\markup { \italic \bold "c↑" } g'16-2_\markup { \italic \bold "a↑" } g'16-2_\markup { \italic \bold "m↑" } b,16-1\downbow^\markup { \tiny \italic "ap." } g'16-2_\markup { \italic \bold "c↑" } g'16-2_\markup { \italic \bold "a↑" } g'16-2_\markup { \italic \bold "m↑" } | a,16\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Am → B7" } a'16-4_\markup { \italic \bold "c↑" } a'16-4_\markup { \italic \bold "a↑" } a'16-4_\markup { \italic \bold "m↑" } b,16-2\downbow^\markup { \tiny \italic "ap." } fis'16-3_\markup { \italic \bold "c↑" } fis'16-3_\markup { \italic \bold "a↑" } fis'16-3_\markup { \italic \bold "m↑" } | e16-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em" } e'16_\markup { \italic \bold "c↑" } e'16_\markup { \italic \bold "a↑" } e'16_\markup { \italic \bold "m↑" } <b, e a e'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 2/4
        <b'\1>16 <b'\1>16 <b'\1>16 <b'\1>16 <a'\1>16 <a'\1>16 <g'\1>8 | <b,\4>16 <e'\1>16 <e'\1>16 <e'\1>16 <e\3>16 <e'\1>16 <e'\1>16 <e'\1>16 | <a'\1>16 <a'\1>16 <a'\1>16 <a'\1>16 <g'\1>16 <g'\1>16 <e'\1>8 | <b,\4>16 <fis'\1>16 <fis'\1>16 <fis'\1>16 <dis\3>16 <fis'\1>16 <fis'\1>16 <fis'\1>16 | <d''\1>16 <d''\1>16 <c''\1>16 <b'\1>16 <a'\1>8 <fis'\1>8 | <g\3>16 <g'\1>16 <g'\1>16 <g'\1>16 <b,\4>16 <g'\1>16 <g'\1>16 <g'\1>16 | <a,\4>16 <a'\1>16 <a'\1>16 <a'\1>16 <b,\4>16 <fis'\1>16 <fis'\1>16 <fis'\1>16 | <e\3>16 <e'\1>16 <e'\1>16 <e'\1>16 <b,\4 e\3 a\2 e'\1>4 | \bar "|."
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
