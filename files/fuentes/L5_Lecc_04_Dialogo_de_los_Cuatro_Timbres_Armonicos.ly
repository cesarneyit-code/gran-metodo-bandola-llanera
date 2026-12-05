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
      instrumentName = \markup { \bold \normalsize "4" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 64
        \key a \major
        \time 3/4
        a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A (Arm. XII)" } <a'\harmonic>4^\markup { \tiny \italic \bold "Arm. XII" } <e''\harmonic>4^\markup { \tiny \italic \bold "Arm. XII" } | b,8-1\downbow^\markup { \sans \bold \small "E7 (Arm. VII)" } e8-1\upbow <e''\harmonic>4^\markup { \tiny \italic \bold "Arm. VII" } <b''\harmonic>4 | fis4-3\downbow^\markup { \sans \bold \small "F#m (m+a↑)" } <a'\harmonic>4^\markup { \tiny \italic \bold "Arm.8va(m+a↑)" } <fis''\harmonic>4-1_\markup { \tiny \italic "m+a↑" } | cis8-3\downbow^\markup { \sans \bold \small "C#7 (Pellizcado)" } f8-2\upbow cis'4-3\downbow <gis''\harmonic>4-3^\markup { \tiny \italic \bold "Arm.Pelliz.(P)" } | \break d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <fis''\harmonic>4-1_\markup { \tiny \italic "m+a↑" } <a''\harmonic>4-4_\markup { \tiny \italic "pelliz." } | b,8-1\downbow^\markup { \sans \bold \small "Bm → E7" } fis8-3\upbow <fis''\harmonic>4-1_\markup { \tiny \italic "m+a↑" } <gis''\harmonic>4-3_\markup { \tiny \italic "pelliz." } | cis'4-3\downbow^\markup { \sans \bold \small "A → E7" } <a''\harmonic>4-4_\markup { \tiny \italic "m+a↑" } e'4_\markup { \italic \bold "a↑" } | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A" } <a'\harmonic>2^\markup { \tiny \italic \bold "Arm. XII" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <a,\4>4 <a'\harmonic\2>4 <e''\harmonic\1>4 | <b,\4>8 <e\3>8 <e'\harmonic\2>4 <b'\harmonic\1>4 | <fis\3>4 <a\harmonic\2>4^\markup { \tiny "[12]" } <fis'\harmonic\1>4^\markup { \tiny "[14]" } | <cis\4>8 <f\3>8 <cis'\2>4 <gis'\harmonic\1>4^\markup { \tiny "[16]" } | <d\3>4 <fis'\harmonic\1>4^\markup { \tiny "[14]" } <a'\harmonic\1>4^\markup { \tiny "[17]" } | <b,\4>8 <fis\3>8 <fis'\harmonic\1>4^\markup { \tiny "[14]" } <gis'\harmonic\1>4^\markup { \tiny "[16]" } | <cis'\2>4 <a'\harmonic\1>4^\markup { \tiny "[17]" } <e'\1>4 | <a,\4>4 <a'\harmonic\2>2 | \bar "|."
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
