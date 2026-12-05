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
      instrumentName = \markup { \bold \normalsize "16" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 80
        \key d \major
        \time 3/4
        r8^\markup { \column { \sans \bold \small "D" \vspace #0.15 \tiny \italic "(∏)" } } d8\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } fis8-3\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Fa#" } a8\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } b4-1\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Si" } | a4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" }^\markup { \sans \bold \small "Bm" } fis4-3\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Fa#" } b,4-1\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Si" } | r8^\markup { \column { \sans \bold \small "G" \vspace #0.15 \tiny \italic "(∏)" } } d8\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } g8-4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Sol" } a8\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } b4-1\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Si" } | cis'2-3\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Do#" }^\markup { \sans \bold \small "A7" } a,4\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } | \break r8^\markup { \column { \sans \bold \small "D (Clímax)" \vspace #0.15 \tiny \italic "(∏)" } } a8\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } b8-1\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Si" } cis'8-3\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Do#" } d'4-4\downbow->_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } | e4-1\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Mi" }^\markup { \sans \bold \small "Em (sin salto 1→1)" } g4-4\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Sol" } b4-1\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Si" } | cis'8-3\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Do#" }^\markup { \sans \bold \small "A7" } b8-1\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Si" } a4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } cis4-3\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Do#" } | d4\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" }^\markup { \sans \bold \small "D (octava abierta)" } d'2-4\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        s8 <d\3>8 <fis\3>8 <a\2>8 <b\2>4 | <a\2>4 <fis\3>4 <b,\4>4 | s8 <d\3>8 <g\3>8 <a\2>8 <b\2>4 | <cis'\2>2 <a,\4>4 | s8 <a\2>8 <b\2>8 <cis'\2>8 <d'\2>4 | <e\3>4 <g\3>4 <b\2>4 | <cis'\2>8 <b\2>8 <a\2>4 <cis\4>4 | <d\3>4 <d'\2>2 | \bar "|."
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
