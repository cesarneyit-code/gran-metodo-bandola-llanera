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
        d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <d''\harmonic>4-4^\markup { \tiny \italic \bold "Arm.Pelliz.(P)" } <fis''\harmonic>4-1^\markup { \tiny \italic \bold "Arm.Pelliz.(P)" } | g4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G" } <a'\harmonic>4^\markup { \tiny \italic \bold "Arm.Pelliz.(P)" } <g''\harmonic>4-2^\markup { \tiny \italic \bold "Arm.Pelliz.(P)" } | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } <cis''\harmonic>4-3^\markup { \tiny \italic \bold "Arm.Pelliz.(P)" } <e''\harmonic>4^\markup { \tiny \italic \bold "Arm.Pelliz.(P)" } | <d''\harmonic>4-4^\markup { \tiny \italic \bold "Arm.Pelliz.(P)" }^\markup { \sans \bold \small "D" } fis'8-1\downbow e'8\upbow d'4-4\downbow^\markup { \tiny \italic "ap." } | \break fis4-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D7 → G" } <fis''\harmonic>4-1^\markup { \tiny \italic \bold "Arm.Pelliz.(P)" } <g''\harmonic>4-2^\markup { \tiny \italic \bold "Arm.Pelliz.(P)" } | b,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "E7 → A7" } <gis''\harmonic>4-3^\markup { \tiny \italic \bold "Arm.Pelliz.(P)" } a,4\downbow^\markup { \tiny \italic "ap." } | <a''\harmonic>4-4^\markup { \tiny \italic \bold "Arm.Pelliz.(P)" }^\markup { \sans \bold \small "D → G → A7" } <g''\harmonic>4-2^\markup { \tiny \italic \bold "Arm.Pelliz.(P)" } <cis''\harmonic>4-3^\markup { \tiny \italic \bold "Arm.Pelliz.(P)" } | <d''\harmonic>4-4^\markup { \tiny \italic \bold "Arm.Pelliz.(P)" }^\markup { \sans \bold \small "D" } <d a fis'>2_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>4 <d'\harmonic\2>4^\markup { \tiny "[17]" } <fis'\harmonic\1>4^\markup { \tiny "[14]" } | <g\3>4 <a\harmonic\2>4^\markup { \tiny "[12]" } <g'\harmonic\1>4^\markup { \tiny "[15]" } | <a,\4>4 <cis'\harmonic\2>4^\markup { \tiny "[16]" } <e'\harmonic\1>4^\markup { \tiny "[12]" } | <d'\harmonic\2>4^\markup { \tiny "[17]" } <fis'\1>8 <e'\1>8 <d'\2>4 | <fis\3>4 <fis'\harmonic\1>4^\markup { \tiny "[14]" } <g'\harmonic\1>4^\markup { \tiny "[15]" } | <b,\4>4 <gis'\harmonic\1>4^\markup { \tiny "[16]" } <a,\4>4 | <a'\harmonic\1>4^\markup { \tiny "[17]" } <g'\harmonic\1>4^\markup { \tiny "[15]" } <cis'\harmonic\2>4^\markup { \tiny "[16]" } | <d'\harmonic\2>4^\markup { \tiny "[17]" } <d\3 a\2 fis'\1>2 | \bar "|."
      }
    >>
    
  >>
  \layout {
    \context {
      \TabStaff
      \revert TimeSignature.stencil
    }
  }
}
