\version "2.24.4"
#(set-global-staff-size 17.8)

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
        \tempo 4 = 78
        \key d \major
        \time 4/4
        a8\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" }^\markup { \sans \bold \small "4 golpes" } a8\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } a8\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } a8\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } b8-1\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Si" } b8-1\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Si" } b8-1\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Si" } b8-1\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Si" } | cis'8-3\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Do#" } cis'8-3\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Do#" } cis'8-3\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Do#" } cis'8-3\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Do#" } d'8-4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } d'8-4\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } d'8-4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } d'8-4\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } | a8\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" }^\markup { \sans \bold \small "2 golpes" } a8\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } b8-1\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Si" } b8-1\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Si" } cis'8-3\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Do#" } cis'8-3\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Do#" } d'8-4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } d'8-4\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } | cis'8-3\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Do#" } b8-1\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Si" } a4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } d'2-4\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 4/4
        <a\2>8 <a\2>8 <a\2>8 <a\2>8 <b\2>8 <b\2>8 <b\2>8 <b\2>8 | <cis'\2>8 <cis'\2>8 <cis'\2>8 <cis'\2>8 <d'\2>8 <d'\2>8 <d'\2>8 <d'\2>8 | <a\2>8 <a\2>8 <b\2>8 <b\2>8 <cis'\2>8 <cis'\2>8 <d'\2>8 <d'\2>8 | <cis'\2>8 <b\2>8 <a\2>4 <d'\2>2 | \bar "|."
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
