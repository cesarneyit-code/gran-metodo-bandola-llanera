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
      instrumentName = \markup { \bold \normalsize "R.1" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 92
        \key d \major
        \time 3/4
        \mark \markup { \box \bold \small "A" } r8^\markup { \column { \sans \bold \small "D" \vspace #0.15 \tiny \italic "(∏)" } } a8\upbow~ a8 d'8-4\upbow fis'4-1\downbow | fis'4-3\downbow^\markup { \sans \bold \small "B7" } cis'8-4\downbow a8\upbow dis4-1\downbow^\markup { \tiny \italic "ap." } | r8^\markup { \column { \sans \bold \small "Em" \vspace #0.15 \tiny \italic "(∏)" } } e8-1\upbow~ e8-1 b8-2\upbow g'4-3\downbow | fis'8-1\downbow(^\markup { \tiny \bold "P.O." }^\markup { \sans \bold \small "A7" } e'8) cis'2-3\downbow^\markup { \tiny \italic "ap." } | \break r8^\markup { \column { \sans \bold \small "D" \vspace #0.15 \tiny \italic "(∏)" } } a8\upbow~ a8 e'8\upbow fis'4-1\downbow | fis'4-1\downbow^\markup { \sans \bold \small "D7 (I7 → IV)" } c'4-2\downbow a4\downbow | b8-1\downbow^\markup { \sans \bold \small "G → A7" } d'8-4\upbow cis'4-3\downbow a4\downbow | d'2-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } d4\downbow^\markup { \tiny \italic "ap." } | \break \mark \markup { \box \bold \small "B" } <b g'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" }^\markup { \sans \bold \small "G (Sextas)" } <cis' a'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } <b g'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } | <a fis'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" }^\markup { \sans \bold \small "D" } d'4-4\downbow a4\downbow | b,4-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "B7" } <dis a fis'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } fis'4-3\downbow | g'4-3\downbow->^\markup { \sans \bold \small "Em" } fis'8-1\downbow(^\markup { \tiny \bold "P.O." } e'8) b4-2\downbow | \break b,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bm (½CII)" } <fis b fis'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } a'4-4\downbow-> | g'4-2\downbow^\markup { \sans \bold \small "G" } fis'8-1\downbow e'8\upbow b4-1\downbow | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7 (Baixaria)" } cis'8-3\downbow b8-1\upbow cis4-3\downbow^\markup { \tiny \italic "ap." } | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <a, d a fis'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        s8 <a\2>8~ <a\2>8 <d'\2>8 <fis'\1>4 | <fis'\1>4 <cis'\2>8 <a\2>8 <dis\3>4 | s8 <e\3>8~ <e\3>8 <b\2>8 <g'\1>4 | <fis'\1>8( <e'\1>8) <cis'\2>2 | s8 <a\2>8~ <a\2>8 <e'\1>8 <fis'\1>4 | <fis'\1>4 <c'\2>4 <a\2>4 | <b\2>8 <d'\2>8 <cis'\2>4 <a\2>4 | <d'\2>2 <d\3>4 | <b\2 g'\1>4 <cis'\2 a'\1>4 <b\2 g'\1>4 | <a\2 fis'\1>4 <d'\2>4 <a\2>4 | <b,\4>4 <dis\3 a\2 fis'\1>4 <fis'\1>4 | <g'\1>4 <fis'\1>8( <e'\1>8) <b\2>4 | <b,\4>4 <fis\3 b\2 fis'\1>4 <a'\1>4 | <g'\1>4 <fis'\1>8 <e'\1>8 <b\2>4 | <a,\4>4 <cis'\2>8 <b\2>8 <cis\4>4 | <d\3>4 <a,\4 d\3 a\2 fis'\1>2 | \bar "|."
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
        \time 3/4
        <a d' fis' a'>4\downbow <a d' fis' a'>8\upbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow | <a b dis' fis'>4\downbow <a b dis' fis'>8\upbow <a b dis' fis'>8-.->^\markup { \tiny \bold "ch" } <a b dis' fis'>8\upbow <a b dis' fis'>8\downbow | <b e' g' b'>4\downbow <b e' g' b'>8\upbow <b e' g' b'>8-.->^\markup { \tiny \bold "ch" } <b e' g' b'>8\upbow <b e' g' b'>8\downbow | <a cis' e' g'>4\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow | <a d' fis' a'>4\downbow <a d' fis' a'>8\upbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow | <a c' d' fis'>4\downbow <a c' d' fis'>8\upbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } <a c' d' fis'>8\upbow <a c' d' fis'>8\downbow | <a cis' e' g'>4\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow | <a d' fis' a'>4\downbow <a d' fis' a'>8\upbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow | <b d' g' b'>8\downbow <b d' g' b'>8\upbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } | <a d' fis' a'>8\downbow <a d' fis' a'>8\upbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } | <a b dis' fis'>8\downbow <a b dis' fis'>8\upbow <a b dis' fis'>8-.->^\markup { \tiny \bold "ch" } <a b dis' fis'>8\upbow <a b dis' fis'>8\downbow <a b dis' fis'>8-.->^\markup { \tiny \bold "ch" } | <b e' g' b'>8\downbow <b e' g' b'>8\upbow <b e' g' b'>8-.->^\markup { \tiny \bold "ch" } <b e' g' b'>8\upbow <b e' g' b'>8\downbow <b e' g' b'>8-.->^\markup { \tiny \bold "ch" } | <b d' fis' b'>8\downbow <b d' fis' b'>8\upbow <b d' fis' b'>8-.->^\markup { \tiny \bold "ch" } <b d' fis' b'>8\upbow <b d' fis' b'>8\downbow <b d' fis' b'>8-.->^\markup { \tiny \bold "ch" } | <b d' g' b'>8\downbow <b d' g' b'>8\upbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' g'>8\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | <a d' fis' a'>2.\downbow |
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
        \time 3/4
        r4 a,4 d,4-> | r4 fis,4 b,4-> | r4 b,4 e,4-> | r4 e,4 a,,4-> | r4 a,4 d,4-> | r4 d,4 fis,4-> | r4 g,4 a,,4-> | r4 a,4 d,4-> | r4 d,4 g,4-> | r4 a,4 d,4-> | r4 fis,4 b,4-> | r4 b,4 e,4-> | r4 fis,4 b,4-> | r4 d,4 g,4-> | r4 a,,4 cis,4-> | d,2.-> |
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
