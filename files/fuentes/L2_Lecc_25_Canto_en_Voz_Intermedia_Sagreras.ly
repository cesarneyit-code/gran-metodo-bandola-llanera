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
        d8-4\downbow^\markup { \sans \bold \small "D (Destaca m↑> en voz central)" } a8_\markup { \italic \bold "m↑>" } fis'8-1_\markup { \italic \bold "c↑" } d8-4\downbow b8-1_\markup { \italic \bold "m↑>" } fis'8-1_\markup { \italic \bold "c↑" } | b,8-1\downbow^\markup { \sans \bold \small "G/B" } d'8-4_\markup { \italic \bold "m↑>" } g'8-2_\markup { \italic \bold "c↑" } b,8-1\downbow b8-1_\markup { \italic \bold "m↑>" } g'8-2_\markup { \italic \bold "c↑" } | a,8\downbow^\markup { \sans \bold \small "A7" } cis'8-3_\markup { \italic \bold "m↑>" } e'8_\markup { \italic \bold "c↑" } a,8\downbow b8-1_\markup { \italic \bold "m↑>" } e'8_\markup { \italic \bold "c↑" } | d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } d'4-4_\markup { \italic \bold "m↑>" } <d d a fis'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\4>8 <a\2>8 <fis'\1>8 <d\4>8 <b\2>8 <fis'\1>8 | <b,\4>8 <d'\2>8 <g'\1>8 <b,\4>8 <b\2>8 <g'\1>8 | <a,\4>8 <cis'\2>8 <e'\1>8 <a,\4>8 <b\2>8 <e'\1>8 | <d\3>8 <d'\2>4 <d\4 d\3 a\2 fis'\1>4. | \bar "|."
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
