\version "2.24.4"
#(set-global-staff-size 15.4)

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
      instrumentName = \markup { \bold \normalsize "R.7" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 92
        \key d \major
        \time 3/4
        \mark \markup { \box \bold \small "Mayor" } <d fis d' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "D (Chord-Melody)" } <d' b'>4_\markup { \tiny \italic \bold "P+a↑" } <e' cis''>4_\markup { \tiny \italic \bold "P+a↑" } | fis4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D7 (I7 → IV)" } <c' a'>4_\markup { \tiny \italic \bold "P+a↑" } <d' c''>4_\markup { \tiny \italic \bold "P+a↑" } | <d g d' b'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "G/D (CV)" } a'4-1\downbow d'4-1\downbow | b,4-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "E7 (II7 de Quirpa)" } d8\downbow b8-2\upbow gis'4-4\downbow-> | \break <cis g cis' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "A7 (IV)" } g'8^\markup { \tiny \bold "-1" }\downbow fis'8^\markup { \tiny \bold "-1" }\upbow e'4\downbow | d'4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D → B7" } b,4-2\downbow^\markup { \tiny \italic "ap." } <dis a fis'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | e4-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "E7 → A7" } \tuplet 3/2 { cis'8-3\downbow b8-1\upbow a8\downbow } a,4\downbow^\markup { \tiny \italic "ap." } | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <d fis d' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \break \key d \minor \mark \markup { \box \bold \small "Menor" } d8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm (CV Jalao)" } a'8-1_\markup { \italic \bold "c↑" } a8-3\downbow^\markup { \tiny \italic "ap." } a'8-1_\markup { \italic \bold "c↑" } f'8-4\downbow a'8-1_\markup { \italic \bold "c↑" } | fis8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D7/F# → Gm" } a'8-2_\markup { \italic \bold "c↑" } e'8-4\downbow c''8-4_\markup { \italic \bold "c↑" } d4-1\downbow^\markup { \tiny \italic "ap." } | d8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Gm (CV)" } bes'8-2_\markup { \italic \bold "c↑" } g8-1\downbow^\markup { \tiny \italic "ap." } bes'8-2_\markup { \italic \bold "c↑" } bes8-4\downbow^\markup { \tiny \italic "ap." } bes'8-2_\markup { \italic \bold "c↑" } | <c e c' e'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "C → F" } f'4-1_\markup { \italic \bold "a↑" } <c f d' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \break bes,8-1\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "Bb" } f'8-1_\markup { \italic \bold "a↑" } d8\downbow_\markup { \tiny \italic "P.M." } g'8-3_\markup { \italic \bold "c↑" } c'4-2\downbow^\markup { \tiny \italic "ap." } | a,8\downbow^\markup { \sans \bold \small "A7 (Baixaria)" } bes,8-1\upbow cis8-4\downbow e8-2\upbow cis'4-4\downbow^\markup { \tiny \italic "ap." } | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm → A7" } d'8-4\downbow cis'8-3\upbow a,4\downbow^\markup { \tiny \italic "ap." } | <d a f' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Dm" } <d''\harmonic>4-4^\markup { \tiny \italic \bold "Arm.8va(m+a↑)" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\4 fis\3 d'\2 a'\1>4 <d'\2 b'\1>4 <e'\2 cis''\1>4 | <fis\3>4 <c'\2 a'\1>4 <d'\2 c''\1>4 | <d\4 g\3 d'\2 b'\1>4 <a'\1>4 <d'\2>4 | <b,\4>4 <d\3>8 <b\2>8 <gis'\1>4 | <cis\4 g\3 cis'\2 a'\1>4 <g'\1>8 <fis'\1>8 <e'\1>4 | <d'\2>4 <b,\4>4 <dis\3 a\2 fis'\1>4 | <e\3>4 \tuplet 3/2 { <cis'\2>8 <b\2>8 <a\2>8 } <a,\4>4 | <d\3>4 <d\4 fis\3 d'\2 a'\1>2 | <d\4>8 <a'\1>8 <a\3>8 <a'\1>8 <f'\2>8 <a'\1>8 | <fis\3>8 <a'\1>8 <e'\2>8 <c''\1>8 <d\4>4 | <d\4>8 <bes'\1>8 <g\3>8 <bes'\1>8 <bes\3>8 <bes'\1>8 | <c\4 e\3 c'\2 e'\1>4 <f'\1>4 <c\4 f\3 d'\2 a'\1>4 | <bes,\4>8 <f'\1>8 <d\3>8 <g'\1>8 <c'\2>4 | <a,\4>8 <bes,\4>8 <cis\4>8 <e\3>8 <cis'\2>4 | <d\3>4 <d'\2>8 <cis'\2>8 <a,\4>4 | <d\4 a\3 f'\2 a'\1>2 <d'\harmonic\2>4^\markup { \tiny "[17]" } | \bar "|."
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
        <a d' fis' a'>8\downbow <a d' fis' a'>8\upbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } | <a c' d' fis'>8\downbow <a c' d' fis'>8\upbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } <a c' d' fis'>8\upbow <a c' d' fis'>8\downbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } | <b d' g' b'>8\downbow <b d' g' b'>8\upbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } | <b d' e' gis'>8\downbow <b d' e' gis'>8\upbow <b d' e' gis'>8-.->^\markup { \tiny \bold "ch" } <b d' e' gis'>8\upbow <b d' e' gis'>8\downbow <b d' e' gis'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' g'>8\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | <a b dis' fis'>8\downbow <a b dis' fis'>8\upbow <a b dis' fis'>8-.->^\markup { \tiny \bold "ch" } <a b dis' fis'>8\upbow <a b dis' fis'>8\downbow <a b dis' fis'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' g'>8\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | <a d' fis' a'>8\downbow <a d' fis' a'>8\upbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } | \key d \minor  <a d' f' a'>8\downbow <a d' f' a'>8\upbow <a d' f' a'>8-.->^\markup { \tiny \bold "ch" } <a d' f' a'>8\upbow <a d' f' a'>8\downbow <a d' f' a'>8-.->^\markup { \tiny \bold "ch" } | <bes d' g'>8\downbow <bes d' g'>8\upbow <bes d' g'>8-.->^\markup { \tiny \bold "ch" } <bes d' g'>8\upbow <bes d' g'>8\downbow <bes d' g'>8-.->^\markup { \tiny \bold "ch" } | <bes d' g'>8\downbow <bes d' g'>8\upbow <bes d' g'>8-.->^\markup { \tiny \bold "ch" } <bes d' g'>8\upbow <bes d' g'>8\downbow <bes d' g'>8-.->^\markup { \tiny \bold "ch" } | <a c' f' a'>8\downbow <a c' f' a'>8\upbow <a c' f' a'>8-.->^\markup { \tiny \bold "ch" } <a c' f' a'>8\upbow <a c' f' a'>8\downbow <a c' f' a'>8-.->^\markup { \tiny \bold "ch" } | <bes d' f' bes'>8\downbow <bes d' f' bes'>8\upbow <bes d' f' bes'>8-.->^\markup { \tiny \bold "ch" } <bes d' f' bes'>8\upbow <bes d' f' bes'>8\downbow <bes d' f' bes'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' g'>8\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' g'>8\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | <a d' f' a'>2.\downbow |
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
        r4 a,4 d,4-> | r4 d,4 fis,4-> | r4 d,4 g,4-> | r4 b,4 e,4-> | r4 e,4 a,,4-> | r4 d,4 b,4-> | r4 e,4 a,,4-> | r4 a,4 d,4-> | \key d \minor  r4 a,4 d,4-> | r4 fis,4 g,4-> | r4 d,4 g,4-> | r4 c,4 f,4-> | r4 bes,4 bes,,4-> | r4 a,,4 cis,4-> | r4 d,4 a,,4-> | d,2.-> |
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
