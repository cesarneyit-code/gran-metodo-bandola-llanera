\version "2.24.4"
#(set-global-staff-size 14.8)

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
      instrumentName = \markup { \bold \normalsize "35" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 86
        \key d \minor
        \time 6/8
        \mark \markup { \box \bold \small "I. Pajarillo (Dm)" } d8\downbow^\markup { \sans \bold \small "Dm" } d''4-3\downbow^\markup { \box \tiny \bold "Z1" } d''8-4\downbow c''8-2\upbow bes'8^\markup { \tiny \bold "-1" }\downbow | a'8-1\downbow^\markup { \sans \bold \small "Gm" } bes'8-2\upbow d''8-4\downbow-> bes'8-2\upbow g'8^\markup { \tiny \bold "-1" }\downbow d'8-3\downbow | a,8\downbow^\markup { \sans \bold \small "A7" } cis8-3\upbow e8-1\downbow cis'8-3\upbow a'8-4_\markup { \italic \bold "a↑!" } e'8_\markup { \italic \bold "c↑" } | d'4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm → D7" } f'8-1_\markup { \italic \bold "a↑" } <fis c' a'>4._\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \break \mark \markup { \box \bold \small "II. Zumba y Baixaria" } <d' bes'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "Gm → C" } g'8-1_\markup { \italic \bold "a↑" } <c' g'>4._\markup { \tiny \italic \bold "P+a↑" } | <c' a'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "F → Bb" } f'8-1_\markup { \italic \bold "a↑" } <d' bes'>4._\markup { \tiny \italic \bold "P+a↑" } | a'16-4\downbow(^\markup { \tiny \bold "P.O." }^\markup { \sans \bold \small "A7" } g'16)-2 f'16-1\upbow(^\markup { \tiny \bold "P.O." } e'16) cis'8-3\downbow a,4.\downbow^\markup { \tiny \italic "ap." } | d8\downbow^\markup { \sans \bold \small "Dm → D7" } <d''\harmonic>8-4^\markup { \tiny \italic \bold "Arm.8va(m+a↑)" } f'8-1_\markup { \italic \bold "c↑" } <fis c' fis'>4._\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \break \time 3/4 \key g \major \mark \markup { \box \bold \small "III. El Diablo Suelto (G)" } b'8-4\downbow->^\markup { \sans \bold \small "G" } a'8-2\upbow g'8-1\downbow d'8-3\upbow b8-1\downbow a8\upbow | c'4-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D7" } fis'4-1_\markup { \italic \bold "a↑>" } a'4-4_\markup { \italic \bold "c↑>" } | a'8-4\downbow->^\markup { \sans \bold \small "D7" } g'8-2\upbow fis'8-1\downbow c'8-2\upbow a8\downbow fis8-3\downbow^\markup { \tiny \italic "ap." } | g8-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G → E7" } g'8-2_\markup { \italic \bold "a↑!" } b'4-4_\markup { \italic \bold "c↑>" } <b, e b gis'>4_\markup { \tiny \italic \bold "P-m-a-c [T]" } | \break \time 6/8 \key d \major \mark \markup { \box \bold \small "IV. Seis por Derecho Final (D)" } a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7 → D" } cis'8-3_\markup { \italic \bold "m↑" } a'8-4_\markup { \italic \bold "a↑!" } <d' b'>4._\markup { \tiny \italic \bold "P+a↑" } | <g' d''>8\downbow^\markup { \sans \bold \small "G (Escobillao)" } <g' d''>8\upbow <g' d''>8\downbow-> e''8-4\downbow-> d''8-2\upbow b'8^\markup { \tiny \bold "-1" }\downbow | cis''8-4\downbow^\markup { \sans \bold \small "A7" } b'8-2\upbow a'8-1\downbow g'8^\markup { \tiny \bold "-1" }\upbow fis'8-1\downbow e'8\upbow | d''8-4\downbow->^\markup { \sans \bold \small "D (Gran Corte Final!)" } fis'8-3\upbow a8-1\downbow <a fis' d''>4._\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\3>8 <d''\1>4 <d''\1>8 <c''\1>8 <bes'\1>8 | <a'\1>8 <bes'\1>8 <d''\1>8 <bes'\1>8 <g'\1>8 <d'\2>8 | <a,\4>8 <cis\4>8 <e\3>8 <cis'\2>8 <a'\1>8 <e'\1>8 | <d'\2>4 <f'\1>8 <fis\3 c'\2 a'\1>4. | <d'\2 bes'\1>4 <g'\1>8 <c'\2 g'\1>4. | <c'\2 a'\1>4 <f'\1>8 <d'\2 bes'\1>4. | <a'\1>16( <g'\1>16) <f'\1>16( <e'\1>16) <cis'\2>8 <a,\4>4. | <d\3>8 <d'\harmonic\2>8^\markup { \tiny "[17]" } <f'\1>8 <fis\3 c'\2 fis'\1>4. | \time 3/4 <b'\1>8 <a'\1>8 <g'\1>8 <d'\2>8 <b\2>8 <a\2>8 | <c'\2>4 <fis'\1>4 <a'\1>4 | <a'\1>8 <g'\1>8 <fis'\1>8 <c'\2>8 <a\2>8 <fis\3>8 | <g\3>8 <g'\1>8 <b'\1>4 <b,\4 e\3 b\2 gis'\1>4 | \time 6/8 <a,\4>8 <cis'\2>8 <a'\1>8 <d'\2 b'\1>4. | <g'\2 d''\1>8 <g'\2 d''\1>8 <g'\2 d''\1>8 <e''\1>8 <d''\1>8 <b'\1>8 | <cis''\1>8 <b'\1>8 <a'\1>8 <g'\1>8 <fis'\1>8 <e'\1>8 | <d''\1>8 <fis'\2>8 <a\3>8 <a\3 fis'\2 d''\1>4. | \bar "|."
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
        \time 6/8
        <a d' f' a'>8-.->^\markup { \tiny \bold "ch" } <a d' f' a'>8\upbow <a d' f' a'>8\downbow <a d' f' a'>8-.->^\markup { \tiny \bold "ch" } <a d' f' a'>8\upbow <a d' f' a'>8\downbow | <bes d' g'>8-.->^\markup { \tiny \bold "ch" } <bes d' g'>8\upbow <bes d' g'>8\downbow <bes d' g'>8-.->^\markup { \tiny \bold "ch" } <bes d' g'>8\upbow <bes d' g'>8\downbow | <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow | <a d' f' a'>8-.->^\markup { \tiny \bold "ch" } <a d' f' a'>8\upbow <a d' f' a'>8\downbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } <a c' d' fis'>8\upbow <a c' d' fis'>8\downbow | <bes d' g'>8-.->^\markup { \tiny \bold "ch" } <bes d' g'>8\upbow <bes d' g'>8\downbow <c' e' g' c''>8-.->^\markup { \tiny \bold "ch" } <c' e' g' c''>8\upbow <c' e' g' c''>8\downbow | <a c' f' a'>8-.->^\markup { \tiny \bold "ch" } <a c' f' a'>8\upbow <a c' f' a'>8\downbow <bes d' f' bes'>8-.->^\markup { \tiny \bold "ch" } <bes d' f' bes'>8\upbow <bes d' f' bes'>8\downbow | <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow | <a d' f' a'>8-.->^\markup { \tiny \bold "ch" } <a d' f' a'>8\upbow <a d' f' a'>8\downbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } <a c' d' fis'>8\upbow <a c' d' fis'>8\downbow | \time 3/4 \key g \major  <b d' g' b'>8\downbow <b d' g' b'>8\upbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } | <a c' d' fis'>8\downbow <a c' d' fis'>8\upbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } <a c' d' fis'>8\upbow <a c' d' fis'>8\downbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } | <a c' d' fis'>8\downbow <a c' d' fis'>8\upbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } <a c' d' fis'>8\upbow <a c' d' fis'>8\downbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } | <b d' g' b'>8\downbow <b d' g' b'>8\upbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' e' gis'>8\upbow <b d' e' gis'>8\downbow <b d' e' gis'>8-.->^\markup { \tiny \bold "ch" } | \time 6/8 \key d \major  <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow | <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow | <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow | <a d' fis' a'>2.\downbow |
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
        \time 6/8
        d,2-> a,4-> | g,2-> d,4-> | a,,2-> e,4-> | d,2-> fis,4-> | g,2-> c,4-> | f,2-> bes,,4-> | a,,2-> cis,4-> | d,2-> fis,4-> | \time 3/4 \key g \major  r4 d,4 g,4-> | r4 a,4 d,4-> | r4 a,4 d,4-> | r4 g,4 e,4-> | \time 6/8 \key d \major  a,,2-> d,4-> | g,2-> b,4-> | a,,2-> e,4-> | d,2.-> |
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
