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
      instrumentName = \markup { \bold \normalsize "27" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 80
        \key d \major
        \time 3/4
        d8\downbow^\markup { \sans \bold \small "D" } <d''\harmonic>8-4^\markup { \tiny \italic \bold "Arm.8va(m+a↑)" } fis'8-1_\markup { \italic \bold "c↑" } <a''\harmonic>4-4_\markup { \tiny \italic "m+a↑" } fis'8-1_\markup { \italic \bold "a↑" } | fis8-3\downbow^\markup { \sans \bold \small "D7 (I7 → IV)" } c'8-2_\markup { \italic \bold "m↑" } <fis c' fis'>8\upbow-.->^\markup { \tiny \bold "ch" } a'4-4_\markup { \italic \bold "c↑>" } fis'8-1_\markup { \italic \bold "a↑" } | g8-4\downbow^\markup { \sans \bold \small "G" } <a'\harmonic>8_\markup { \tiny \italic "m+a↑" } g'8-2_\markup { \italic \bold "c↑" } b'4-4_\markup { \italic \bold "a↑!" } g'8-1_\markup { \italic \bold "a↑" } | <b, e b gis'>4_\markup { \tiny \italic \bold "P-m-a-c [T]" }^\markup { \sans \bold \small "E7 (II7 de Quirpa)" } b'4-4_\markup { \italic \bold "c↑>" } gis'4-2_\markup { \italic \bold "a↑" } | \break a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } <cis''\harmonic>8-3_\markup { \tiny \italic "m+a↑" } a'8-4_\markup { \italic \bold "c↑>" } g'8-2\downbow fis'8-1\upbow e'8\downbow | d'4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D → B7" } <b, dis b fis'>2_\markup { \tiny \italic \bold "P-m-a-c [T]" } | b,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "E7 → A7" } gis'8-3_\markup { \italic \bold "a↑!" } b8-1_\markup { \italic \bold "m↑" } a,8\downbow^\markup { \tiny \italic "ap." } cis'4-3_\markup { \italic \bold "m↑>" } | d'4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <d fis d' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>8 <d'\harmonic\2>8^\markup { \tiny "[17]" } <fis'\1>8 <a'\harmonic\1>4^\markup { \tiny "[17]" } <fis'\1>8 | <fis\3>8 <c'\2>8 <fis\3 c'\2 fis'\1>8 <a'\1>4 <fis'\1>8 | <g\3>8 <a\harmonic\2>8^\markup { \tiny "[12]" } <g'\1>8 <b'\1>4 <g'\1>8 | <b,\4 e\3 b\2 gis'\1>4 <b'\1>4 <gis'\1>4 | <a,\4>8 <cis'\harmonic\2>8^\markup { \tiny "[16]" } <a'\1>8 <g'\1>8 <fis'\1>8 <e'\1>8 | <d'\2>4 <b,\4 dis\3 b\2 fis'\1>2 | <b,\4>8 <gis'\1>8 <b\2>8 <a,\4>8 <cis'\2>4 | <d'\2>4 <d\4 fis\3 d'\2 a'\1>2 | \bar "|."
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
