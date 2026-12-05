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
      instrumentName = \markup { \bold \normalsize "Nº 12" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 74
        \key d \major
        \time 6/8
        \mark \markup { \box \bold \small "A (Riel I→XII + Escobillao)" } d8\downbow^\markup { \sans \bold \small "D (Pos. II → V → IX con dedo guía)" } a8_\markup { \italic \bold "m↑" } fis'8-1\downbow a'8^\markup { \tiny \bold "-1" }\upbow cis''8^\markup { \tiny \bold "-1" }\downbow d''8-2\upbow | g8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G (Cumbre en Mi5 Traste XII!)" } d''8-2_\markup { \italic \bold "a↑" } e''8-4_\markup { \italic \bold "c↑>" } d''8-2\downbow b'8^\markup { \tiny \bold "-1" }\upbow e'8-1\downbow | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7 (Escobillao acórdico ∏∨∏)" } <a g' cis''>16\downbow^\markup { \tiny \bold "0°/90°" } <a g' cis''>16\upbow <a g' cis''>8\downbow^\markup { \tiny \bold "0°/90°" } <e cis' a'>8\downbow^\markup { \tiny \bold "0°/90°" } g'8-2\upbow e'8\downbow | d8-2\downbow^\markup { \sans \bold \small "D (Roll 4=4)" } fis8-1_\markup { \italic \bold "m↑" } d'8-3_\markup { \italic \bold "a↑" } a'8-4_\markup { \italic \bold "c↑>" } d'8-3_\markup { \italic \bold "a↑" } fis8-1_\markup { \italic \bold "m↑" } | \break b,8-1\downbow^\markup { \sans \bold \small "Bm → E7" } fis8-3_\markup { \italic \bold "m↑" } a'8-4_\markup { \italic \bold "c↑>" } gis8-3\downbow d'8-2_\markup { \italic \bold "m↑" } gis'8-1_\markup { \italic \bold "c↑>" } | d8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G (Escobillao en CV)" } <g d' b'>16\downbow^\markup { \tiny \bold "0°/90°" } <g d' b'>16\upbow <g d' b'>8\downbow-.->^\markup { \tiny \bold "ch" } d''8-4_\markup { \italic \bold "c↑>" } b'8^\markup { \tiny \bold "-1" }_\markup { \italic \bold "a↑" } g'8-4_\markup { \italic \bold "m↑" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7 (Campanella cruzada)" } a8-3\downbow^\markup { \circle \tiny \bold "3" } a8_\markup { \italic \bold "m↑" } e'8-3\downbow^\markup { \circle \tiny \bold "2" } e'8_\markup { \italic \bold "c↑" } a'8-1_\markup { \italic \bold "a↑" } | d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <fis fis'>4_\markup { \tiny \italic \bold "P+c↑" }\glissando <b b'>4._\markup { \tiny \italic \bold "P+c↑" } | \break \key d \minor \mark \markup { \box \bold \small "B (Síntesis en Pajarillo Menor)" } d8\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "Dm (Bajo P.M. + Cristal)" } a'8-4_\markup { \italic \bold "c↑>" } f8-1\downbow_\markup { \tiny \italic "P.M." } bes'8-4_\markup { \italic \bold "c↑>" } e8-1\downbow_\markup { \tiny \italic "P.M." } a'8-4_\markup { \italic \bold "a↑" } | d8-1\downbow^\markup { \sans \bold \small "Gm (Sweep-Hybrid ∏∏∏+c↑P.O.)" } g8-1\downbow d'8-1\downbow c''8-4_\markup { \italic \bold "c↑>" }(^\markup { \tiny \bold "P.O." } bes'8)-2 d'8-1_\markup { \italic \bold "a↑" } | c8-3\downbow^\markup { \sans \bold \small "C (Baixaria 7 Cordas)" } e8-2\upbow d8\downbow c8-3\upbow b,8-2\downbow bes,8-1\upbow | <c f a f'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "F → A7" } a'8-4_\markup { \italic \bold "c↑>" } <a, e cis' g'>4.\downbow-.->^\markup { \tiny \bold "ch" } | \break d8-3\downbow^\markup { \tiny \bold "40°" }^\markup { \sans \bold \small "Bb (Chicken-Jalao)" } f8-1_\markup { \italic \bold "m↑!" } bes'8-4_\markup { \italic \bold "a↑!" } bes,8-1\downbow^\markup { \tiny \italic "ap." } c'8-3_\markup { \italic \bold "m↑!" } f'8-1_\markup { \italic \bold "a↑!" } | e8-1\downbow^\markup { \sans \bold \small "Gm6/E" } bes'16-4\downbow(^\markup { \tiny \bold "P.O." } g'16)-2 e'8\upbow d'8-4\downbow(^\markup { \tiny \bold "P.O." } bes8)-1 d8\upbow | a,8\downbow^\markup { \sans \bold \small "A7 (Zaghrouda)" } \tuplet 3/2 { a'16-3\downbow(^\markup { \tiny \bold "Mord." } bes'16-4 a'16) } g'8-1\upbow cis'8-3\downbow e'8_\markup { \italic \bold "c↑" } cis''8-4_\markup { \italic \bold "c↑>" } | d''4-4\downbow->^\markup { \sans \bold \small "Dm → A7" } d8\downbow a,4\downbow^\markup { \tiny \italic "ap." } cis'8-3\downbow | \break \key d \major \mark \markup { \box \bold \small "A' (Gran Zapateo)" } d8-2\downbow^\markup { \sans \bold \small "D (Rolls + Traslación a X)" } fis8-1_\markup { \italic \bold "m↑" } d'8-3_\markup { \italic \bold "a↑" } a'8-4_\markup { \italic \bold "c↑>" } cis''8^\markup { \tiny \bold "-3" }\downbow d''8-4\upbow | <d g d' b'>8\downbow^\markup { \tiny \bold "0°/90°" }^\markup { \sans \bold \small "G/D → Em7" } <d g d' b'>8\downbow-.->^\markup { \tiny \bold "ch" } d''8-4_\markup { \italic \bold "c↑>" } <e b g'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } a'8-4_\markup { \italic \bold "c↑>" } | a,8\downbow^\markup { \sans \bold \small "D/A (Cascada Arm.8va)" } <d''\harmonic>8-4^\markup { \tiny \italic \bold "Arm.8va(m+a↑)" } a'8-4_\markup { \italic \bold "c↑" } <fis'\harmonic>8-3_\markup { \tiny \italic "m+a↑" } <a'\harmonic>8^\markup { \tiny \italic \bold "Arm. XII" } cis''8-4_\markup { \italic \bold "c↑>" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } <a g' cis''>16\downbow^\markup { \tiny \bold "0°/90°" } <a g' cis''>16\upbow <a g' cis''>8\downbow^\markup { \tiny \bold "0°/90°" } e''4-4_\markup { \italic \bold "c↑>" } cis''8-1_\markup { \italic \bold "a↑" } | \break \mark \markup { \box \bold \small "Coda Triunfal" } <b, d b g'>4_\markup { \tiny \italic \bold "P-m-a-c [T]" }^\markup { \sans \bold \small "G → Gm ([T])" } a'8-4_\markup { \italic \bold "c↑>" } <bes, d bes g'>4_\markup { \tiny \italic \bold "P-m-a-c [T]" } g'8-3_\markup { \italic \bold "c↑>" } | a,8\downbow^\markup { \sans \bold \small "D (Escala Relámpago)" } d8\upbow fis8-2\downbow a8\upbow d'8-3\downbow a'8-4\upbow | <a, e cis' a'>4\downbow^\markup { \tiny \bold "0°/90°" }^\markup { \sans \bold \small "A7 → D (Traste XII!)" } cis''8^\markup { \tiny \bold "-1" }\downbow d''8-2\upbow e''4-4\downbow-> | <d fis d' a'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "D (Gran Final)" } <a\harmonic d'\harmonic a'\harmonic e''\harmonic>4.^\markup { \tiny \italic \bold "Arm. XII" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\3>8 <a\2>8 <fis'\1>8 <a'\1>8 <cis''\1>8 <d''\1>8 | <g\3>8 <d''\1>8 <e''\1>8 <d''\1>8 <b'\1>8 <e'\2>8 | <a,\4>8 <a\3 g'\2 cis''\1>16 <a\3 g'\2 cis''\1>16 <a\3 g'\2 cis''\1>8 <e\3 cis'\2 a'\1>8 <g'\1>8 <e'\1>8 | <d\4>8 <fis\3>8 <d'\2>8 <a'\1>8 <d'\2>8 <fis\3>8 | <b,\4>8 <fis\3>8 <a'\1>8 <gis\3>8 <d'\2>8 <gis'\1>8 | <d\4>8 <g\3 d'\2 b'\1>16 <g\3 d'\2 b'\1>16 <g\3 d'\2 b'\1>8 <d''\1>8 <b'\1>8 <g'\2>8 | <a,\4>8 <a\3>8 <a\2>8 <e'\2>8 <e'\1>8 <a'\1>8 | <d\3>8 <fis\3 fis'\1>4\glissando <b\3 b'\1>4. | <d\3>8 <a'\1>8 <f\3>8 <bes'\1>8 <e\3>8 <a'\1>8 | <d\4>8 <g\3>8 <d'\2>8 <c''\1>8( <bes'\1>8) <d'\2>8 | <c\4>8 <e\3>8 <d\3>8 <c\4>8 <b,\4>8 <bes,\4>8 | <c\4 f\3 a\2 f'\1>4 <a'\1>8 <a,\4 e\3 cis'\2 g'\1>4. | <d\4>8 <f\3>8 <bes'\1>8 <bes,\4>8 <c'\2>8 <f'\1>8 | <e\3>8 <bes'\1>16( <g'\1>16) <e'\1>8 <d'\2>8( <bes\2>8) <d\3>8 | <a,\4>8 \tuplet 3/2 { <a'\1>16( <bes'\1>16 <a'\1>16) } <g'\1>8 <cis'\2>8 <e'\1>8 <cis''\1>8 | <d''\1>4 <d\3>8 <a,\4>4 <cis'\2>8 | <d\4>8 <fis\3>8 <d'\2>8 <a'\1>8 <cis''\1>8 <d''\1>8 | <d\4 g\3 d'\2 b'\1>8 <d\4 g\3 d'\2 b'\1>8 <d''\1>8 <e\3 b\2 g'\1>4 <a'\1>8 | <a,\4>8 <d'\harmonic\2>8^\markup { \tiny "[17]" } <a'\1>8 <fis\harmonic\3>8^\markup { \tiny "[16]" } <a'\harmonic\2>8 <cis''\1>8 | <a,\4>8 <a\3 g'\2 cis''\1>16 <a\3 g'\2 cis''\1>16 <a\3 g'\2 cis''\1>8 <e''\1>4 <cis''\1>8 | <b,\4 d\3 b\2 g'\1>4 <a'\1>8 <bes,\4 d\3 bes\2 g'\1>4 <g'\1>8 | <a,\4>8 <d\3>8 <fis\3>8 <a\2>8 <d'\2>8 <a'\1>8 | <a,\4 e\3 cis'\2 a'\1>4 <cis''\1>8 <d''\1>8 <e''\1>4 | <d\4 fis\3 d'\2 a'\1>4. <a\harmonic\4 d'\harmonic\3 a'\harmonic\2 e''\harmonic\1>4. | \bar "|."
      }
    >>
    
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
