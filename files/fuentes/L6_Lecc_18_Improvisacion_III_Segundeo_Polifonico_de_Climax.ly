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
      instrumentName = \markup { \bold \normalsize "18" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 82
        \key a \major
        \time 6/8
        a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A" } a'8-4_\markup { \italic \bold "a↑!" } cis'8-3_\markup { \italic \bold "m↑" } e8-1\downbow^\markup { \tiny \italic "ap." } cis''8-4_\markup { \italic \bold "c↑>" } a8_\markup { \italic \bold "m↑" } | d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } b'8-3_\markup { \italic \bold "a↑!" } d'8-1_\markup { \italic \bold "m↑" } d''8-4_\markup { \italic \bold "c↑>" } a8_\markup { \italic \bold "m↑" } b'8-2_\markup { \italic \bold "a↑" } | b,8-1\downbow^\markup { \sans \bold \small "E7" } gis'8-3_\markup { \italic \bold "a↑!" } <e b gis'>8\upbow-.->^\markup { \tiny \bold "ch" } b'8-4\downbow-> gis'8-1\upbow d'8-2\downbow | cis'8^\markup { \tiny \bold "-1" }\downbow^\markup { \sans \bold \small "A" } a8_\markup { \italic \bold "m↑" } a'8-4_\markup { \italic \bold "a↑!" } a,4.\downbow^\markup { \tiny \italic "ap." } | \break fis8-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "F#m → B7" } a'8-4_\markup { \italic \bold "c↑>" } a8_\markup { \italic \bold "m↑" } b,8-2\downbow^\markup { \tiny \italic "ap." } fis'8-3_\markup { \italic \bold "a↑!" } dis8-1\downbow | b,8-1\downbow^\markup { \sans \bold \small "E7" } e8-1\downbow b8-1\upbow gis'8-3\downbow-> fis'8-1\upbow e'8\downbow | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A → D → E7" } a'8-4_\markup { \italic \bold "a↑!" } d8\downbow^\markup { \tiny \italic "ap." } fis'8-1_\markup { \italic \bold "a↑!" } b,8-1\downbow^\markup { \tiny \italic "ap." } gis'8-3_\markup { \italic \bold "a↑!" } | cis'8-3\downbow^\markup { \sans \bold \small "A" } a8_\markup { \italic \bold "m↑" } a'8-4_\markup { \italic \bold "c↑>" } <a, e cis' a'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <a,\4>8 <a'\1>8 <cis'\2>8 <e\3>8 <cis''\1>8 <a\2>8 | <d\3>8 <b'\1>8 <d'\2>8 <d''\1>8 <a\2>8 <b'\1>8 | <b,\4>8 <gis'\1>8 <e\3 b\2 gis'\1>8 <b'\1>8 <gis'\1>8 <d'\2>8 | <cis'\2>8 <a\2>8 <a'\1>8 <a,\4>4. | <fis\3>8 <a'\1>8 <a\2>8 <b,\4>8 <fis'\1>8 <dis\3>8 | <b,\4>8 <e\3>8 <b\2>8 <gis'\1>8 <fis'\1>8 <e'\1>8 | <a,\4>8 <a'\1>8 <d\3>8 <fis'\1>8 <b,\4>8 <gis'\1>8 | <cis'\2>8 <a\2>8 <a'\1>8 <a,\4 e\3 cis'\2 a'\1>4. | \bar "|."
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
