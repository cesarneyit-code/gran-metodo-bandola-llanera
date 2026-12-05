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
      instrumentName = \markup { \bold \normalsize "18" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 72
        \key d \major
        \time 3/4
        d8\downbow^\markup { \box \tiny \bold "Z2" }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" }^\markup { \sans \bold \small "D — Voz (mf)" } fis'4-1\upbow->_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Fa#" } g'8-2\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Sol" } a'4-4\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } | g'8-2\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Sol" }^\markup { \sans \bold \small "G6" } fis'8-1\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Fa#" } e'4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Mi" } d'4-4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } | d8\downbow^\markup { \box \tiny \bold "Z4 (Eco)" }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" }^\markup { \sans \bold \small "D — Eco (p)" } fis'4-1\upbow->_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Fa#" } g'8-2\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Sol" } a'4-4\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } | g'8-2\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Sol" }^\markup { \sans \bold \small "A7" } fis'8-1\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Fa#" } e'4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Mi" } cis'4-3\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Do#" } | \break b,8-1\downbow^\markup { \box \tiny \bold "Z2" }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Si" }^\markup { \sans \bold \small "Bm — Voz (clímax)" } d'4-4\upbow->_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } fis'8-1\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Fa#" } a'4-4\upbow->_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } | g'8-2\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Sol" }^\markup { \sans \bold \small "Em → A7" } fis'8-1\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Fa#" } e'8\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Mi" } cis'8-3\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Do#" } b4-1\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Si" } | a,8\downbow^\markup { \box \tiny \bold "Z4 (Eco)" }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" }^\markup { \sans \bold \small "A7 — Eco (p)" } cis'4-3\upbow->_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Do#" } b8-1\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Si" } a4\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } | d4\downbow^\markup { \box \tiny \bold "Z2" }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" }^\markup { \sans \bold \small "D — Cierre" } d'2-4\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>8 <fis'\1>4 <g'\1>8 <a'\1>4 | <g'\1>8 <fis'\1>8 <e'\1>4 <d'\2>4 | <d\3>8 <fis'\1>4 <g'\1>8 <a'\1>4 | <g'\1>8 <fis'\1>8 <e'\1>4 <cis'\2>4 | <b,\4>8 <d'\2>4 <fis'\1>8 <a'\1>4 | <g'\1>8 <fis'\1>8 <e'\1>8 <cis'\2>8 <b\2>4 | <a,\4>8 <cis'\2>4 <b\2>8 <a\2>4 | <d\3>4 <d'\2>2 | \bar "|."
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
