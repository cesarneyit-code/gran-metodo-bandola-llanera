\version "2.24.4"
#(set-global-staff-size 15.0)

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
      instrumentName = \markup { \bold \normalsize "R.12" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 86
        \key g \major
        \time 3/4
        \mark \markup { \box \bold \small "I. Tema Inmortal" } b'8-3\downbow(^\markup { \tiny \bold "Mord." }^\markup { \sans \bold \small "G" } c''16-4 b'16)-3 a'8-1\upbow g'8^\markup { \tiny \bold "-1" }\downbow d'8-3\upbow b8-1\downbow | c'4-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D7" } fis'4-1_\markup { \italic \bold "a↑>" } a'4-4_\markup { \italic \bold "c↑>" } | a'8-2\downbow(^\markup { \tiny \bold "Mord." }^\markup { \sans \bold \small "D7" } b'16-4 a'16)-2 g'8-1\upbow fis'8^\markup { \tiny \bold "-1" }\downbow c'8-2\upbow a8\downbow | b8-1\downbow^\markup { \sans \bold \small "G" } g'8-2_\markup { \italic \bold "c↑>" } a8_\markup { \italic \bold "m↑" } b'4.-4_\markup { \italic \bold "c↑>" } | \break <b, f b f'>4_\markup { \tiny \italic \bold "P-m-a-c [T]" }^\markup { \sans \bold \small "G7 → C" } g'8-3_\markup { \italic \bold "c↑" } a'8-4_\markup { \italic \bold "c↑>" } <c e c' g'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | a'8-4\downbow^\markup { \sans \bold \small "Am7 → D7" } g'8-2\upbow e'8\downbow c'8-2\upbow fis'4-1\downbow-> | <b g'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "G → E7" } b'4-4_\markup { \italic \bold "c↑>" } <b gis'>4_\markup { \tiny \italic \bold "P+a↑" } | a'8-4\downbow^\markup { \sans \bold \small "Am7 → D7 → G" } fis'8-1\upbow g'4-2\downbow-> <b, d b g'>4_\markup { \tiny \italic \bold "P-m-a-c [T]" } | \break \mark \markup { \box \bold \small "II. Segunda Parte" } b,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em" } b'8-4_\markup { \italic \bold "a↑!" } b8-1_\markup { \italic \bold "m↑" } g'8-1_\markup { \italic \bold "a↑" } e'4_\markup { \italic \bold "a↑" } | <b, dis b fis'>4_\markup { \tiny \italic \bold "P-m-a-c [T]" }^\markup { \sans \bold \small "B7 → Em" } g'8-2\downbow fis'8-1\upbow e'4\downbow | d8\downbow^\markup { \sans \bold \small "D7 → G" } c'8-2_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "a↑" } <d' b'>4._\markup { \tiny \italic \bold "P+a↑" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7 → D7" } a'8-4_\markup { \italic \bold "a↑!" } cis'8-3_\markup { \italic \bold "m↑" } d8\downbow^\markup { \tiny \italic "ap." } fis'4-1_\markup { \italic \bold "a↑>" } | \break \mark \markup { \box \bold \small "III. Variación de Bravura" } d''8-4\downbow->^\markup { \sans \bold \small "G (Pos. X)" } b'8-1\upbow f'8-2\downbow b'8-1\upbow g'4^\markup { \tiny \bold "-1" }\downbow | <c e c' g'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "C → C#dim7" } <cis g cis' bes'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G/D → D7" } b'8-4_\markup { \italic \bold "c↑>" } \tuplet 3/2 { a'8-4\downbow g'8-2\upbow fis'8-1\downbow } c'4-2\downbow | b'4-4\downbow->^\markup { \sans \bold \small "G (Corte Triunfal)" } <b, d b g'>2_\markup { \tiny \italic \bold "P-m-a-c [T]" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <b'\1>8( <c''\1>16 <b'\1>16) <a'\1>8 <g'\1>8 <d'\2>8 <b\2>8 | <c'\2>4 <fis'\1>4 <a'\1>4 | <a'\1>8( <b'\1>16 <a'\1>16) <g'\1>8 <fis'\1>8 <c'\2>8 <a\2>8 | <b\2>8 <g'\1>8 <a\2>8 <b'\1>4. | <b,\4 f\3 b\2 f'\1>4 <g'\1>8 <a'\1>8 <c\4 e\3 c'\2 g'\1>4 | <a'\1>8 <g'\1>8 <e'\1>8 <c'\2>8 <fis'\1>4 | <b\2 g'\1>4 <b'\1>4 <b\2 gis'\1>4 | <a'\1>8 <fis'\1>8 <g'\1>4 <b,\4 d\3 b\2 g'\1>4 | <b,\4>8 <b'\1>8 <b\2>8 <g'\1>8 <e'\1>4 | <b,\4 dis\3 b\2 fis'\1>4 <g'\1>8 <fis'\1>8 <e'\1>4 | <d\3>8 <c'\2>8 <fis'\1>8 <d'\2 b'\1>4. | <a,\4>8 <a'\1>8 <cis'\2>8 <d\3>8 <fis'\1>4 | <d''\1>8 <b'\1>8 <f'\2>8 <b'\1>8 <g'\1>4 | <c\4 e\3 c'\2 g'\1>4. <cis\4 g\3 cis'\2 bes'\1>4. | <d\3>8 <b'\1>8 \tuplet 3/2 { <a'\1>8 <g'\1>8 <fis'\1>8 } <c'\2>4 | <b'\1>4 <b,\4 d\3 b\2 g'\1>2 | \bar "|."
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
        \time 3/4
        <b d' g' b'>8\downbow <b d' g' b'>8\upbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } | <a c' d' fis'>8\downbow <a c' d' fis'>8\upbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } <a c' d' fis'>8\upbow <a c' d' fis'>8\downbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } | <a c' d' fis'>8\downbow <a c' d' fis'>8\upbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } <a c' d' fis'>8\upbow <a c' d' fis'>8\downbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } | <b d' g' b'>8\downbow <b d' g' b'>8\upbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } | <b d' f' g'>8\downbow <b d' f' g'>8\upbow <b d' f' g'>8-.->^\markup { \tiny \bold "ch" } <c' e' g' c''>8\upbow <c' e' g' c''>8\downbow <c' e' g' c''>8-.->^\markup { \tiny \bold "ch" } | <a c' d' fis'>8\downbow <a c' d' fis'>8\upbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } <a c' d' fis'>8\upbow <a c' d' fis'>8\downbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } | <b d' g' b'>8\downbow <b d' g' b'>8\upbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' e' gis'>8\upbow <b d' e' gis'>8\downbow <b d' e' gis'>8-.->^\markup { \tiny \bold "ch" } | <a c' d' fis'>8\downbow <a c' d' fis'>8\upbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } | <b e' g' b'>8\downbow <b e' g' b'>8\upbow <b e' g' b'>8-.->^\markup { \tiny \bold "ch" } <b e' g' b'>8\upbow <b e' g' b'>8\downbow <b e' g' b'>8-.->^\markup { \tiny \bold "ch" } | <a b dis' fis'>8\downbow <a b dis' fis'>8\upbow <a b dis' fis'>8-.->^\markup { \tiny \bold "ch" } <b e' g' b'>8\upbow <b e' g' b'>8\downbow <b e' g' b'>8-.->^\markup { \tiny \bold "ch" } | <a c' d' fis'>8\downbow <a c' d' fis'>8\upbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' g'>8\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a c' d' fis'>8\upbow <a c' d' fis'>8\downbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } | <b d' g' b'>8\downbow <b d' g' b'>8\upbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } | <c' e' g' c''>8\downbow <c' e' g' c''>8\upbow <c' e' g' c''>8-.->^\markup { \tiny \bold "ch" } <bes cis' e' g'>8\upbow <bes cis' e' g'>8\downbow <bes cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | <a c' d' fis'>8\downbow <a c' d' fis'>8\upbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } <a c' d' fis'>8\upbow <a c' d' fis'>8\downbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } | <b d' g' b'>2.\downbow |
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
        \time 3/4
        r4 d,4 g,4-> | r4 a,4 d,4-> | r4 a,4 d,4-> | r4 d,4 g,4-> | r4 g,4 c,4-> | r4 a,,4 d,4-> | r4 g,4 e,4-> | r4 d,4 g,4-> | r4 b,4 e,4-> | r4 b,4 e,4-> | r4 d,4 g,4-> | r4 a,,4 d,4-> | r4 d,4 g,4-> | r4 c,4 cis,4-> | r4 d,4 fis,4-> | g,2.-> |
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
