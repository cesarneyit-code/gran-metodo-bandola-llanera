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
      instrumentName = \markup { \bold \normalsize "11" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 72
        \key d \major
        \time 3/4
        d8-4\downbow^\markup { \sans \bold \small "D" } fis8-3_\markup { \italic \bold "m↑" } a8_\markup { \italic \bold "a↑" } fis'8-1_\markup { \italic \bold "c↑>" } a8_\markup { \italic \bold "a↑" } fis8-3_\markup { \italic \bold "m↑" } | b,8-1\downbow^\markup { \sans \bold \small "Bm (CII)" } fis8-3_\markup { \italic \bold "m↑" } b8-1_\markup { \italic \bold "a↑" } a'8-4_\markup { \italic \bold "c↑>" } b8-1_\markup { \italic \bold "a↑" } fis8-3_\markup { \italic \bold "m↑" } | d8-1\downbow^\markup { \sans \bold \small "G" } g8-1_\markup { \italic \bold "m↑" } d'8-1_\markup { \italic \bold "a↑" } b'8-3_\markup { \italic \bold "c↑>" } d'8-1_\markup { \italic \bold "a↑" } g8-1_\markup { \italic \bold "m↑" } | a,8\downbow^\markup { \sans \bold \small "A7" } e8-1_\markup { \italic \bold "m↑" } cis'8-3_\markup { \italic \bold "a↑" } a'8-4_\markup { \italic \bold "c↑>" } g'8-2_\markup { \italic \bold "c↑>" } cis'8-3_\markup { \italic \bold "a↑" } | \break fis8-3\downbow^\markup { \sans \bold \small "D/F#" } a8_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "a↑" } a'8-4_\markup { \italic \bold "c↑>" } fis'8-1_\markup { \italic \bold "a↑" } a8_\markup { \italic \bold "m↑" } | b,8-1\downbow^\markup { \sans \bold \small "Em7" } e8-1_\markup { \italic \bold "m↑" } a8_\markup { \italic \bold "a↑" } g'8-2_\markup { \italic \bold "c↑>" } a8_\markup { \italic \bold "a↑" } e8-1_\markup { \italic \bold "m↑" } | a,8\downbow^\markup { \sans \bold \small "A7" } e8-1_\markup { \italic \bold "m↑" } cis'8-3_\markup { \italic \bold "a↑" } e'8_\markup { \italic \bold "c↑>" } cis'8-3_\markup { \italic \bold "a↑" } e8-1_\markup { \italic \bold "m↑" } | d8\downbow^\markup { \sans \bold \small "D" } a8_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "a↑" } <d fis d' a'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\4>8 <fis\3>8 <a\2>8 <fis'\1>8 <a\2>8 <fis\3>8 | <b,\4>8 <fis\3>8 <b\2>8 <a'\1>8 <b\2>8 <fis\3>8 | <d\4>8 <g\3>8 <d'\2>8 <b'\1>8 <d'\2>8 <g\3>8 | <a,\4>8 <e\3>8 <cis'\2>8 <a'\1>8 <g'\1>8 <cis'\2>8 | <fis\3>8 <a\2>8 <fis'\1>8 <a'\1>8 <fis'\1>8 <a\2>8 | <b,\4>8 <e\3>8 <a\2>8 <g'\1>8 <a\2>8 <e\3>8 | <a,\4>8 <e\3>8 <cis'\2>8 <e'\1>8 <cis'\2>8 <e\3>8 | <d\3>8 <a\2>8 <fis'\1>8 <d\4 fis\3 d'\2 a'\1>4. | \bar "|."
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
