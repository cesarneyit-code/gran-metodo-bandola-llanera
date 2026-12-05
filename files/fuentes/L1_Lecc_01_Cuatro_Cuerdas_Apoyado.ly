\version "2.24.4"
#(set-global-staff-size 16.5)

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
      instrumentName = \markup { \bold \normalsize "1" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 62
        \key d \major
        \time 4/4
        a,4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" }^\markup { \sans \bold \small "4ª al aire (∏ libre)" } a,4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } a,4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } a,4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } | d4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" }^\markup { \sans \bold \small "3ª al aire" } d4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } d4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } d4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } | a4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" }^\markup { \sans \bold \small "2ª al aire" } a4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } a4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } a4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } | e'4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Mi" }^\markup { \sans \bold \small "1ª al aire" } e'4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Mi" } e'4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Mi" } e'4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Mi" } | \break e'4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Mi" }^\markup { \sans \bold \small "Regreso (2 por cuerda)" } e'4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Mi" } a4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } a4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } | d4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } d4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } a,4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } a,4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } | a,4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" }^\markup { \sans \bold \small "1 por cuerda (deja vibrar)" } d4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } a4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } e'4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Mi" } | a4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" }^\markup { \sans \bold \small "Reposo en Re3" } a,4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } d2\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 4/4
        <a,\4>4 <a,\4>4 <a,\4>4 <a,\4>4 | <d\3>4 <d\3>4 <d\3>4 <d\3>4 | <a\2>4 <a\2>4 <a\2>4 <a\2>4 | <e'\1>4 <e'\1>4 <e'\1>4 <e'\1>4 | <e'\1>4 <e'\1>4 <a\2>4 <a\2>4 | <d\3>4 <d\3>4 <a,\4>4 <a,\4>4 | <a,\4>4 <d\3>4 <a\2>4 <e'\1>4 | <a\2>4 <a,\4>4 <d\3>2 | \bar "|."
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
