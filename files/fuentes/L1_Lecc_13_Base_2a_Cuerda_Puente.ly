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
      instrumentName = \markup { \bold \normalsize "13" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 68
        \key d \major
        \time 4/4
        a4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" }^\markup { \sans \bold \small "2ª cuerda (=La3): 4 golpes" } a4\upbow a4\downbow a4\upbow | b4-1\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Si" } b4\upbow b4\downbow b4\upbow | cis'4-3\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Do#" } cis'4\upbow cis'4\downbow cis'4\upbow | d'4-4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" }^\markup { \sans \bold \small "Cumbre (afloja 1 y 3)" } d'4\upbow d'4\downbow d'4\upbow | \break a4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" }^\markup { \sans \bold \small "2 golpes por nota" } a4\upbow b4-1\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Si" } b4\upbow | cis'4-3\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Do#" } cis'4\upbow d'4-4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } d'4\upbow | cis'4-3\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Do#" }^\markup { \sans \bold \small "Descenso preparado" } cis'4\upbow b4-1\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Si" } b4\upbow | a4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" }^\markup { \sans \bold \small "Cierre en Re4" } a4\upbow d'2-4\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 4/4
        <a\2>4 <a\2>4 <a\2>4 <a\2>4 | <b\2>4 <b\2>4 <b\2>4 <b\2>4 | <cis'\2>4 <cis'\2>4 <cis'\2>4 <cis'\2>4 | <d'\2>4 <d'\2>4 <d'\2>4 <d'\2>4 | <a\2>4 <a\2>4 <b\2>4 <b\2>4 | <cis'\2>4 <cis'\2>4 <d'\2>4 <d'\2>4 | <cis'\2>4 <cis'\2>4 <b\2>4 <b\2>4 | <a\2>4 <a\2>4 <d'\2>2 | \bar "|."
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
