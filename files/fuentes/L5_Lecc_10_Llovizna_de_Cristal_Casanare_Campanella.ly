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
        \tempo 4. = 80
        \key d \major
        \time 6/8
        d8\downbow^\markup { \sans \bold \small "D" } d'8-4_\markup { \italic \bold "a↑" } e'8_\markup { \italic \bold "c↑" } e'8-3_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "c↑" } a'8-1_\markup { \italic \bold "c↑>" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } cis'8-1_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "c↑" } e'8-4_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "c↑" } g'8^\markup { \tiny \bold "-1" }_\markup { \italic \bold "a↑>" } | d8\downbow^\markup { \sans \bold \small "D → D7" } d'8-4_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "c↑>" } fis8-3\downbow c'8-2_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "c↑" } | g8-4\downbow^\markup { \sans \bold \small "G" } a8_\markup { \italic \bold "m↑" } g'8-2_\markup { \italic \bold "c↑>" } fis'8-3\downbow e'8_\markup { \italic \bold "c↑" } b'8-1_\markup { \italic \bold "c↑>" } | \break b,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "E7 (II7)" } d'8-3_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "c↑" } gis'8-2_\markup { \italic \bold "a↑>" } a8_\markup { \italic \bold "m↑" } b'8-4_\markup { \italic \bold "c↑>" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } e'8-3_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "c↑" } cis''8-4_\markup { \italic \bold "c↑>" } a'8-1_\markup { \italic \bold "a↑" } e'8_\markup { \italic \bold "c↑" } | g8-4\downbow^\markup { \sans \bold \small "G → A7" } a8_\markup { \italic \bold "m↑" } g'8-2_\markup { \italic \bold "c↑>" } a,8\downbow^\markup { \tiny \italic "ap." } cis'8-3_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "c↑" } | d8\downbow^\markup { \sans \bold \small "D" } d'8-4_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "c↑>" } <e''\harmonic>4.^\markup { \tiny \italic \bold "Arm. XII" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\3>8 <d'\2>8 <e'\1>8 <e'\2>8 <e'\1>8 <a'\1>8 | <a,\4>8 <cis'\2>8 <e'\1>8 <e'\2>8 <e'\1>8 <g'\1>8 | <d\3>8 <d'\2>8 <fis'\1>8 <fis\3>8 <c'\2>8 <e'\1>8 | <g\3>8 <a\2>8 <g'\1>8 <fis'\2>8 <e'\1>8 <b'\1>8 | <b,\4>8 <d'\2>8 <e'\1>8 <gis'\1>8 <a\2>8 <b'\1>8 | <a,\4>8 <e'\2>8 <e'\1>8 <cis''\1>8 <a'\1>8 <e'\1>8 | <g\3>8 <a\2>8 <g'\1>8 <a,\4>8 <cis'\2>8 <e'\1>8 | <d\3>8 <d'\2>8 <fis'\1>8 <e''\harmonic\1>4. | \bar "|."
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
