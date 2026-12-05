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
      instrumentName = \markup { \bold \normalsize "25" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 84
        \key e \minor
        \time 6/8
        b,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em" } b8-1_\markup { \italic \bold "m↑" } g'8-2_\markup { \italic \bold "c↑>" } b'8-4\downbow-> g'8-1\upbow e'8\downbow | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Am" } c'8-2_\markup { \italic \bold "m↑" } a'8-4_\markup { \italic \bold "c↑>" } c''8-4\downbow-> a'8-1\upbow e'8\downbow | b,8-2\downbow^\markup { \sans \bold \small "B7" } dis8-1_\markup { \italic \bold "m↑" } fis'8-3_\markup { \italic \bold "a↑!" } b'8-4\downbow-> a'8-2\upbow fis'8-1\downbow | cis'8-3\downbow^\markup { \sans \bold \small "B7 → Em" } b8-1\upbow e'8\downbow <e''\harmonic>4.^\markup { \tiny \italic \bold "Arm. XII" } | \break e'8-1\downbow^\markup { \circle \tiny \bold "2" }^\markup { \sans \bold \small "Em (Campanella)" } e'8_\markup { \italic \bold "c↑" } fis'8-3\downbow^\markup { \circle \tiny \bold "2" } e'8_\markup { \italic \bold "c↑" } g'8-4\downbow^\markup { \circle \tiny \bold "2" } e'8_\markup { \italic \bold "c↑" } | a'8-4\downbow^\markup { \circle \tiny \bold "2" }^\markup { \sans \bold \small "Am" } e'8_\markup { \italic \bold "c↑" } g'8-2\downbow^\markup { \circle \tiny \bold "2" } e'8_\markup { \italic \bold "c↑" } c''4-1_\markup { \italic \bold "c↑>" } | b'8-3\downbow^\markup { \sans \bold \small "B7" } a'8-1\upbow g'8^\markup { \tiny \bold "-2" }\downbow fis'8-1\upbow cis'8-3\downbow fis'8-1\upbow-> | e'8\downbow->^\markup { \sans \bold \small "Em" } b8-1\upbow e8-1\downbow <b, e a e'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <b,\4>8 <b\2>8 <g'\1>8 <b'\1>8 <g'\1>8 <e'\1>8 | <a,\4>8 <c'\2>8 <a'\1>8 <c''\1>8 <a'\1>8 <e'\1>8 | <b,\4>8 <dis\3>8 <fis'\1>8 <b'\1>8 <a'\1>8 <fis'\1>8 | <cis'\2>8 <b\2>8 <e'\1>8 <e''\harmonic\1>4. | <e'\2>8 <e'\1>8 <fis'\2>8 <e'\1>8 <g'\2>8 <e'\1>8 | <a'\2>8 <e'\1>8 <g'\2>8 <e'\1>8 <c''\1>4 | <b'\1>8 <a'\1>8 <g'\1>8 <fis'\1>8 <cis'\2>8 <fis'\1>8 | <e'\1>8 <b\2>8 <e\3>8 <b,\4 e\3 a\2 e'\1>4. | \bar "|."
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
