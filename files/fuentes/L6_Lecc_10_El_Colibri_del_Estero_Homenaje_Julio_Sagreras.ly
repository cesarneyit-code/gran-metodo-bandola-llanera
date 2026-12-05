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
      instrumentName = \markup { \bold \normalsize "10" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 82
        \key e \minor
        \time 2/4
        b,16-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em" } b16-1_\markup { \italic \bold "m↑" } g'16-2_\markup { \italic \bold "c↑>" } fis'16-1_\markup { \italic \bold "a↑" } e'16\downbow cis'16-3\upbow b16-1\downbow a16\upbow | a,16\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Am" } c'16-2_\markup { \italic \bold "m↑" } a'16-4_\markup { \italic \bold "c↑>" } g'16-2_\markup { \italic \bold "a↑" } fis'16-1\downbow e'16\upbow c'16-2\downbow b16-1\upbow | b,16-2\downbow^\markup { \sans \bold \small "B7" } dis16-1_\markup { \italic \bold "m↑" } b16-2_\markup { \italic \bold "a↑" } fis'16-3_\markup { \italic \bold "c↑>" } g'16-4\downbow(^\markup { \tiny \bold "P.O." } fis'16)-3 cis'16-4\upbow b16-2\downbow | e'16\downbow->^\markup { \sans \bold \small "Em" } b16-1_\markup { \italic \bold "m↑" } g'16-2_\markup { \italic \bold "a↑" } b'16-4_\markup { \italic \bold "c↑>" } <e''\harmonic>4^\markup { \tiny \italic \bold "Arm. XII" } | \break g16-4\downbow^\markup { \sans \bold \small "G → D7" } a16_\markup { \italic \bold "m↑" } g'16-2_\markup { \italic \bold "a↑" } b'16-4_\markup { \italic \bold "c↑>" } d16\downbow c'16-2_\markup { \italic \bold "m↑" } fis'16-1_\markup { \italic \bold "a↑" } a'16-4_\markup { \italic \bold "c↑>" } | c16-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "C → B7" } c'16-3_\markup { \italic \bold "m↑" } e'16_\markup { \italic \bold "a↑" } g'16-4_\markup { \italic \bold "c↑>" } b,16-2\downbow dis16-1_\markup { \italic \bold "m↑" } b16-2_\markup { \italic \bold "a↑" } fis'16-3_\markup { \italic \bold "c↑>" } | b'16-4\downbow->^\markup { \sans \bold \small "Em → B7" } a'16-2\upbow g'16-1\downbow fis'16-1\upbow e'16\downbow cis'16-3\upbow b16-1\downbow fis'16-2\upbow-> | e'8\downbow->^\markup { \sans \bold \small "Em" } e8-1\downbow <b, e a e'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 2/4
        <b,\4>16 <b\2>16 <g'\1>16 <fis'\1>16 <e'\1>16 <cis'\2>16 <b\2>16 <a\2>16 | <a,\4>16 <c'\2>16 <a'\1>16 <g'\1>16 <fis'\1>16 <e'\1>16 <c'\2>16 <b\2>16 | <b,\4>16 <dis\3>16 <b\2>16 <fis'\1>16 <g'\1>16( <fis'\1>16) <cis'\2>16 <b\2>16 | <e'\1>16 <b\2>16 <g'\1>16 <b'\1>16 <e''\harmonic\1>4 | <g\3>16 <a\2>16 <g'\1>16 <b'\1>16 <d\3>16 <c'\2>16 <fis'\1>16 <a'\1>16 | <c\4>16 <c'\2>16 <e'\1>16 <g'\1>16 <b,\4>16 <dis\3>16 <b\2>16 <fis'\1>16 | <b'\1>16 <a'\1>16 <g'\1>16 <fis'\1>16 <e'\1>16 <cis'\2>16 <b\2>16 <fis'\1>16 | <e'\1>8 <e\3>8 <b,\4 e\3 a\2 e'\1>4 | \bar "|."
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
