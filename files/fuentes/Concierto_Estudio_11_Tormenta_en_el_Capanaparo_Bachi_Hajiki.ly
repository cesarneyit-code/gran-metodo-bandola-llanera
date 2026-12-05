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
      instrumentName = \markup { \bold \normalsize "Nº 11" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 70
        \key d \minor
        \time 6/8
        \mark \markup { \box \bold \small "A (Cadenas 50/50 Bachi-Hajiki)" } d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm (2 notas por cada púa)" } a'16-4\downbow(^\markup { \tiny \bold "P.O." } f'16)-1 g'16-3\upbow(^\markup { \tiny \bold "P.O." } e'16) d'8-4\downbow(^\markup { \tiny \bold "P.O." } a8) f8-3\upbow | bes,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Gm" } bes'16-4\downbow(^\markup { \tiny \bold "P.O." } g'16)-1 a'16-3\upbow(^\markup { \tiny \bold "P.O." } g'16)-1 d'8-3\downbow(^\markup { \tiny \bold "P.O." } bes8)-1 d8\upbow | c8-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "C" } g'16-3\downbow(^\markup { \tiny \bold "P.O." } e'16) d'16-4\upbow(^\markup { \tiny \bold "P.O." } c'16)-2 bes8-1\downbow(^\markup { \tiny \bold "P.O." } a8) e8-1\upbow | c8-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "F" } a16\downbow(^\markup { \tiny \bold "H" } bes16)-1 c'16-3\upbow(^\markup { \tiny \bold "H" } d'16)-4 f'4-1\downbow e'8\upbow | \break bes,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bb" } bes'16-4\downbow(^\markup { \tiny \bold "P.O." } a'16)-3 g'16-1\upbow(^\markup { \tiny \bold "P.O." } e'16) c'8-3\downbow(^\markup { \tiny \bold "P.O." } bes8)-1 f8-3\upbow | e8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Gm6/E" } g'16-3\downbow(^\markup { \tiny \bold "P.O." } e'16) d'16-4\upbow(^\markup { \tiny \bold "P.O." } bes16)-1 g8-4\downbow(^\markup { \tiny \bold "P.O." } e8)-1 d8\upbow | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } a'16-4\downbow(^\markup { \tiny \bold "P.O." } g'16)-2 e'16\upbow(^\markup { \tiny \bold "H" } g'16)-2 cis'8-3\downbow(^\markup { \tiny \bold "P.O." } a8) e8-1\upbow | d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } d'8-4_\markup { \italic \bold "m↑" } a'8-4_\markup { \italic \bold "c↑>" } <d f d' a'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \break \mark \markup { \box \bold \small "B (Floreo Zaghrouda: 3 notas en 1 púa)" } a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7b9 (Mordentes frigios)" } \tuplet 3/2 { a'16-3\downbow(^\markup { \tiny \bold "Mord." } bes'16-4 a'16)-3 } g'8-1\upbow \tuplet 3/2 { cis'16-3\downbow(^\markup { \tiny \bold "Mord." } d'16-4 cis'16)-3 } bes8-1\upbow a8\downbow | d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } \tuplet 3/2 { f'16-1\downbow(^\markup { \tiny \bold "Mord." } g'16-3 f'16)-1 } e'8\upbow \tuplet 3/2 { d'16-3\downbow(^\markup { \tiny \bold "Mord." } ees'16-4 d'16)-3 } c'8-1\upbow a8\downbow | bes,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Gm" } \tuplet 3/2 { g'16-1\downbow(^\markup { \tiny \bold "Mord." } a'16-3 g'16)-1 } bes'8-4\upbow \tuplet 3/2 { g'16-1\downbow(^\markup { \tiny \bold "Mord." } a'16-3 g'16)-1 } d'8-3\upbow bes8-1\downbow | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } \tuplet 3/2 { bes16-1\downbow(^\markup { \tiny \bold "Mord." } cis'16-4 bes16)-1 } a8\upbow \tuplet 3/2 { e16-1\downbow(^\markup { \tiny \bold "Mord." } f16-2 e16)-1 } d8\upbow cis8-4\downbow | \break d8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm (Cascada Hajiki en Pos. V)" } c''16-4\downbow(^\markup { \tiny \bold "P.O." } a'16)-1 f'16-4\upbow(^\markup { \tiny \bold "P.O." } d'16)-1 a8-3\downbow(^\markup { \tiny \bold "P.O." } g8)-1 d8-1\upbow | d8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Gm (CV)" } c''16-4\downbow(^\markup { \tiny \bold "P.O." } bes'16)-2 f'16-4\upbow(^\markup { \tiny \bold "P.O." } d'16)-1 bes8-4\downbow(^\markup { \tiny \bold "P.O." } g8)-1 d8-1\upbow | b,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "E7 → A7" } \tuplet 3/2 { gis'16-3\downbow(^\markup { \tiny \bold "Mord." } a'16-4 gis'16)-3 } e'8\upbow a,8\downbow^\markup { \tiny \italic "ap." } cis'8-3\downbow g'8-2\upbow | a'4-4\downbow->^\markup { \sans \bold \small "Dm" } d'8-4_\markup { \italic \bold "m↑" } d4.\downbow^\markup { \tiny \italic "ap." } | \break \mark \markup { \box \bold \small "A'" } d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm (Relámpago desde Traste X)" } d''16-4\downbow(^\markup { \tiny \bold "P.O." } c''16)-2 a'16-1\upbow(^\markup { \tiny \bold "P.O." } e'16) f'8-4\downbow(^\markup { \tiny \bold "P.O." } d'8)-1 a8-3\upbow | bes,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Gm → C7" } bes'16-4\downbow(^\markup { \tiny \bold "P.O." } g'16)-1 d'16-3\upbow(^\markup { \tiny \bold "P.O." } bes16)-1 c8-2\downbow^\markup { \tiny \italic "ap." } c'8-3_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "c↑" } | c8-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "F → Bb" } \tuplet 3/2 { f'16-1\downbow(^\markup { \tiny \bold "Mord." } g'16-3 f'16)-1 } e'8\upbow bes,8-1\downbow^\markup { \tiny \italic "ap." } c'8-3_\markup { \italic \bold "m↑" } f'8-1_\markup { \italic \bold "a↑" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } a'16-4\downbow(^\markup { \tiny \bold "P.O." } g'16)-2 e'16\upbow(^\markup { \tiny \bold "H" } g'16)-2 cis'8-3\downbow e'8_\markup { \italic \bold "c↑" } cis'8-3_\markup { \italic \bold "m↑" } | \break \mark \markup { \box \bold \small "Coda" } <d f d' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Dm → Bb → A7" } <bes, f c' f'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } <a, e cis' g'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | a'16-4\downbow(^\markup { \tiny \bold "P.O." }^\markup { \sans \bold \small "Dm (Cascada final)" } f'16)-1 d'16-4\upbow(^\markup { \tiny \bold "P.O." } a16) f16-3\downbow(^\markup { \tiny \bold "P.O." } d16) d8-4\upbow(^\markup { \tiny \bold "P.O." } a,8) d8\downbow^\markup { \tiny \italic "ap." } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7 (Zaghrouda final)" } \tuplet 3/2 { cis'16-3\downbow(^\markup { \tiny \bold "Mord." } d'16-4 cis'16)-3 } e'8_\markup { \italic \bold "a↑" } g'8-2\downbow a'8-4\upbow cis''8-4_\markup { \italic \bold "c↑>" } | <d a f' a'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Dm" } <a, d a f'>4.\downbow^\markup { \tiny \bold "0°/90°" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\3>8 <a'\1>16( <f'\1>16) <g'\1>16( <e'\1>16) <d'\2>8( <a\2>8) <f\3>8 | <bes,\4>8 <bes'\1>16( <g'\1>16) <a'\1>16( <g'\1>16) <d'\2>8( <bes\2>8) <d\3>8 | <c\4>8 <g'\1>16( <e'\1>16) <d'\2>16( <c'\2>16) <bes\2>8( <a\2>8) <e\3>8 | <c\4>8 <a\2>16( <bes\2>16) <c'\2>16( <d'\2>16) <f'\1>4 <e'\1>8 | <bes,\4>8 <bes'\1>16( <a'\1>16) <g'\1>16( <e'\1>16) <c'\2>8( <bes\2>8) <f\3>8 | <e\3>8 <g'\1>16( <e'\1>16) <d'\2>16( <bes\2>16) <g\3>8( <e\3>8) <d\3>8 | <a,\4>8 <a'\1>16( <g'\1>16) <e'\1>16( <g'\1>16) <cis'\2>8( <a\2>8) <e\3>8 | <d\3>8 <d'\2>8 <a'\1>8 <d\4 f\3 d'\2 a'\1>4. | <a,\4>8 \tuplet 3/2 { <a'\1>16( <bes'\1>16 <a'\1>16) } <g'\1>8 \tuplet 3/2 { <cis'\2>16( <d'\2>16 <cis'\2>16) } <bes\2>8 <a\2>8 | <d\3>8 \tuplet 3/2 { <f'\1>16( <g'\1>16 <f'\1>16) } <e'\1>8 \tuplet 3/2 { <d'\2>16( <ees'\2>16 <d'\2>16) } <c'\2>8 <a\2>8 | <bes,\4>8 \tuplet 3/2 { <g'\1>16( <a'\1>16 <g'\1>16) } <bes'\1>8 \tuplet 3/2 { <g'\1>16( <a'\1>16 <g'\1>16) } <d'\2>8 <bes\2>8 | <a,\4>8 \tuplet 3/2 { <bes\2>16( <cis'\2>16 <bes\2>16) } <a\2>8 \tuplet 3/2 { <e\3>16( <f\3>16 <e\3>16) } <d\3>8 <cis\4>8 | <d\4>8 <c''\1>16( <a'\1>16) <f'\2>16( <d'\2>16) <a\3>8( <g\3>8) <d\4>8 | <d\4>8 <c''\1>16( <bes'\1>16) <f'\2>16( <d'\2>16) <bes\3>8( <g\3>8) <d\4>8 | <b,\4>8 \tuplet 3/2 { <gis'\1>16( <a'\1>16 <gis'\1>16) } <e'\1>8 <a,\4>8 <cis'\2>8 <g'\1>8 | <a'\1>4 <d'\2>8 <d\3>4. | <d\3>8 <d''\1>16( <c''\1>16) <a'\1>16( <e'\1>16) <f'\2>8( <d'\2>8) <a\3>8 | <bes,\4>8 <bes'\1>16( <g'\1>16) <d'\2>16( <bes\2>16) <c\4>8 <c'\2>8 <e'\1>8 | <c\4>8 \tuplet 3/2 { <f'\1>16( <g'\1>16 <f'\1>16) } <e'\1>8 <bes,\4>8 <c'\2>8 <f'\1>8 | <a,\4>8 <a'\1>16( <g'\1>16) <e'\1>16( <g'\1>16) <cis'\2>8 <e'\1>8 <cis'\2>8 | <d\4 f\3 d'\2 a'\1>4 <bes,\4 f\3 c'\2 f'\1>4 <a,\4 e\3 cis'\2 g'\1>4 | <a'\1>16( <f'\1>16) <d'\2>16( <a\2>16) <f\3>16( <d\3>16) <d\4>8( <a,\4>8) <d\3>8 | <a,\4>8 \tuplet 3/2 { <cis'\2>16( <d'\2>16 <cis'\2>16) } <e'\1>8 <g'\1>8 <a'\1>8 <cis''\1>8 | <d\4 a\3 f'\2 a'\1>4. <a,\4 d\3 a\2 f'\1>4. | \bar "|."
      }
    >>
    
  >>
  \layout {
    \context {
      \TabStaff
      \revert TimeSignature.stencil
    }
  }
}
