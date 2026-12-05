\version "2.24.4"
#(set-global-staff-size 17.6)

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
      instrumentName = \markup { \bold \normalsize "25" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 56
        \key d \major
        \time 6/8
        d8\downbow^\markup { \sans \bold \small "D (Destaca m↑> en voz central)" } a8_\markup { \italic \bold "m↑>" } fis'8-1_\markup { \italic \bold "c↑" } d8\downbow b8-2_\markup { \italic \bold "m↑>" } fis'8-1_\markup { \italic \bold "c↑" } | b,8-1\downbow^\markup { \sans \bold \small "G/B" } d'8-4_\markup { \italic \bold "m↑>" } g'8-2_\markup { \italic \bold "c↑" } b,8-1\downbow b8-1_\markup { \italic \bold "m↑>" } g'8-2_\markup { \italic \bold "c↑" } | a,8\downbow^\markup { \sans \bold \small "A7" } cis'8-3_\markup { \italic \bold "m↑>" } e'8_\markup { \italic \bold "c↑" } a,8\downbow b8-1_\markup { \italic \bold "m↑>" } e'8_\markup { \italic \bold "c↑" } | d8\downbow^\markup { \sans \bold \small "D → D7" } d'8-4_\markup { \italic \bold "m↑>" } fis'8-1_\markup { \italic \bold "c↑" } fis8-3\downbow c'8-2_\markup { \italic \bold "m↑>" } fis'8-1_\markup { \italic \bold "c↑" } | \break d8-1\downbow^\markup { \sans \bold \small "G (Pos. V)" } e'8-3_\markup { \italic \bold "m↑>" } b'8-4_\markup { \italic \bold "c↑" } d8-1\downbow d'8-1_\markup { \italic \bold "m↑>" } b'8-4_\markup { \italic \bold "c↑" } | fis8-1\downbow^\markup { \sans \bold \small "D/F#" } d'8-2_\markup { \italic \bold "m↑>" } a'8-3_\markup { \italic \bold "c↑" } fis8-1\downbow cis'8-1_\markup { \italic \bold "m↑>" } a'8-3_\markup { \italic \bold "c↑" } | e8-1\downbow^\markup { \sans \bold \small "Em → A7" } b8-2_\markup { \italic \bold "m↑>" } g'8-3_\markup { \italic \bold "c↑" } a,8\downbow cis'8-3_\markup { \italic \bold "m↑>" } e'8_\markup { \italic \bold "c↑" } | d8\downbow^\markup { \sans \bold \small "D" } d'4-4_\markup { \italic \bold "m↑>" } <a, d a fis'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\3>8 <a\2>8 <fis'\1>8 <d\3>8 <b\2>8 <fis'\1>8 | <b,\4>8 <d'\2>8 <g'\1>8 <b,\4>8 <b\2>8 <g'\1>8 | <a,\4>8 <cis'\2>8 <e'\1>8 <a,\4>8 <b\2>8 <e'\1>8 | <d\3>8 <d'\2>8 <fis'\1>8 <fis\3>8 <c'\2>8 <fis'\1>8 | <d\4>8 <e'\2>8 <b'\1>8 <d\4>8 <d'\2>8 <b'\1>8 | <fis\3>8 <d'\2>8 <a'\1>8 <fis\3>8 <cis'\2>8 <a'\1>8 | <e\3>8 <b\2>8 <g'\1>8 <a,\4>8 <cis'\2>8 <e'\1>8 | <d\3>8 <d'\2>4 <a,\4 d\3 a\2 fis'\1>4. | \bar "|."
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
