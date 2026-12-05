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
      instrumentName = \markup { \bold \normalsize "26" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 78
        \key e \minor
        \time 6/8
        b,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em" } b8-1_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "c↑" } b'8-4_\markup { \italic \bold "c↑>" } a8_\markup { \italic \bold "m↑" } g'8-1_\markup { \italic \bold "a↑" } | d8\downbow^\markup { \sans \bold \small "D7 → G" } c'8-2_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "a↑" } <b, d a g'>4._\markup { \tiny \italic \bold "P-m-a-c [T]" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Am → B7" } c'8-2_\markup { \italic \bold "m↑" } a'8-4_\markup { \italic \bold "a↑!" } b,8-2\downbow dis8-1_\markup { \italic \bold "m↑" } fis'8-3_\markup { \italic \bold "c↑>" } | e8-1\downbow^\markup { \sans \bold \small "Em" } e'8_\markup { \italic \bold "a↑" } <e a e'>8\upbow-.->^\markup { \tiny \bold "ch" } <e''\harmonic>4.^\markup { \tiny \italic \bold "Arm. XII" } | \break c8-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "C → D7" } c'8-3_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "a↑" } fis'8-1_\markup { \italic \bold "c↑>" } d8\downbow c'8-2_\markup { \italic \bold "m↑" } | g8-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G → E7" } g'8-2_\markup { \italic \bold "c↑>" } a8_\markup { \italic \bold "m↑" } b,8-1\downbow^\markup { \tiny \italic "ap." } gis'8-3_\markup { \italic \bold "a↑!" } b8-1_\markup { \italic \bold "m↑" } | a'8-4\downbow^\markup { \sans \bold \small "Am → B7" } g'8-2\upbow fis'8-1\downbow cis'8-3\upbow b8-1\downbow fis'8-1\upbow-> | e'8\downbow->^\markup { \sans \bold \small "Em" } b8-1\upbow e8-1\downbow <b, e a e'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <b,\4>8 <b\2>8 <e'\1>8 <b'\1>8 <a\2>8 <g'\1>8 | <d\3>8 <c'\2>8 <fis'\1>8 <b,\4 d\3 a\2 g'\1>4. | <a,\4>8 <c'\2>8 <a'\1>8 <b,\4>8 <dis\3>8 <fis'\1>8 | <e\3>8 <e'\1>8 <e\3 a\2 e'\1>8 <e''\harmonic\1>4. | <c\4>8 <c'\2>8 <e'\1>8 <fis'\1>8 <d\3>8 <c'\2>8 | <g\3>8 <g'\1>8 <a\2>8 <b,\4>8 <gis'\1>8 <b\2>8 | <a'\1>8 <g'\1>8 <fis'\1>8 <cis'\2>8 <b\2>8 <fis'\1>8 | <e'\1>8 <b\2>8 <e\3>8 <b,\4 e\3 a\2 e'\1>4. | \bar "|."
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
