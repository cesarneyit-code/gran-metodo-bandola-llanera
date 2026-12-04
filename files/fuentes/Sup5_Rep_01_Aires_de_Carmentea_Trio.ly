\version "2.24.4"
#(set-global-staff-size 15.8)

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
        \tempo 4 = 98
        \key d \major
        \time 3/4
        \mark \markup { \box \bold \small "A" } r8^\markup { \tiny \italic "(∏)" }^\markup { \sans \bold \small "D" } a8\upbow~ a8 d'8-4\upbow fis'4-1\downbow | fis'4-3\downbow^\markup { \sans \bold \small "B7" } cis'8-4\downbow a8\upbow dis4-1\downbow^\markup { \tiny \italic "ap." } | r8^\markup { \tiny \italic "(∏)" }^\markup { \sans \bold \small "Em" } e8-1\upbow~ e8-1 b8-1\upbow g'4-2\downbow | fis'8-1\downbow(^\markup { \tiny \bold "P.O." }^\markup { \sans \bold \small "A7" } e'8) cis'2-3\downbow^\markup { \tiny \italic "ap." } | \break \mark \markup { \box \bold \small "B" } <b g'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" }^\markup { \sans \bold \small "G" } <cis' a'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } <b g'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } | <a fis'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" }^\markup { \sans \bold \small "D" } d'4-4\downbow a4\downbow | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } cis'8-3\downbow b8-1\upbow a4\downbow | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <d d a fis'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        s8 <a\2>8~ <a\2>8 <d'\2>8 <fis'\1>4 | <fis'\1>4 <cis'\2>8 <a\2>8 <dis\3>4 | s8 <e\3>8~ <e\3>8 <b\2>8 <g'\1>4 | <fis'\1>8( <e'\1>8) <cis'\2>2 | <b\2 g'\1>4 <cis'\2 a'\1>4 <b\2 g'\1>4 | <a\2 fis'\1>4 <d'\2>4 <a\2>4 | <a,\4>4 <cis'\2>8 <b\2>8 <a\2>4 | <d\3>4 <d\4 d\3 a\2 fis'\1>2 | \bar "|."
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
        <a d' fis' a'>4\downbow <a d' fis' a'>8\upbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow | <a b dis' fis'>4\downbow <a b dis' fis'>8\upbow <a b dis' fis'>8-.->^\markup { \tiny \bold "ch" } <a b dis' fis'>8\upbow <a b dis' fis'>8\downbow | <g b e' g'>4\downbow <g b e' g'>8\upbow <g b e' g'>8-.->^\markup { \tiny \bold "ch" } <g b e' g'>8\upbow <g b e' g'>8\downbow | <a cis' e' g'>4\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow | <b d' g' b'>8\downbow <b d' g' b'>8\upbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } | <a d' fis' a'>8\downbow <a d' fis' a'>8\upbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' g'>8\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | <a d' fis' a'>2.\downbow |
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
        r4 a,4 d,4-> | r4 fis,4 b,4-> | r4 b,4 e,4-> | r4 e,4 a,,4-> | r4 d,4 g,4-> | r4 a,4 d,4-> | r4 a,,4 cis,4-> | d,2.-> |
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
