\version "2.24.4"
#(set-global-staff-size 15.5)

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
      instrumentName = \markup { \bold \normalsize "24" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 94
        \key d \minor
        \time 3/4
        \mark \markup { \box \bold \small "Entrada" } <a, d a f'>4\downbow^\markup { \box \tiny \bold "Z1" }^\markup { \sans \bold \small "Dm (Chord-Melody)" } <d a f' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } a'4-1\downbow | <d g d' bes'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Gm (CV)" } a'8-3\downbow(^\markup { \tiny \bold "P.O." } g'8)-1 f'4^\markup { \tiny \bold "-1" }\downbow | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } \tuplet 3/2 { cis'8-4\downbow bes8-1\upbow a8\downbow } e4-2\downbow^\markup { \tiny \italic "ap." } | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } <a, d a f'>4\downbow^\markup { \tiny \bold "0°/90°" } <a, d a f'>4\downbow-.->^\markup { \tiny \bold "ch" } | \break \mark \markup { \box \bold \small "P.M.+Pedal" } d8\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "Dm" } f'8-1_\markup { \italic \bold "a↑" } f8-3\downbow_\markup { \tiny \italic "P.M." } f'8-1_\markup { \italic \bold "a↑" } e8-2\downbow_\markup { \tiny \italic "P.M." } f'8-1_\markup { \italic \bold "a↑" } | bes,8-1\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "Gm" } g'8-3_\markup { \italic \bold "c↑" } d8\downbow_\markup { \tiny \italic "P.M." } g'8-3_\markup { \italic \bold "c↑" } g8-4\downbow_\markup { \tiny \italic "P.M." } g'8-3_\markup { \italic \bold "c↑" } | a,8\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "A7" } e'8_\markup { \italic \bold "a↑" } cis8-4\downbow_\markup { \tiny \italic "P.M." } e'8_\markup { \italic \bold "a↑" } e8-2\downbow_\markup { \tiny \italic "P.M." } cis'8-4_\markup { \italic \bold "m↑" } | d'4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } a4\downbow d4\downbow^\markup { \tiny \italic "ap." } | \break \mark \markup { \box \bold \small "Jalao V" } d8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Gm (CV)" } bes'8-2_\markup { \italic \bold "c↑" } g8-1\downbow^\markup { \tiny \italic "ap." } bes'8-2_\markup { \italic \bold "c↑" } bes8-4\downbow^\markup { \tiny \italic "ap." } bes'8-2_\markup { \italic \bold "c↑" } | d8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm (CV→VII)" } a'8-1_\markup { \italic \bold "c↑" } a8-3\downbow^\markup { \tiny \italic "ap." } c''8-4_\markup { \italic \bold "c↑" } d''4-4\downbow-> | cis''8-4\downbow^\markup { \sans \bold \small "A7" } bes'8-1\upbow a'8^\markup { \tiny \bold "-3" }\downbow g'8-1\upbow e'4\downbow | d'4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } f4-3\downbow d4\downbow^\markup { \tiny \italic "ap." } | \break \mark \markup { \box \bold \small "Coda" } <c e c' e'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "C → Bb" } d'8-4\downbow <bes, d bes f'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7 (Repique)" } cis'16-4\downbow cis'16-4\upbow cis'8-4\downbow e'4_\markup { \italic \bold "c↑" } | bes,8-1\downbow^\markup { \sans \bold \small "Gm → A7" } d8_\markup { \italic \bold "m↑" } bes8-2_\markup { \italic \bold "a↑" } g'8-4_\markup { \italic \bold "c↑" } a,4\downbow^\markup { \tiny \italic "ap." } | <d a f' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Dm" } <d'\harmonic>4-4 | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <a,\4 d\3 a\2 f'\1>4 <d\4 a\3 f'\2 a'\1>4 <a'\1>4 | <d\4 g\3 d'\2 bes'\1>4 <a'\1>8( <g'\1>8) <f'\1>4 | <a,\4>4 \tuplet 3/2 { <cis'\2>8 <bes\2>8 <a\2>8 } <e\3>4 | <d\3>4 <a,\4 d\3 a\2 f'\1>4 <a,\4 d\3 a\2 f'\1>4 | <d\3>8 <f'\1>8 <f\3>8 <f'\1>8 <e\3>8 <f'\1>8 | <bes,\4>8 <g'\1>8 <d\3>8 <g'\1>8 <g\3>8 <g'\1>8 | <a,\4>8 <e'\1>8 <cis\4>8 <e'\1>8 <e\3>8 <cis'\2>8 | <d'\2>4 <a\2>4 <d\3>4 | <d\4>8 <bes'\1>8 <g\3>8 <bes'\1>8 <bes\3>8 <bes'\1>8 | <d\4>8 <a'\1>8 <a\3>8 <c''\1>8 <d''\1>4 | <cis''\1>8 <bes'\1>8 <a'\1>8 <g'\1>8 <e'\1>4 | <d'\2>4 <f\3>4 <d\3>4 | <c\4 e\3 c'\2 e'\1>4 <d'\2>8 <bes,\4 d\3 bes\2 f'\1>4. | <a,\4>4 <cis'\2>16 <cis'\2>16 <cis'\2>8 <e'\1>4 | <bes,\4>8 <d\3>8 <bes\2>8 <g'\1>8 <a,\4>4 | <d\4 a\3 f'\2 a'\1>2 <d'\harmonic\3>4 | \bar "|."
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
        <a d' f' a'>8\downbow <a d' f' a'>8\upbow <a d' f' a'>8-.->^\markup { \tiny \bold "ch" } <a d' f' a'>8\upbow <a d' f' a'>8\downbow <a d' f' a'>8-.->^\markup { \tiny \bold "ch" } | <bes d' g'>8\downbow <bes d' g'>8\upbow <bes d' g'>8-.->^\markup { \tiny \bold "ch" } <bes d' g'>8\upbow <bes d' g'>8\downbow <bes d' g'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' g'>8\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | <a d' f' a'>8\downbow <a d' f' a'>8\upbow <a d' f' a'>8-.->^\markup { \tiny \bold "ch" } <a d' f' a'>8\upbow <a d' f' a'>8\downbow <a d' f' a'>8-.->^\markup { \tiny \bold "ch" } | <a d' f' a'>8\downbow <a d' f' a'>8\upbow <a d' f' a'>8-.->^\markup { \tiny \bold "ch" } <a d' f' a'>8\upbow <a d' f' a'>8\downbow <a d' f' a'>8-.->^\markup { \tiny \bold "ch" } | <bes d' g'>8\downbow <bes d' g'>8\upbow <bes d' g'>8-.->^\markup { \tiny \bold "ch" } <bes d' g'>8\upbow <bes d' g'>8\downbow <bes d' g'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' g'>8\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | <a d' f' a'>8\downbow <a d' f' a'>8\upbow <a d' f' a'>8-.->^\markup { \tiny \bold "ch" } <a d' f' a'>8\upbow <a d' f' a'>8\downbow <a d' f' a'>8-.->^\markup { \tiny \bold "ch" } | <bes d' g'>8\downbow <bes d' g'>8\upbow <bes d' g'>8-.->^\markup { \tiny \bold "ch" } <bes d' g'>8\upbow <bes d' g'>8\downbow <bes d' g'>8-.->^\markup { \tiny \bold "ch" } | <a d' f' a'>8\downbow <a d' f' a'>8\upbow <a d' f' a'>8-.->^\markup { \tiny \bold "ch" } <a d' f' a'>8\upbow <a d' f' a'>8\downbow <a d' f' a'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' g'>8\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | <a d' f' a'>8\downbow <a d' f' a'>8\upbow <a d' f' a'>8-.->^\markup { \tiny \bold "ch" } <a d' f' a'>8\upbow <a d' f' a'>8\downbow <a d' f' a'>8-.->^\markup { \tiny \bold "ch" } | <bes d' f' bes'>8\downbow <bes d' f' bes'>8\upbow <bes d' f' bes'>8-.->^\markup { \tiny \bold "ch" } <bes d' f' bes'>8\upbow <bes d' f' bes'>8\downbow <bes d' f' bes'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' g'>8\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' g'>8\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | <a d' f' a'>2.\downbow |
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
        r4 a,4 d,4-> | r4 d,4 g,4-> | r4 e,4 a,,4-> | r4 a,4 d,4-> | r4 a,4 d,4-> | r4 d,4 g,4-> | r4 e,4 a,,4-> | r4 a,4 d,4-> | r4 d,4 g,4-> | r4 a,4 d,4-> | r4 e,4 a,,4-> | r4 a,4 d,4-> | r4 c,4 bes,,4-> | r4 a,,4 cis,4-> | r4 g,4 a,,4-> | d,2.-> |
        \bar "|."
      } >>
  >>
  \layout {
    \context {
      \Voice
      \override TupletBracket.direction = #DOWN
    }
    \context {
      \TabStaff
      \revert TimeSignature.stencil
    }
    \context {
      \TabVoice
      \override TextScript.stencil = #ly:text-interface::print
      \override TextScript.direction = #UP
      \override TextScript.staff-padding = #0.9
    }
  }
}
