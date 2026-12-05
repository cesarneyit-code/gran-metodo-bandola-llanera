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
      instrumentName = \markup { \bold \normalsize "Est. IV" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 92
        \key d \minor
        \time 3/4
        \mark \markup { \box \bold \small "A" } d'4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } f'8-1\downbow e'8\upbow d'4-4\downbow | c'4-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "C" } e'8\downbow d'8-4\upbow c'4-3\downbow | bes4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bb" } d'8-4\downbow c'8-3\upbow bes4-1\downbow | a4\downbow^\markup { \sans \bold \small "A7" } cis'4-4\downbow a,4\downbow^\markup { \tiny \italic "ap." } | \break \mark \markup { \box \bold \small "B" } d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } f8-3\downbow a8\upbow d'4-4\downbow^\markup { \tiny \italic "ap." } | d'8-4\downbow^\markup { \sans \bold \small "Dm" } c'8-3\upbow bes8-1\downbow a8\upbow f4-3\downbow | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D7 (I7 → IVm)" } c4-3\downbow fis4-4\downbow | g4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Gm" } bes8-1\downbow e'8\upbow g'4-3\downbow-> | \break \mark \markup { \box \bold \small "C" } c4-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "C7 (→ F)" } c'8-3\downbow e'8\upbow g'4-4\downbow | f4-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "F (Relativo)" } a8\downbow f'8-1\upbow a'4-4\downbow-> | bes,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bb" } g'8-3\downbow f'8-1\upbow e'4\downbow | cis'2-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } a,4\downbow^\markup { \tiny \italic "ap." } | \break \mark \markup { \box \bold \small "D" } d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm (Jalao)" } f'8-1_\markup { \italic \bold "a↑" } f8-3\downbow^\markup { \tiny \italic "ap." } f'8-1_\markup { \italic \bold "a↑" } a8\downbow a'8-4_\markup { \italic \bold "c↑" } | g8-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Gm" } g'8-3_\markup { \italic \bold "a↑" } g8-4\downbow^\markup { \tiny \italic "ap." } g'8-3_\markup { \italic \bold "a↑" } f8-3\downbow^\markup { \tiny \italic "ap." } f'8-1_\markup { \italic \bold "a↑" } | a,8\downbow^\markup { \sans \bold \small "A7 (Baixaria)" } bes,8-1\upbow cis8-4\downbow d8\upbow e8-2\downbow cis8-4\upbow | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } <a, d a f'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d'\2>4 <f'\1>8 <e'\1>8 <d'\2>4 | <c'\2>4 <e'\1>8 <d'\2>8 <c'\2>4 | <bes\2>4 <d'\2>8 <c'\2>8 <bes\2>4 | <a\2>4 <cis'\2>4 <a,\4>4 | <d\3>4 <f\3>8 <a\2>8 <d'\2>4 | <d'\2>8 <c'\2>8 <bes\2>8 <a\2>8 <f\3>4 | <d\3>4 <c\4>4 <fis\3>4 | <g\3>4 <bes\2>8 <e'\1>8 <g'\1>4 | <c\4>4 <c'\2>8 <e'\1>8 <g'\1>4 | <f\3>4 <a\2>8 <f'\1>8 <a'\1>4 | <bes,\4>4 <g'\1>8 <f'\1>8 <e'\1>4 | <cis'\2>2 <a,\4>4 | <d\3>8 <f'\1>8 <f\3>8 <f'\1>8 <a\2>8 <a'\1>8 | <g\3>8 <g'\1>8 <g\3>8 <g'\1>8 <f\3>8 <f'\1>8 | <a,\4>8 <bes,\4>8 <cis\4>8 <d\3>8 <e\3>8 <cis\4>8 | <d\3>4 <a,\4 d\3 a\2 f'\1>2 | \bar "|."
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
        \key d \minor
        \time 3/4
        <a d' f' a'>8\downbow <a d' f' a'>8\upbow <a d' f' a'>8-.->^\markup { \tiny \bold "ch" } <a d' f' a'>8\upbow <a d' f' a'>8\downbow <a d' f' a'>8-.->^\markup { \tiny \bold "ch" } | <g c' e' g'>8\downbow <g c' e' g'>8\upbow <g c' e' g'>8-.->^\markup { \tiny \bold "ch" } <g c' e' g'>8\upbow <g c' e' g'>8\downbow <g c' e' g'>8-.->^\markup { \tiny \bold "ch" } | <bes d' f' bes'>8\downbow <bes d' f' bes'>8\upbow <bes d' f' bes'>8-.->^\markup { \tiny \bold "ch" } <bes d' f' bes'>8\upbow <bes d' f' bes'>8\downbow <bes d' f' bes'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' g'>8\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | <a d' f' a'>8\downbow <a d' f' a'>8\upbow <a d' f' a'>8-.->^\markup { \tiny \bold "ch" } <a d' f' a'>8\upbow <a d' f' a'>8\downbow <a d' f' a'>8-.->^\markup { \tiny \bold "ch" } | <a d' f' a'>8\downbow <a d' f' a'>8\upbow <a d' f' a'>8-.->^\markup { \tiny \bold "ch" } <a d' f' a'>8\upbow <a d' f' a'>8\downbow <a d' f' a'>8-.->^\markup { \tiny \bold "ch" } | <a c' d' fis'>8\downbow <a c' d' fis'>8\upbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } <a c' d' fis'>8\upbow <a c' d' fis'>8\downbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } | <bes d' g'>8\downbow <bes d' g'>8\upbow <bes d' g'>8-.->^\markup { \tiny \bold "ch" } <bes d' g'>8\upbow <bes d' g'>8\downbow <bes d' g'>8-.->^\markup { \tiny \bold "ch" } | <g bes e' g'>8\downbow <g bes e' g'>8\upbow <g bes e' g'>8-.->^\markup { \tiny \bold "ch" } <g bes e' g'>8\upbow <g bes e' g'>8\downbow <g bes e' g'>8-.->^\markup { \tiny \bold "ch" } | <a c' f' a'>8\downbow <a c' f' a'>8\upbow <a c' f' a'>8-.->^\markup { \tiny \bold "ch" } <a c' f' a'>8\upbow <a c' f' a'>8\downbow <a c' f' a'>8-.->^\markup { \tiny \bold "ch" } | <bes d' f' bes'>8\downbow <bes d' f' bes'>8\upbow <bes d' f' bes'>8-.->^\markup { \tiny \bold "ch" } <bes d' f' bes'>8\upbow <bes d' f' bes'>8\downbow <bes d' f' bes'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' g'>8\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | <a d' f' a'>8\downbow <a d' f' a'>8\upbow <a d' f' a'>8-.->^\markup { \tiny \bold "ch" } <a d' f' a'>8\upbow <a d' f' a'>8\downbow <a d' f' a'>8-.->^\markup { \tiny \bold "ch" } | <bes d' g'>8\downbow <bes d' g'>8\upbow <bes d' g'>8-.->^\markup { \tiny \bold "ch" } <bes d' g'>8\upbow <bes d' g'>8\downbow <bes d' g'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' g'>8\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | <a d' f' a'>2.\downbow |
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
        \key d \minor
        \time 3/4
        r4 a,4 d,4-> | r4 g,4 c,4-> | r4 f,4 bes,,4-> | r4 e,4 a,,4-> | r4 a,4 d,4-> | r4 a,4 d,4-> | r4 d,4 fis,4-> | r4 d,4 g,4-> | r4 g,4 c,4-> | r4 c,4 f,4-> | r4 f,4 bes,,4-> | r4 e,4 a,,4-> | r4 a,4 d,4-> | r4 d,4 g,4-> | r4 a,,4 cis,4-> | d,2.-> |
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
