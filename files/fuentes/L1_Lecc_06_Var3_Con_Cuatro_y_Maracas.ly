\version "2.24.4"
#(set-global-staff-size 15.4)

\paper {
  paper-width = 175\mm
  left-margin = 0\mm
  right-margin = 8\mm
  indent = 13\mm
  short-indent = 6\mm
  system-system-spacing = #'((basic-distance . 14) (minimum-distance . 10) (padding . 4.0))
  tagline = ##f
}

bandolaTuning = \stringTuning <a, d a e'>

\score {
  <<
    \new StaffGroup \with {
      instrumentName = \markup { \bold \small "6 · Trío" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff {
        \clef "treble_8"
        \tempo 4 = 92
        \key d \major
        \time 3/4
        d8\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" }^\markup { \sans \bold \small "D5 (síncopa llanera)" } a4\upbow->_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } d8\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } a4\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } | d8\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" }^\markup { \sans \bold \small "D5/A (bordón en 3º)" } a8\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } d8\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } a8\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } a,4\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } | d8\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" }^\markup { \sans \bold \small "G6/A (llamado)" } a4\upbow->_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } e'8\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Mi" } a4\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } | a8\downbow->_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" }^\markup { \sans \bold \small "A7sus4" } a8\upbow d4\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } a,4\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } | \break d8\downbow->_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" }^\markup { \sans \bold \small "D5 (cascada 6/8)" } a8\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } e'8\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Mi" } a8\upbow->_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } d8\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } a8\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } | e'8\downbow->_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Mi" }^\markup { \sans \bold \small "Em7/A (clímax)" } e'4\upbow-> a8\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } e'4\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Mi" } | a8\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" }^\markup { \sans \bold \small "A7sus4 (bordoneo)" } d8\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } a,8\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } d8\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } a,4\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } | d8\downbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" }^\markup { \sans \bold \small "D5 (corte llanero)" } a8\upbow_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } a,4\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "La" } d4\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \sans \with-color #(rgb-color 0.22 0.34 0.48) "Re" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
      } {
        \time 3/4
        <d\3>8 <a\2>4 <d\3>8 <a\2>4 | <d\3>8 <a\2>8 <d\3>8 <a\2>8 <a,\4>4 | <d\3>8 <a\2>4 <e'\1>8 <a\2>4 | <a\2>8 <a\2>8 <d\3>4 <a,\4>4 | <d\3>8 <a\2>8 <e'\1>8 <a\2>8 <d\3>8 <a\2>8 | <e'\1>8 <e'\1>4 <a\2>8 <e'\1>4 | <a\2>8 <d\3>8 <a,\4>8 <d\3>8 <a,\4>4 | <d\3>8 <a\2>8 <a,\4>4 <d\3>4 | \bar "|."
      }
    >>
    \new StaffGroup << 
      \new Staff \with {
        instrumentName = \markup { \small "Cuatro" }
        shortInstrumentName = \markup { \tiny "Ctro." }
        fontSize = #-2.5
        \override StaffSymbol.staff-space = #(magstep -2.5)
      } {
        \clef "treble"
        \key d \major
        \time 3/4
        <a d' fis' a'>8\downbow <a d' fis' a'>8\upbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } | <a d' fis' a'>8\downbow <a d' fis' a'>8\upbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } | <b d' g' b'>8\downbow <b d' g' b'>8\upbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } | <a d' e' g'>8\downbow <a d' e' g'>8\upbow <a d' e' g'>8-.->^\markup { \tiny \bold "ch" } <a d' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | <a d' fis' a'>8\downbow <a d' fis' a'>8\upbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } | <b d' e' g'>8\downbow <b d' e' g'>8\upbow <b d' e' g'>8-.->^\markup { \tiny \bold "ch" } <b d' e' g'>8\upbow <b d' e' g'>8\downbow <b d' e' g'>8-.->^\markup { \tiny \bold "ch" } | <a d' e' g'>8\downbow <a d' e' g'>8\upbow <a d' e' g'>8-.->^\markup { \tiny \bold "ch" } <a d' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | <a d' fis' a'>8\downbow <a d' fis' a'>8\upbow <a cis' e' g'>4\downbow-> <a d' fis' a'>4\downbow-> |
        \bar "|."
      }
      \new RhythmicStaff \with {
        instrumentName = \markup { \small "Maracas" }
        shortInstrumentName = \markup { \tiny "Mrc." }
        fontSize = #-2.5
        \override StaffSymbol.staff-space = #(magstep -2.5)
      } {
        \time 3/4
        b8 b8 b8-.-> b8 b8 b8-.-> | b8 b8 b8-.-> b8 b8 b8-.-> | b8 b8 b8-.-> b8 b8 b8-.-> | b8 b8 b8-.-> b8 b8 b8-.-> | b8 b16 b16 b8-.-> b8 b8 b8-.-> | b8 b8 b8-.-> b8 b8 b8-.-> | b8 b8 b8-.-> b8 b8 b8-.-> | b8 b8 b4-.-> b4-.-> |
        \bar "|."
      } >>
  >>
  \layout {
    \context {
      \TabStaff
      \revert TimeSignature.stencil
    }
  }
}
