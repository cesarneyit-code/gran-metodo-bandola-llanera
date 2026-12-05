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
      instrumentName = \markup { \bold \normalsize "Nº 5" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 94
        \key d \major
        \time 3/4
        \mark \markup { \box \bold \small "A" } d8-2\downbow^\markup { \sans \bold \small "D (Sweep ∏∏∏ + c↑ P.O.)" } fis8-1\downbow d'8-3\downbow cis''8-4_\markup { \italic \bold "c↑>" }(^\markup { \tiny \bold "P.O." } a'8)-1 d'8-2_\markup { \italic \bold "a↑" } | d8-1\downbow^\markup { \sans \bold \small "G/D (CV)" } g8-1\downbow d'8-1\downbow d''8-4_\markup { \italic \bold "c↑>" }(^\markup { \tiny \bold "P.O." } b'8)-1 g'8-4_\markup { \italic \bold "a↑" } | cis8-1\downbow^\markup { \sans \bold \small "A7 (Pos. IV)" } g8-2\downbow cis'8-1\downbow cis''8-4_\markup { \italic \bold "c↑>" }(^\markup { \tiny \bold "P.O." } a'8)-2 cis'8-1_\markup { \italic \bold "a↑" } | d8-4\downbow->^\markup { \sans \bold \small "D (Baixaria 7 Cordas)" } cis8-3\upbow b,8-1\downbow a,8\upbow b,8-1\downbow cis8-3\upbow | \break b,8-1\downbow^\markup { \sans \bold \small "Bm (CII)" } fis8-3\downbow cis'8-4\downbow a'8-4_\markup { \italic \bold "c↑>" }(^\markup { \tiny \bold "P.O." } fis'8)-1 b8-1_\markup { \italic \bold "a↑" } | e8-1\downbow^\markup { \sans \bold \small "E7 (II7 de Quirpa)" } b8-1\downbow gis'8-2\upbow b'8-4_\markup { \italic \bold "c↑>" }(^\markup { \tiny \bold "P.O." } gis'8)-2 b8-1_\markup { \italic \bold "a↑" } | \tuplet 3/2 { a'8-4\downbow^\markup { \sans \bold \small "A7 (Tresillos veloces)" } g'8-2\upbow fis'8-1\downbow } \tuplet 3/2 { d'8-4\upbow cis'8-3\downbow b8-1\upbow } a4\downbow^\markup { \tiny \italic "ap." } | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <d fis d' a'>4\downbow^\markup { \tiny \bold "0°/90°" } <d fis d' a'>4\downbow-.->^\markup { \tiny \bold "ch" } | \break \key d \minor \mark \markup { \box \bold \small "B (Quirpa Menor)" } d8-1\downbow^\markup { \sans \bold \small "Dm (CV)" } a8-3\downbow f'8-4\downbow c''8-4_\markup { \italic \bold "c↑>" }(^\markup { \tiny \bold "P.O." } a'8)-1 f'8-4_\markup { \italic \bold "a↑" } | d8-1\downbow^\markup { \sans \bold \small "Gm (CV)" } g8-1\downbow d'8-1\downbow c''8-4_\markup { \italic \bold "c↑>" }(^\markup { \tiny \bold "P.O." } bes'8)-2 d'8-1_\markup { \italic \bold "a↑" } | c8-3\downbow^\markup { \sans \bold \small "C (Baixaria cromática)" } e8-2\upbow d8\downbow c8-3\upbow b,8-2\downbow bes,8-1\upbow | f4-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "F → A7" } <a f'>4_\markup { \tiny \italic \bold "m+a↑" } a,4\downbow^\markup { \tiny \italic "ap." } | \break d8-3\downbow^\markup { \sans \bold \small "Bb (Pos. III)" } f8-1\downbow c'8-1\downbow bes'8-4_\markup { \italic \bold "c↑>" }(^\markup { \tiny \bold "P.O." } g'8)-1 c'8-1_\markup { \italic \bold "a↑" } | e8-1\downbow^\markup { \sans \bold \small "Gm6/E" } d'8-4\downbow g'8-2\upbow bes'8-4_\markup { \italic \bold "c↑>" }(^\markup { \tiny \bold "P.O." } g'8)-2 bes8-1_\markup { \italic \bold "a↑" } | a,8\downbow^\markup { \sans \bold \small "A7 (Escala Villa-Lobos)" } cis8-3\upbow e8-1\downbow g8-4\upbow cis'8-3\downbow g'8-2\upbow | a'4-4\downbow->^\markup { \sans \bold \small "Dm → D7" } d4\downbow^\markup { \tiny \italic "ap." } fis4-3\downbow | \break \key d \major \mark \markup { \box \bold \small "A'" } d8-1\downbow^\markup { \sans \bold \small "G (CV)" } g8-1\downbow d'8-1\downbow d''8-4_\markup { \italic \bold "c↑>" }(^\markup { \tiny \bold "P.O." } b'8)-1 g'8-4_\markup { \italic \bold "a↑" } | d8-2\downbow^\markup { \sans \bold \small "D (Pos. IV-V)" } fis8-1\downbow d'8-3\downbow cis''8-4_\markup { \italic \bold "c↑>" }(^\markup { \tiny \bold "P.O." } a'8)-1 d'8-2_\markup { \italic \bold "a↑" } | <b, e b gis'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "E7 → A7 (II7 → V7)" } a'8-4_\markup { \italic \bold "c↑" } <cis g cis' a'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | d8\downbow^\markup { \sans \bold \small "D (Baixaria brava)" } cis8-3\upbow d8-4\downbow e8-1\upbow fis8-3\downbow a8\upbow | \break \mark \markup { \box \bold \small "Coda" } <d' b'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "G → A7" } <e' cis''>4_\markup { \tiny \italic \bold "P+a↑" } <cis' a'>4_\markup { \tiny \italic \bold "P+a↑" } | \tuplet 3/2 { cis''8-3\downbow^\markup { \sans \bold \small "D" } b'8-1\upbow a'8^\markup { \tiny \bold "-1" }\downbow } \tuplet 3/2 { g'8-2\upbow fis'8-1\downbow e'8\upbow } d'4-4\downbow^\markup { \tiny \italic "ap." } | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7 (Repique)" } cis'16-3\downbow cis'16-3\upbow cis'8-3\downbow a'4-4\downbow | <d fis d' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "D" } d4\downbow^\markup { \tiny \italic "ap." } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\4>8 <fis\3>8 <d'\2>8 <cis''\1>8( <a'\1>8) <d'\2>8 | <d\4>8 <g\3>8 <d'\2>8 <d''\1>8( <b'\1>8) <g'\2>8 | <cis\4>8 <g\3>8 <cis'\2>8 <cis''\1>8( <a'\1>8) <cis'\2>8 | <d\4>8 <cis\4>8 <b,\4>8 <a,\4>8 <b,\4>8 <cis\4>8 | <b,\4>8 <fis\3>8 <cis'\2>8 <a'\1>8( <fis'\1>8) <b\2>8 | <e\3>8 <b\2>8 <gis'\1>8 <b'\1>8( <gis'\1>8) <b\2>8 | \tuplet 3/2 { <a'\1>8 <g'\1>8 <fis'\1>8 } \tuplet 3/2 { <d'\2>8 <cis'\2>8 <b\2>8 } <a\2>4 | <d\3>4 <d\4 fis\3 d'\2 a'\1>4 <d\4 fis\3 d'\2 a'\1>4 | <d\4>8 <a\3>8 <f'\2>8 <c''\1>8( <a'\1>8) <f'\2>8 | <d\4>8 <g\3>8 <d'\2>8 <c''\1>8( <bes'\1>8) <d'\2>8 | <c\4>8 <e\3>8 <d\3>8 <c\4>8 <b,\4>8 <bes,\4>8 | <f\3>4 <a\2 f'\1>4 <a,\4>4 | <d\4>8 <f\3>8 <c'\2>8 <bes'\1>8( <g'\1>8) <c'\2>8 | <e\3>8 <d'\2>8 <g'\1>8 <bes'\1>8( <g'\1>8) <bes\2>8 | <a,\4>8 <cis\4>8 <e\3>8 <g\3>8 <cis'\2>8 <g'\1>8 | <a'\1>4 <d\3>4 <fis\3>4 | <d\4>8 <g\3>8 <d'\2>8 <d''\1>8( <b'\1>8) <g'\2>8 | <d\4>8 <fis\3>8 <d'\2>8 <cis''\1>8( <a'\1>8) <d'\2>8 | <b,\4 e\3 b\2 gis'\1>4 <a'\1>8 <cis\4 g\3 cis'\2 a'\1>4. | <d\3>8 <cis\4>8 <d\4>8 <e\3>8 <fis\3>8 <a\2>8 | <d'\2 b'\1>4 <e'\2 cis''\1>4 <cis'\2 a'\1>4 | \tuplet 3/2 { <cis''\1>8 <b'\1>8 <a'\1>8 } \tuplet 3/2 { <g'\1>8 <fis'\1>8 <e'\1>8 } <d'\2>4 | <a,\4>4 <cis'\2>16 <cis'\2>16 <cis'\2>8 <a'\1>4 | <d\4 fis\3 d'\2 a'\1>2 <d\3>4 | \bar "|."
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
