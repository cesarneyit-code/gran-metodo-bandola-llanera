\version "2.24.4"
#(set-global-staff-size 15.6)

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
      instrumentName = \markup { \bold \normalsize "R.3" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 62
        \key d \major
        \time 6/8
        \mark \markup { \box \bold \small "Llamado" } d8\downbow->^\markup { \sans \bold \small "D" } a8\upbow fis'8-1\downbow a'8-4\downbow-> fis'8-1\upbow a8\downbow | g8-4\downbow->^\markup { \sans \bold \small "G" } b8-1\upbow g'8-2\downbow a'8-4\downbow-> g'8-2\upbow fis'8-1\downbow | a,8\downbow->^\markup { \sans \bold \small "A7" } e8-1\upbow cis'8-3\downbow g'8-2\downbow-> e'8\upbow cis'8-3\downbow | a8\downbow->^\markup { \sans \bold \small "A7" } fis8-3\upbow e8-1\downbow a,4.\downbow^\markup { \tiny \italic "ap." } | \break \mark \markup { \box \bold \small "Floreo" } fis'8-1\downbow->^\markup { \sans \bold \small "D" } g'8-2\upbow a'8-4\downbow g'8-2\downbow-> fis'8-1\upbow d'8-4\downbow | b8-1\downbow->^\markup { \sans \bold \small "G" } e'8\upbow g'8-2\downbow fis'8-1\downbow->(^\markup { \tiny \bold "P.O." } e'8) b8-1\downbow | cis'8-3\downbow->^\markup { \sans \bold \small "A7" } e'8\upbow g'8-2\downbow fis'8-1\downbow-> e'8\upbow cis'8-3\downbow | d'8-4\downbow->^\markup { \sans \bold \small "D" } a8\upbow fis8-3\downbow d4.\downbow^\markup { \tiny \italic "ap." } | \break \mark \markup { \box \bold \small "Segundeo" } d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } fis'8-1_\markup { \italic \bold "a↑" } fis8-3\downbow^\markup { \tiny \italic "ap." } fis'8-1_\markup { \italic \bold "a↑" } a,8\downbow^\markup { \tiny \italic "ap." } fis'8-1_\markup { \italic \bold "a↑" } | b,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G/B" } g'8-2_\markup { \italic \bold "c↑" } d8\downbow^\markup { \tiny \italic "ap." } g'8-2_\markup { \italic \bold "c↑" } g8-4\downbow^\markup { \tiny \italic "ap." } g'8-2_\markup { \italic \bold "c↑" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } cis'8-3_\markup { \italic \bold "a↑" } b,8-1\downbow^\markup { \tiny \italic "ap." } cis'8-3_\markup { \italic \bold "a↑" } cis8-4\downbow^\markup { \tiny \italic "ap." } cis'8-3_\markup { \italic \bold "a↑" } | d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } fis'8-1_\markup { \italic \bold "a↑" } fis8-3\downbow^\markup { \tiny \italic "ap." } d'4.-4\downbow^\markup { \tiny \italic "ap." } | \break \mark \markup { \box \bold \small "Coda" } a,8\downbow^\markup { \sans \bold \small "D/A (Roll)" } d8_\markup { \italic \bold "m↑" } a8_\markup { \italic \bold "a↑" } fis'8-1_\markup { \italic \bold "c↑" } a8_\markup { \italic \bold "a↑" } d8_\markup { \italic \bold "m↑" } | b,8-1\downbow^\markup { \sans \bold \small "G/B" } d8_\markup { \italic \bold "m↑" } b8-2_\markup { \italic \bold "a↑" } g'8-3_\markup { \italic \bold "c↑" } b8-2_\markup { \italic \bold "a↑" } d8_\markup { \italic \bold "m↑" } | a,8\downbow^\markup { \sans \bold \small "A7" } e8-1_\markup { \italic \bold "m↑" } cis'8-3_\markup { \italic \bold "a↑" } g'8-2_\markup { \italic \bold "c↑" } cis'8-3_\markup { \italic \bold "a↑" } e8-1_\markup { \italic \bold "m↑" } | d'16-4\downbow^\markup { \sans \bold \small "D" } d'16\upbow d'8\downbow a8\upbow <a, d a fis'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\3>8 <a\2>8 <fis'\1>8 <a'\1>8 <fis'\1>8 <a\2>8 | <g\3>8 <b\2>8 <g'\1>8 <a'\1>8 <g'\1>8 <fis'\1>8 | <a,\4>8 <e\3>8 <cis'\2>8 <g'\1>8 <e'\1>8 <cis'\2>8 | <a\2>8 <fis\3>8 <e\3>8 <a,\4>4. | <fis'\1>8 <g'\1>8 <a'\1>8 <g'\1>8 <fis'\1>8 <d'\2>8 | <b\2>8 <e'\1>8 <g'\1>8 <fis'\1>8( <e'\1>8) <b\2>8 | <cis'\2>8 <e'\1>8 <g'\1>8 <fis'\1>8 <e'\1>8 <cis'\2>8 | <d'\2>8 <a\2>8 <fis\3>8 <d\3>4. | <d\3>8 <fis'\1>8 <fis\3>8 <fis'\1>8 <a,\4>8 <fis'\1>8 | <b,\4>8 <g'\1>8 <d\3>8 <g'\1>8 <g\3>8 <g'\1>8 | <a,\4>8 <cis'\2>8 <b,\4>8 <cis'\2>8 <cis\4>8 <cis'\2>8 | <d\3>8 <fis'\1>8 <fis\3>8 <d'\2>4. | <a,\4>8 <d\3>8 <a\2>8 <fis'\1>8 <a\2>8 <d\3>8 | <b,\4>8 <d\3>8 <b\2>8 <g'\1>8 <b\2>8 <d\3>8 | <a,\4>8 <e\3>8 <cis'\2>8 <g'\1>8 <cis'\2>8 <e\3>8 | <d'\2>16 <d'\2>16 <d'\2>8 <a\2>8 <a,\4 d\3 a\2 fis'\1>4. | \bar "|."
      }
    >>
    \new StaffGroup << 
      \new Staff \with {
        instrumentName = \markup { \small "Cuatro" }
        shortInstrumentName = \markup { \tiny "Ctro." }
        midiInstrument = "acoustic guitar (nylon)"
        fontSize = #-2.5
        \override StaffSymbol.staff-space = #(magstep -2.5)
      } {
        \clef "treble"
        \key d \major
        \time 6/8
        <a d' fis' a'>8\downbow <a d' fis' a'>8\upbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } | <b d' g' b'>8\downbow <b d' g' b'>8\upbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' g'>8\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' g'>8\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | <a d' fis' a'>8\downbow <a d' fis' a'>8\upbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } | <b d' g' b'>8\downbow <b d' g' b'>8\upbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' g'>8\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | <a d' fis' a'>8\downbow <a d' fis' a'>8\upbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } | <a d' fis' a'>8\downbow <a d' fis' a'>8\upbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } | <b d' g' b'>8\downbow <b d' g' b'>8\upbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' g'>8\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | <a d' fis' a'>8\downbow <a d' fis' a'>8\upbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } | <a d' fis' a'>8\downbow <a d' fis' a'>8\upbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } | <b d' g' b'>8\downbow <b d' g' b'>8\upbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' g'>8\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | <a d' fis' a'>2.\downbow |
        \bar "|."
      }
      \new Staff \with {
        instrumentName = \markup { \small "Bajo" }
        shortInstrumentName = \markup { \tiny "Bajo" }
        midiInstrument = "acoustic bass"
        fontSize = #-2.5
        \override StaffSymbol.staff-space = #(magstep -2.5)
      } {
        \clef "bass"
        \key d \major
        \time 6/8
        r4 a,4 d,4-> | r4 d,4 g,4-> | r4 e,4 a,,4-> | r4 e,4 a,,4-> | r4 a,4 d,4-> | r4 d,4 g,4-> | r4 e,4 a,,4-> | r4 a,4 d,4-> | r4 a,4 d,4-> | r4 d,4 g,4-> | r4 e,4 a,,4-> | r4 a,4 d,4-> | r4 a,4 d,4-> | r4 d,4 g,4-> | r4 e,4 a,,4-> | d,2.-> |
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
