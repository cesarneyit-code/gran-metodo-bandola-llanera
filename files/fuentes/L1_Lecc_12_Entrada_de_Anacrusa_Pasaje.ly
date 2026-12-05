\version "2.24.4"
#(set-global-staff-size 16.2)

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
      instrumentName = \markup { \bold \normalsize "12" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 78
        \key d \major
        \time 3/4
        r8^\markup { \column { \sans \bold \small "En 3ª cuerda" \vspace #0.15 \tiny \italic "(∏)" } } d8\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } e8-1\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Mi" } fis8-3\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Fa#" } g4-4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Sol" } | fis8-3\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Fa#" }^\markup { \sans \bold \small "Respuesta sincopada" } e4-1\upbow->_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Mi" } d8\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } d4\upbow | r8^\markup { \column { \sans \bold \small "Mismo gesto" \vspace #0.15 \tiny \italic "(∏)" } } e8-1\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Mi" } fis8-3\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Fa#" } g8-4\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Sol" } fis4-3\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Fa#" } | e4-1\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Mi" } d2\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } | \break r8^\markup { \column { \sans \bold \small "D («El Desvelo»)" \vspace #0.15 \tiny \italic "(∏)" } } a,8\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } b,8-1\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Si" } cis8-3\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Do#" } d4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } | e8-1\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Mi" }^\markup { \sans \bold \small "G" } g4-4\upbow->_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Sol" } fis8-3\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Fa#" } e4-1\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Mi" } | r8^\markup { \column { \sans \bold \small "A7" \vspace #0.15 \tiny \italic "(∏)" } } fis8-3\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Fa#" } e8-1\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Mi" } d8\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } cis4-3\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Do#" } | d8\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" }^\markup { \sans \bold \small "D (corte)" } fis8-3\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Fa#" } a,4\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } d4\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        s8 <d\3>8 <e\3>8 <fis\3>8 <g\3>4 | <fis\3>8 <e\3>4 <d\3>8 <d\3>4 | s8 <e\3>8 <fis\3>8 <g\3>8 <fis\3>4 | <e\3>4 <d\3>2 | s8 <a,\4>8 <b,\4>8 <cis\4>8 <d\3>4 | <e\3>8 <g\3>4 <fis\3>8 <e\3>4 | s8 <fis\3>8 <e\3>8 <d\3>8 <cis\4>4 | <d\3>8 <fis\3>8 <a,\4>4 <d\3>4 | \bar "|."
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
