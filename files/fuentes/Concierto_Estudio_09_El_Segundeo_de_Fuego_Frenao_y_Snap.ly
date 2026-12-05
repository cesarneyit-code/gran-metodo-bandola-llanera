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
      instrumentName = \markup { \bold \normalsize "Nº 9" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 72
        \key a \minor
        \time 6/8
        \mark \markup { \box \bold \small "A (Segundeo + Frenao ch)" } a,8\downbow^\markup { \tiny \bold "40°" }^\markup { \sans \bold \small "Am (Por corrío: ch en 3 y 6)" } <e c' a'>8\downbow^\markup { \tiny \bold "0°/90°" } <e c' a'>8\downbow-.->^\markup { \tiny \bold "ch" } a,8\downbow^\markup { \tiny \bold "40°" } <e c' a'>8\upbow <e c' a'>8\downbow-.->^\markup { \tiny \bold "ch" } | b,8-1\downbow^\markup { \tiny \bold "40°" }^\markup { \sans \bold \small "G" } <d b g'>8\downbow^\markup { \tiny \bold "0°/90°" } <d b g'>8\downbow-.->^\markup { \tiny \bold "ch" } g8-4\downbow^\markup { \tiny \bold "40°" } <d b g'>8\upbow <d b g'>8\downbow-.->^\markup { \tiny \bold "ch" } | c8-2\downbow^\markup { \tiny \bold "40°" }^\markup { \sans \bold \small "F" } <f a f'>8\downbow^\markup { \tiny \bold "0°/90°" } <f a f'>8\downbow-.->^\markup { \tiny \bold "ch" } f8-3\downbow^\markup { \tiny \bold "40°" } <f a f'>8\upbow <f a f'>8\downbow-.->^\markup { \tiny \bold "ch" } | b,8-1\downbow^\markup { \tiny \bold "40°" }^\markup { \sans \bold \small "E7 (Línea a 40°)" } e8-2\upbow b8-1\downbow gis'8-4\upbow e'8\downbow c'8-3\upbow | \break <a, e c' e'>8\downbow-.->^\markup { \tiny \bold "ch" }^\markup { \sans \bold \small "Am (Por derecho: ch en 1 y 4)" } a'8-4_\markup { \italic \bold "c↑>" } c'8-2_\markup { \italic \bold "a↑" } <a, e c' e'>8\downbow-.->^\markup { \tiny \bold "ch" } g'8-2_\markup { \italic \bold "c↑>" } b8-1_\markup { \italic \bold "a↑" } | <b, d b g'>8\downbow-.->^\markup { \tiny \bold "ch" }^\markup { \sans \bold \small "G" } b'8-4_\markup { \italic \bold "c↑>" } d'8-2_\markup { \italic \bold "a↑" } <b, d b g'>8\downbow-.->^\markup { \tiny \bold "ch" } g'8-2_\markup { \italic \bold "c↑>" } a8_\markup { \italic \bold "a↑" } | <c f a f'>8\downbow-.->^\markup { \tiny \bold "ch" }^\markup { \sans \bold \small "F → E7" } a'8-4_\markup { \italic \bold "c↑>" } f'8-1_\markup { \italic \bold "a↑" } b,8-1\downbow^\markup { \tiny \bold "40°" } e8-2\upbow gis'8-4_\markup { \italic \bold "c↑>" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Am" } c'8-2_\markup { \italic \bold "m↑" } a'8-4_\markup { \italic \bold "c↑>" } <a, e c' a'>4.\downbow^\markup { \tiny \bold "0°/90°" } | \break \mark \markup { \box \bold \small "B (Chicken-Jalao Snap!)" } d8\downbow^\markup { \tiny \bold "40°" }^\markup { \sans \bold \small "Dm (P libre + Snap m↑!/a↑!)" } d'8-4_\markup { \italic \bold "m↑! (snap)" } a'8-4_\markup { \italic \bold "a↑!" } f8-2\downbow^\markup { \tiny \bold "40°" } d'8-4_\markup { \italic \bold "m↑!" } f'8-1_\markup { \italic \bold "a↑!" } | bes,8-1\downbow^\markup { \tiny \bold "40°" }^\markup { \sans \bold \small "Gm" } g8-4_\markup { \italic \bold "m↑!" } g'8-2_\markup { \italic \bold "a↑!" } d8\downbow^\markup { \tiny \bold "40°" } bes8-1_\markup { \italic \bold "m↑!" } g'8-3_\markup { \italic \bold "a↑!" } | a,8\downbow^\markup { \tiny \bold "40°" }^\markup { \sans \bold \small "A7" } e8-1_\markup { \italic \bold "m↑!" } cis'8-3_\markup { \italic \bold "a↑!" } cis8-4\downbow^\markup { \tiny \bold "40°" } e8-1_\markup { \italic \bold "m↑!" } g'8-2_\markup { \italic \bold "a↑!" } | d8\downbow^\markup { \tiny \bold "40°" }^\markup { \sans \bold \small "Dm" } a8_\markup { \italic \bold "m↑!" } f'8-1_\markup { \italic \bold "a↑!" } d8\downbow^\markup { \tiny \bold "40°" } <f d' a'>8\downbow^\markup { \tiny \bold "0°/90°" } <f d' a'>8\downbow-.->^\markup { \tiny \bold "ch" } | \break c8-2\downbow^\markup { \tiny \bold "40°" }^\markup { \sans \bold \small "F → C" } f8-3_\markup { \italic \bold "m↑!" } a8_\markup { \italic \bold "a↑!" } c8-2\downbow^\markup { \tiny \bold "40°" } e8-1_\markup { \italic \bold "m↑!" } e'8_\markup { \italic \bold "a↑!" } | d8\downbow^\markup { \tiny \bold "40°" }^\markup { \sans \bold \small "Dm → Am" } d'8-4_\markup { \italic \bold "m↑!" } f'8-1_\markup { \italic \bold "a↑!" } a,8\downbow^\markup { \tiny \bold "40°" } e8-1_\markup { \italic \bold "m↑!" } c'8-2_\markup { \italic \bold "a↑!" } | bes,8-1\downbow^\markup { \tiny \bold "40°" }^\markup { \sans \bold \small "Bb → E7" } f8-3_\markup { \italic \bold "m↑!" } c'8-4_\markup { \italic \bold "a↑!" } b,8-1\downbow^\markup { \tiny \bold "40°" } e8-2_\markup { \italic \bold "m↑!" } gis'8-4_\markup { \italic \bold "a↑!" } | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Am" } <e c' a'>8\downbow-.->^\markup { \tiny \bold "ch" } a'4.-4_\markup { \italic \bold "c↑>" } | \break \mark \markup { \box \bold \small "A'" } a,8\downbow^\markup { \tiny \bold "40°" }^\markup { \sans \bold \small "Am (CV) → G" } <a e' c''>8\downbow^\markup { \tiny \bold "0°/90°" } <a e' c''>8\downbow-.->^\markup { \tiny \bold "ch" } g8-1\downbow^\markup { \tiny \bold "40°" } d'8-1_\markup { \italic \bold "m↑!" } b'8-3_\markup { \italic \bold "a↑!" } | c8-1\downbow^\markup { \tiny \bold "40°" }^\markup { \sans \bold \small "F → E7" } <f d' a'>8\downbow^\markup { \tiny \bold "0°/90°" } <f d' a'>8\downbow-.->^\markup { \tiny \bold "ch" } b,8-1\downbow^\markup { \tiny \bold "40°" } c'8-2_\markup { \italic \bold "m↑!" } gis'8-3_\markup { \italic \bold "a↑!" } | d8\downbow^\markup { \tiny \bold "40°" }^\markup { \sans \bold \small "Dm → Am" } a'8-4\upbow f'8-1\downbow a,8\downbow c'8-2_\markup { \italic \bold "m↑!" } e'8_\markup { \italic \bold "a↑!" } | b,8-1\downbow^\markup { \sans \bold \small "E7 (Escala Frigia Dominante)" } d8\upbow e8-2\downbow f8-3\upbow bes8-1\downbow b8-2\upbow | \break \mark \markup { \box \bold \small "Coda" } <a, e c' a'>8\downbow^\markup { \tiny \bold "0°/90°" }^\markup { \sans \bold \small "Am → G → F" } <a, e c' a'>8\downbow-.->^\markup { \tiny \bold "ch" } <b, d b g'>8\downbow^\markup { \tiny \bold "0°/90°" } <b, d b g'>8\downbow-.->^\markup { \tiny \bold "ch" } <c f a f'>4\downbow^\markup { \tiny \bold "0°/90°" } | b,8-1\downbow^\markup { \tiny \bold "40°" }^\markup { \sans \bold \small "E7 (Repique y ch)" } <e b gis'>16\downbow^\markup { \tiny \bold "0°/90°" } <e b gis'>16\upbow <e b gis'>8\downbow-.->^\markup { \tiny \bold "ch" } gis'8-3\downbow^\markup { \tiny \bold "40°" } b'8-4\upbow gis'8-1\downbow | d8\downbow^\markup { \tiny \bold "40°" }^\markup { \sans \bold \small "Dm → E7" } d'8-4_\markup { \italic \bold "m↑!" } a'8-4_\markup { \italic \bold "a↑!" } b,8-1\downbow^\markup { \tiny \bold "40°" } e8-2_\markup { \italic \bold "m↑!" } gis'8-4_\markup { \italic \bold "a↑!" } | <a, e c' a'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Am" } <a, e c' a'>4.\downbow-.->^\markup { \tiny \bold "ch" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <a,\4>8 <e\3 c'\2 a'\1>8 <e\3 c'\2 a'\1>8 <a,\4>8 <e\3 c'\2 a'\1>8 <e\3 c'\2 a'\1>8 | <b,\4>8 <d\3 b\2 g'\1>8 <d\3 b\2 g'\1>8 <g\3>8 <d\3 b\2 g'\1>8 <d\3 b\2 g'\1>8 | <c\4>8 <f\3 a\2 f'\1>8 <f\3 a\2 f'\1>8 <f\3>8 <f\3 a\2 f'\1>8 <f\3 a\2 f'\1>8 | <b,\4>8 <e\3>8 <b\2>8 <gis'\1>8 <e'\1>8 <c'\2>8 | <a,\4 e\3 c'\2 e'\1>8 <a'\1>8 <c'\2>8 <a,\4 e\3 c'\2 e'\1>8 <g'\1>8 <b\2>8 | <b,\4 d\3 b\2 g'\1>8 <b'\1>8 <d'\2>8 <b,\4 d\3 b\2 g'\1>8 <g'\1>8 <a\2>8 | <c\4 f\3 a\2 f'\1>8 <a'\1>8 <f'\1>8 <b,\4>8 <e\3>8 <gis'\1>8 | <a,\4>8 <c'\2>8 <a'\1>8 <a,\4 e\3 c'\2 a'\1>4. | <d\3>8 <d'\2>8 <a'\1>8 <f\3>8 <d'\2>8 <f'\1>8 | <bes,\4>8 <g\3>8 <g'\1>8 <d\3>8 <bes\2>8 <g'\1>8 | <a,\4>8 <e\3>8 <cis'\2>8 <cis\4>8 <e\3>8 <g'\1>8 | <d\3>8 <a\2>8 <f'\1>8 <d\3>8 <f\3 d'\2 a'\1>8 <f\3 d'\2 a'\1>8 | <c\4>8 <f\3>8 <a\2>8 <c\4>8 <e\3>8 <e'\1>8 | <d\3>8 <d'\2>8 <f'\1>8 <a,\4>8 <e\3>8 <c'\2>8 | <bes,\4>8 <f\3>8 <c'\2>8 <b,\4>8 <e\3>8 <gis'\1>8 | <a,\4>4 <e\3 c'\2 a'\1>8 <a'\1>4. | <a,\4>8 <a\3 e'\2 c''\1>8 <a\3 e'\2 c''\1>8 <g\3>8 <d'\2>8 <b'\1>8 | <c\4>8 <f\3 d'\2 a'\1>8 <f\3 d'\2 a'\1>8 <b,\4>8 <c'\2>8 <gis'\1>8 | <d\3>8 <a'\1>8 <f'\1>8 <a,\4>8 <c'\2>8 <e'\1>8 | <b,\4>8 <d\3>8 <e\3>8 <f\3>8 <bes\2>8 <b\2>8 | <a,\4 e\3 c'\2 a'\1>8 <a,\4 e\3 c'\2 a'\1>8 <b,\4 d\3 b\2 g'\1>8 <b,\4 d\3 b\2 g'\1>8 <c\4 f\3 a\2 f'\1>4 | <b,\4>8 <e\3 b\2 gis'\1>16 <e\3 b\2 gis'\1>16 <e\3 b\2 gis'\1>8 <gis'\1>8 <b'\1>8 <gis'\1>8 | <d\3>8 <d'\2>8 <a'\1>8 <b,\4>8 <e\3>8 <gis'\1>8 | <a,\4 e\3 c'\2 a'\1>4. <a,\4 e\3 c'\2 a'\1>4. | \bar "|."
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
