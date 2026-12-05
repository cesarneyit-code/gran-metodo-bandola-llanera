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
      instrumentName = \markup { \bold \normalsize "2" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 66
        \key g \major
        \time 3/4
        b,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G" } <d'\harmonic>8^\markup { \tiny \italic \bold "Arm.8va(m+a↑)" } a8_\markup { \italic \bold "c↑" } <g'\harmonic>8-4_\markup { \tiny \italic "m+a↑" } g'4-2_\markup { \italic \bold "c↑>" } | c8-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "C" } <e'\harmonic>8-1_\markup { \tiny \italic "m+a↑" } c'8-3_\markup { \italic \bold "c↑" } <e''\harmonic>8_\markup { \tiny \italic "m+a↑" } c'4-3_\markup { \italic \bold "a↑" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Am7" } <e'\harmonic>8-1_\markup { \tiny \italic "m+a↑" } c'8-2_\markup { \italic \bold "c↑" } <e''\harmonic>8_\markup { \tiny \italic "m+a↑" } a'4-4_\markup { \italic \bold "c↑>" } | d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D7" } <c''\harmonic>8-2_\markup { \tiny \italic "m+a↑" } fis'8-1_\markup { \italic \bold "c↑" } <a'\harmonic>8_\markup { \tiny \italic "m+a↑" } fis4-3\downbow^\markup { \tiny \italic "ap." } | \break b,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em" } <e'\harmonic>8-1_\markup { \tiny \italic "m+a↑" } a8_\markup { \italic \bold "c↑" } <e''\harmonic>8_\markup { \tiny \italic "m+a↑" } g'4-2_\markup { \italic \bold "c↑>" } | b,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bm7 → E7" } <b'\harmonic>8-1_\markup { \tiny \italic "m+a↑" } fis'8-1_\markup { \italic \bold "c↑" } b,8-1\downbow^\markup { \tiny \italic "ap." } <gis''\harmonic>4-3_\markup { \tiny \italic "m+a↑" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Am7 → D7" } <c''\harmonic>8-2_\markup { \tiny \italic "m+a↑" } d8\downbow^\markup { \tiny \italic "ap." } <fis''\harmonic>8-1_\markup { \tiny \italic "m+a↑" } a4_\markup { \italic \bold "m↑" } | g4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G" } <a'\harmonic>4^\markup { \tiny \italic \bold "Arm. XII" } <b, d b g'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <b,\4>8 <d\harmonic\3>8^\markup { \tiny "[12]" } <a\2>8 <g\harmonic\3>8^\markup { \tiny "[17]" } <g'\1>4 | <c\4>8 <e\harmonic\3>8^\markup { \tiny "[14]" } <c'\2>8 <e'\harmonic\1>8^\markup { \tiny "[12]" } <c'\2>4 | <a,\4>8 <e\harmonic\3>8^\markup { \tiny "[14]" } <c'\2>8 <e'\harmonic\1>8^\markup { \tiny "[12]" } <a'\1>4 | <d\3>8 <c'\harmonic\2>8^\markup { \tiny "[15]" } <fis'\1>8 <a\harmonic\2>8^\markup { \tiny "[12]" } <fis\3>4 | <b,\4>8 <e\harmonic\3>8^\markup { \tiny "[14]" } <a\2>8 <e'\harmonic\1>8^\markup { \tiny "[12]" } <g'\1>4 | <b,\4>8 <b\harmonic\2>8^\markup { \tiny "[14]" } <fis'\1>8 <b,\4>8 <gis'\harmonic\1>4^\markup { \tiny "[16]" } | <a,\4>8 <c'\harmonic\2>8^\markup { \tiny "[15]" } <d\3>8 <fis'\harmonic\1>8^\markup { \tiny "[14]" } <a\2>4 | <g\3>4 <a'\harmonic\2>4 <b,\4 d\3 b\2 g'\1>4 | \bar "|."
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
