\version "2.24.4"
#(set-global-staff-size 15.8)

\paper {
  paper-width = 175\mm
  left-margin = 0\mm
  right-margin = 8\mm
  indent = 12\mm
  short-indent = 5\mm
  tagline = ##f
}

bandolaTuning = \stringTuning <a, d a e'>

\score {
  <<
    \new StaffGroup \with {
      instrumentName = \markup { \bold \normalsize "R.5" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 66
        \key g \major
        \time 6/8
        \mark \markup { \box \bold \small "Llamado" } <d' b'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" }^\markup { \sans \bold \small "G" } <d' b'>8_\markup { \halign #0.45 \tiny \italic \bold "P+a" } <c' a'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } <b g'>8_\markup { \halign #0.45 \tiny \italic \bold "P+a" } | <c' a'>8_\markup { \halign #0.45 \tiny \italic \bold "P+a" }^\markup { \sans \bold \small "C → D7" } a8\downbow e8-1\upbow d8\downbow-> fis8-3\upbow a8\downbow | g8-1\downbow->^\markup { \sans \bold \small "G (Pos. V)" } d'8-1\upbow b'8-3\downbow d''8-4\downbow-> b'8-1\upbow f'8-2\downbow | a'8-1\downbow->^\markup { \sans \bold \small "D7 → G" } g'8-2\upbow fis'8-1\downbow <d g d' b'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \break \mark \markup { \box \bold \small "Jala'o" } g8-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G" } g'8-2_\markup { \italic \bold "c↑" } fis8-3\downbow^\markup { \tiny \italic "ap." } g'8-2_\markup { \italic \bold "c↑" } e8-1\downbow^\markup { \tiny \italic "ap." } g'8-2_\markup { \italic \bold "c↑" } | c8-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "C" } e'8_\markup { \italic \bold "c↑" } e8-1\downbow^\markup { \tiny \italic "ap." } e'8_\markup { \italic \bold "c↑" } c'8-3\downbow^\markup { \tiny \italic "ap." } e'8_\markup { \italic \bold "c↑" } | d8\downbow^\markup { \sans \bold \small "D7 (Roll)" } a8_\markup { \italic \bold "m↑" } c'8-2_\markup { \italic \bold "a↑" } fis'8-1_\markup { \italic \bold "c↑" } c'8-2_\markup { \italic \bold "a↑" } a8_\markup { \italic \bold "m↑" } | g8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G" } d'8-1_\markup { \italic \bold "m↑" } b'8-3_\markup { \italic \bold "a↑" } <d g d' b'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d'\2 b'\1>4 <d'\2 b'\1>8 <c'\2 a'\1>4 <b\2 g'\1>8 | <c'\2 a'\1>8 <a\2>8 <e\3>8 <d\3>8 <fis\3>8 <a\2>8 | <g\3>8 <d'\2>8 <b'\1>8 <d''\1>8 <b'\1>8 <f'\2>8 | <a'\1>8 <g'\1>8 <fis'\1>8 <d\4 g\3 d'\2 b'\1>4. | <g\3>8 <g'\1>8 <fis\3>8 <g'\1>8 <e\3>8 <g'\1>8 | <c\4>8 <e'\1>8 <e\3>8 <e'\1>8 <c'\2>8 <e'\1>8 | <d\3>8 <a\2>8 <c'\2>8 <fis'\1>8 <c'\2>8 <a\2>8 | <g\3>8 <d'\2>8 <b'\1>8 <d\4 g\3 d'\2 b'\1>4. | \bar "|."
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
        \key g \major
        \time 6/8
        <b d' g' b'>8\downbow <b d' g' b'>8\upbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } | <a c' d' fis'>8\downbow <a c' d' fis'>8\upbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } <a c' d' fis'>8\upbow <a c' d' fis'>8\downbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } | <b d' g' b'>8\downbow <b d' g' b'>8\upbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } | <b d' g' b'>8\downbow <b d' g' b'>8\upbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } | <b d' g' b'>8\downbow <b d' g' b'>8\upbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } | <g c' e' g'>8\downbow <g c' e' g'>8\upbow <g c' e' g'>8-.->^\markup { \tiny \bold "ch" } <g c' e' g'>8\upbow <g c' e' g'>8\downbow <g c' e' g'>8-.->^\markup { \tiny \bold "ch" } | <a c' d' fis'>8\downbow <a c' d' fis'>8\upbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } <a c' d' fis'>8\upbow <a c' d' fis'>8\downbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } | <b d' g' b'>2.\downbow |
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
        \key g \major
        \time 6/8
        r4 d,4 g,4-> | r4 c,4 d,4-> | r4 d,4 g,4-> | r4 d,4 g,4-> | r4 d,4 g,4-> | r4 g,4 c,4-> | r4 a,4 d,4-> | g,2.-> |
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
