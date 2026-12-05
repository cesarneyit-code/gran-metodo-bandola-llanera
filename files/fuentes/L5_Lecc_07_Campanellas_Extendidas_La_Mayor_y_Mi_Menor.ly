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
      instrumentName = \markup { \bold \normalsize "7" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 76
        \key a \major
        \time 6/8
        a,8\downbow^\markup { \sans \bold \small "A" } gis8-3_\markup { \italic \bold "m↑" } a8_\markup { \italic \bold "a↑" } e'8-4\downbow e'8_\markup { \italic \bold "c↑" } a'8-1_\markup { \italic \bold "c↑>" } | d8\downbow^\markup { \sans \bold \small "D" } fis'8-3_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "c↑" } e'8-1_\markup { \italic \bold "m↑" } a'8-1_\markup { \italic \bold "a↑" } d''8-4_\markup { \italic \bold "c↑>" } | b,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "E7" } d'8-3_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "c↑" } fis'8-4_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "c↑" } b'8-1_\markup { \italic \bold "a↑>" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A" } gis'8-3_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "c↑" } cis''4.-1_\markup { \italic \bold "c↑>" } | \break fis8-1\downbow^\markup { \sans \bold \small "F#m" } e'8-4_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "c↑" } fis'8-1_\markup { \italic \bold "a↑" } a8_\markup { \italic \bold "m↑" } a'8-4_\markup { \italic \bold "c↑>" } | b,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bm → E7" } d'8-4_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "c↑" } e8-1\downbow d'8-4_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "c↑" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A → D → E7" } cis'8-3_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "c↑" } d'8-4_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "c↑" } b8-1_\markup { \italic \bold "m↑" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A" } cis'8-3_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "c↑" } <a, e cis' a'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <a,\4>8 <gis\3>8 <a\2>8 <e'\2>8 <e'\1>8 <a'\1>8 | <d\3>8 <fis'\2>8 <e'\1>8 <e'\2>8 <a'\1>8 <d''\1>8 | <b,\4>8 <d'\2>8 <e'\1>8 <fis'\2>8 <e'\1>8 <b'\1>8 | <a,\4>8 <gis'\2>8 <e'\1>8 <cis''\1>4. | <fis\3>8 <e'\2>8 <e'\1>8 <fis'\1>8 <a\2>8 <a'\1>8 | <b,\4>8 <d'\2>8 <e'\1>8 <e\3>8 <d'\2>8 <e'\1>8 | <a,\4>8 <cis'\2>8 <e'\1>8 <d'\2>8 <e'\1>8 <b\2>8 | <a,\4>8 <cis'\2>8 <e'\1>8 <a,\4 e\3 cis'\2 a'\1>4. | \bar "|."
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
