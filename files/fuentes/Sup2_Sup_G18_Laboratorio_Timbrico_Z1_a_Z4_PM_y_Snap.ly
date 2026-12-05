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
      instrumentName = \markup { \bold \normalsize "G.18" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 76
        \key d \major
        \time 6/8
        a'8-4\downbow^\markup { \box \tiny \bold "Z1" }^\markup { \sans \bold \small "D (Z1 → Z2)" } fis'8-1\upbow d'8-4\downbow d8\downbow^\markup { \box \tiny \bold "Z2" } a8_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "a↑" } | g8-4\downbow^\markup { \box \tiny \bold "Z3" }^\markup { \sans \bold \small "G (Z3 → Z4)" } a8_\markup { \italic \bold "m↑" } g'8-2_\markup { \italic \bold "c↑>" } g8-4\downbow^\markup { \box \tiny \bold "Z4 (Eco)" } a8_\markup { \italic \bold "m↑" } g'8-2_\markup { \italic \bold "c↑" } | a,8\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "A7 (P.M. + Snap)" } g'8-2_\markup { \italic \bold "a↑!" } e8-1\downbow_\markup { \tiny \italic "P.M." } a'8-4_\markup { \italic \bold "a↑!" } cis'8-3_\markup { \italic \bold "m↑!" } e'8_\markup { \italic \bold "c↑" } | d8\downbow^\markup { \sans \bold \small "D (Frenao ch)" } a8_\markup { \italic \bold "m↑" } <fis d' fis'>8\upbow-.->^\markup { \tiny \bold "ch" } d'4.-4\downbow^\markup { \tiny \italic "ap." } | \break b,8-1\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "Bm → E7" } fis'8-1_\markup { \italic \bold "a↑!" } b8-1_\markup { \italic \bold "m↑" } b,8-1\downbow <e b gis'>8\upbow-.->^\markup { \tiny \bold "ch" } gis'8-3_\markup { \italic \bold "c↑>" } | a,8\downbow^\markup { \box \tiny \bold "Z1" }^\markup { \sans \bold \small "A7" } cis8-3\upbow e8-1\downbow cis'8-3\upbow e'8\downbow g'8-2\upbow-> | d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D → G → A7" } fis'8-1_\markup { \italic \bold "a↑!" } g8-4\downbow^\markup { \tiny \italic "ap." } g'8-2_\markup { \italic \bold "a↑!" } a,8\downbow^\markup { \tiny \italic "ap." } cis'8-3_\markup { \italic \bold "m↑!" } | d8\downbow^\markup { \sans \bold \small "D (Arm. XII)" } d'8-4_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "a↑" } <e''\harmonic>4.^\markup { \tiny \italic \bold "Arm. XII" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <a'\1>8 <fis'\1>8 <d'\2>8 <d\3>8 <a\2>8 <fis'\1>8 | <g\3>8 <a\2>8 <g'\1>8 <g\3>8 <a\2>8 <g'\1>8 | <a,\4>8 <g'\1>8 <e\3>8 <a'\1>8 <cis'\2>8 <e'\1>8 | <d\3>8 <a\2>8 <fis\3 d'\2 fis'\1>8 <d'\2>4. | <b,\4>8 <fis'\1>8 <b\2>8 <b,\4>8 <e\3 b\2 gis'\1>8 <gis'\1>8 | <a,\4>8 <cis\4>8 <e\3>8 <cis'\2>8 <e'\1>8 <g'\1>8 | <d\3>8 <fis'\1>8 <g\3>8 <g'\1>8 <a,\4>8 <cis'\2>8 | <d\3>8 <d'\2>8 <fis'\1>8 <e''\harmonic\1>4. | \bar "|."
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
