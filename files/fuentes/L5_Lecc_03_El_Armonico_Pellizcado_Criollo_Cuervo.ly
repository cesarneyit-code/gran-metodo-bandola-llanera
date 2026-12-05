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
      instrumentName = \markup { \bold \normalsize "3" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 68
        \key d \major
        \time 3/4
        d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <d''\harmonic>4-4^\markup { \tiny \italic \bold "Arm.Pelliz.(P)" } <fis''\harmonic>4-1_\markup { \tiny \italic "pelliz." } | g4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G" } a8\downbow g'8-2\upbow <g''\harmonic>4-2_\markup { \tiny \italic "pelliz." } | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } <cis''\harmonic>4-3_\markup { \tiny \italic "pelliz." } <e''\harmonic>4_\markup { \tiny \italic "pelliz." } | <d''\harmonic>4-4_\markup { \tiny \italic "pelliz." }^\markup { \sans \bold \small "D" } fis'8-1\downbow e'8\upbow d'4-4\downbow^\markup { \tiny \italic "ap." } | \break fis4-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D7 → G" } <fis''\harmonic>4-1_\markup { \tiny \italic "pelliz." } <g''\harmonic>4-2_\markup { \tiny \italic "pelliz." } | b,8-1\downbow^\markup { \sans \bold \small "E7 → A7" } e8-1\upbow <gis''\harmonic>4-3_\markup { \tiny \italic "pelliz." } a,4\downbow^\markup { \tiny \italic "ap." } | <a''\harmonic>4-4_\markup { \tiny \italic "pelliz." }^\markup { \sans \bold \small "D → G → A7" } <g''\harmonic>4-2_\markup { \tiny \italic "pelliz." } <cis''\harmonic>4-3_\markup { \tiny \italic "pelliz." } | <d''\harmonic>4-4_\markup { \tiny \italic "pelliz." }^\markup { \sans \bold \small "D" } <d a fis'>2_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>4 <d'\harmonic\2>4^\markup { \tiny "[17]" } <fis'\harmonic\1>4^\markup { \tiny "[14]" } | <g\3>4 <a\2>8 <g'\1>8 <g'\harmonic\1>4^\markup { \tiny "[15]" } | <a,\4>4 <cis'\harmonic\2>4^\markup { \tiny "[16]" } <e'\harmonic\1>4^\markup { \tiny "[12]" } | <d'\harmonic\2>4^\markup { \tiny "[17]" } <fis'\1>8 <e'\1>8 <d'\2>4 | <fis\3>4 <fis'\harmonic\1>4^\markup { \tiny "[14]" } <g'\harmonic\1>4^\markup { \tiny "[15]" } | <b,\4>8 <e\3>8 <gis'\harmonic\1>4^\markup { \tiny "[16]" } <a,\4>4 | <a'\harmonic\1>4^\markup { \tiny "[17]" } <g'\harmonic\1>4^\markup { \tiny "[15]" } <cis'\harmonic\2>4^\markup { \tiny "[16]" } | <d'\harmonic\2>4^\markup { \tiny "[17]" } <d\3 a\2 fis'\1>2 | \bar "|."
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
