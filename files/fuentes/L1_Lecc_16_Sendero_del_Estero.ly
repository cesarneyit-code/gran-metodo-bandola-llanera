\version "2.24.4"
#(set-global-staff-size 16.3)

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
        d4\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" }^\markup { \sans \bold \small "D" } a4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } cis'4-3\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Do#" } | b4-1\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Si" }^\markup { \sans \bold \small "Bm" } d'4-4\downbow->_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } b4-1\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Si" } | b8-1\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Si" }^\markup { \sans \bold \small "G" } a8\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } g4-4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Sol" } fis4-3\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Fa#" } | e4-1\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Mi" }^\markup { \sans \bold \small "A7" } cis'2-3\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Do#" } | \break d'4-4\downbow->_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" }^\markup { \sans \bold \small "D" } cis'8-3\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Do#" } b8-1\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Si" } a4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } | e4-1\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Mi" }^\markup { \sans \bold \small "Em (sin salto 1→1)" } g4-4\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Sol" } b4-1\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Si" } | cis'8-3\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Do#" }^\markup { \sans \bold \small "A7" } b8-1\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Si" } a4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } cis4-3\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Do#" } | d4\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" }^\markup { \sans \bold \small "D (octava abierta)" } d'2-4\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>4 <a\2>4 <cis'\2>4 | <b\2>4 <d'\2>4 <b\2>4 | <b\2>8 <a\2>8 <g\3>4 <fis\3>4 | <e\3>4 <cis'\2>2 | <d'\2>4 <cis'\2>8 <b\2>8 <a\2>4 | <e\3>4 <g\3>4 <b\2>4 | <cis'\2>8 <b\2>8 <a\2>4 <cis\4>4 | <d\3>4 <d'\2>2 | \bar "|."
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
