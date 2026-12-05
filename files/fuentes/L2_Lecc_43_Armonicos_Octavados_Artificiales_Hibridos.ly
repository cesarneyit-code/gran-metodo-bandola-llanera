\version "2.24.4"
#(set-global-staff-size 17.6)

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
      instrumentName = \markup { \bold \normalsize "43" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 68
        \key d \major
        \time 3/4
        <fis'\harmonic>4-3^\markup { \tiny \italic \bold "Arm.8va(m+a↑)" }^\markup { \sans \bold \small "D (Pisa f; m roza [f+12], a↑ pulsa)" } <a'\harmonic>4^\markup { \tiny \italic \bold "Arm. XII" } <d''\harmonic>4-4_\markup { \tiny \italic "m+a↑" } | <g'\harmonic>4-4_\markup { \tiny \italic "m+a↑" }^\markup { \sans \bold \small "G" } <b'\harmonic>4-1_\markup { \tiny \italic "m+a↑" } <g''\harmonic>4-2_\markup { \tiny \italic "m+a↑" } | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } <cis''\harmonic>4-3_\markup { \tiny \italic "m+a↑" } <e''\harmonic>4^\markup { \tiny \italic \bold "Arm. XII" } | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <d''\harmonic>2-4_\markup { \tiny \italic "m+a↑" } | \break b,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bm (CII)" } <b'\harmonic>4-1_\markup { \tiny \italic "m+a↑" } <d''\harmonic>4-4_\markup { \tiny \italic "m+a↑" } | e4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em" } <g''\harmonic>4-3_\markup { \tiny \italic "m+a↑" } <fis''\harmonic>4-2_\markup { \tiny \italic "m+a↑" } | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } <e''\harmonic>4^\markup { \tiny \italic \bold "Arm. XII" } <cis''\harmonic>4-3_\markup { \tiny \italic "m+a↑" } | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <fis''\harmonic>2-1_\markup { \tiny \italic "m+a↑" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <fis\harmonic\3>4^\markup { \tiny "[16]" } <a'\harmonic\2>4 <d'\harmonic\2>4^\markup { \tiny "[17]" } | <g\harmonic\3>4^\markup { \tiny "[17]" } <b\harmonic\2>4^\markup { \tiny "[14]" } <g'\harmonic\1>4^\markup { \tiny "[15]" } | <a,\4>4 <cis'\harmonic\2>4^\markup { \tiny "[16]" } <e''\harmonic\1>4 | <d\3>4 <d'\harmonic\2>2^\markup { \tiny "[17]" } | <b,\4>4 <b\harmonic\2>4^\markup { \tiny "[14]" } <d'\harmonic\2>4^\markup { \tiny "[17]" } | <e\3>4 <g'\harmonic\1>4^\markup { \tiny "[15]" } <fis'\harmonic\1>4^\markup { \tiny "[14]" } | <a,\4>4 <e''\harmonic\1>4 <cis'\harmonic\2>4^\markup { \tiny "[16]" } | <d\3>4 <fis'\harmonic\1>2^\markup { \tiny "[14]" } | \bar "|."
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
