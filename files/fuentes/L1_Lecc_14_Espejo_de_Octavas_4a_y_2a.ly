\version "2.24.4"
#(set-global-staff-size 16.0)

\paper {
  paper-width = 175\mm
  left-margin = 0\mm
  right-margin = 8\mm
  indent = 11\mm
  short-indent = 4\mm
  tagline = ##f
}

bandolaTuning = \stringTuning <a, d a e'>

\score {
  <<
    \new StaffGroup \with {
      instrumentName = \markup { \bold \normalsize "14" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 68
        \key d \major
        \time 4/4
        a,2\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" }^\markup { \sans \bold \small "Tr. 0 (golpe libre)" } a2\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } | b,2-1\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Si" }^\markup { \sans \bold \small "Tr. II (dedo 1)" } b2-1\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Si" } | cis2-3\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Do#" }^\markup { \sans \bold \small "Tr. IV (dedo 3)" } cis'2-3\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Do#" } | d2\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" }^\markup { \sans \bold \small "Octava Re (3ª0 ↔ 2ª5)" } d'2-4\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } | \break a4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" }^\markup { \sans \bold \small "1 golpe por nota en 2ª" } b4-1\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Si" } cis'4-3\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Do#" } d'4-4\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } | cis'4-3\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Do#" }^\markup { \sans \bold \small "Diálogo con bajo libre" } b4-1\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Si" } a4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } a,4\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } | b4-1\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Si" } cis'4-3\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Do#" } d'4-4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } a4\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } | d2\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" }^\markup { \sans \bold \small "Octava final" } d'2-4\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 4/4
        <a,\4>2 <a\2>2 | <b,\4>2 <b\2>2 | <cis\4>2 <cis'\2>2 | <d\3>2 <d'\2>2 | <a\2>4 <b\2>4 <cis'\2>4 <d'\2>4 | <cis'\2>4 <b\2>4 <a\2>4 <a,\4>4 | <b\2>4 <cis'\2>4 <d'\2>4 <a\2>4 | <d\3>2 <d'\2>2 | \bar "|."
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
