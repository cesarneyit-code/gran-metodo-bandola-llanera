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
      instrumentName = \markup { \bold \normalsize "8" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 76
        \key d \major
        \time 6/8
        d8\downbow^\markup { \sans \bold \small "D" } fis'8-1\downbow(^\markup { \tiny \bold "Mord." } g'16-2 fis'16)-1 a8_\markup { \italic \bold "m↑" } a'8-2\downbow(^\markup { \tiny \bold "Mord." } b'16-4 a'16)-2 | g8-4\downbow^\markup { \sans \bold \small "G" } g'8-1\downbow(^\markup { \tiny \bold "Mord." } a'16-3 g'16)-1 a8_\markup { \italic \bold "m↑" } b'4-4_\markup { \italic \bold "c↑>" } | a,8\downbow^\markup { \sans \bold \small "A7" } g'8-2\downbow(^\markup { \tiny \bold "Mord." } a'16-4 g'16)-2 e'8\upbow cis'4-3\downbow^\markup { \tiny \italic "ap." } | d'8-4\downbow^\markup { \sans \bold \small "D" } a8_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "c↑>" } d4.\downbow^\markup { \tiny \italic "ap." } | \break b,8-1\downbow^\markup { \sans \bold \small "Bm → E7" } fis'8-1\downbow(^\markup { \tiny \bold "Mord." } g'16-2 fis'16)-1 b,8-1\downbow^\markup { \tiny \italic "ap." } gis'4-3_\markup { \italic \bold "c↑>" } | a,8\downbow^\markup { \sans \bold \small "A7" } cis'8-3\downbow(^\markup { \tiny \bold "Mord." } d'16-4 cis'16)-3 a8_\markup { \italic \bold "m↑" } g'4-2_\markup { \italic \bold "c↑>" } | fis'8-1\downbow(^\markup { \tiny \bold "Mord." }^\markup { \sans \bold \small "D → G → A7" } g'16-2 fis'16)-1 g'8-2\upbow e'8\downbow cis'4-3\downbow^\markup { \tiny \italic "ap." } | d'8-4\downbow^\markup { \sans \bold \small "D" } fis'8-1_\markup { \italic \bold "a↑" } a'8-4_\markup { \italic \bold "c↑>" } <d a fis'>4._\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\3>8 <fis'\1>8( <g'\1>16 <fis'\1>16) <a\2>8 <a'\1>8( <b'\1>16 <a'\1>16) | <g\3>8 <g'\1>8( <a'\1>16 <g'\1>16) <a\2>8 <b'\1>4 | <a,\4>8 <g'\1>8( <a'\1>16 <g'\1>16) <e'\1>8 <cis'\2>4 | <d'\2>8 <a\2>8 <fis'\1>8 <d\3>4. | <b,\4>8 <fis'\1>8( <g'\1>16 <fis'\1>16) <b,\4>8 <gis'\1>4 | <a,\4>8 <cis'\2>8( <d'\2>16 <cis'\2>16) <a\2>8 <g'\1>4 | <fis'\1>8( <g'\1>16 <fis'\1>16) <g'\1>8 <e'\1>8 <cis'\2>4 | <d'\2>8 <fis'\1>8 <a'\1>8 <d\3 a\2 fis'\1>4. | \bar "|."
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
