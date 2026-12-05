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
      instrumentName = \markup { \bold \normalsize "Nº 1" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 64
        \key d \major
        \time 6/8
        \mark \markup { \box \bold \small "A" } d8-2\downbow^\markup { \sans \bold \small "D (P-m-a-c>; canta c↑)" } fis8-1_\markup { \italic \bold "m↑" } d'8-3_\markup { \italic \bold "a↑" } a'8-4_\markup { \italic \bold "c↑>" } d'8-3_\markup { \italic \bold "a↑" } fis8-1_\markup { \italic \bold "m↑" } | cis8-1\downbow^\markup { \sans \bold \small "D6/C# (Pos. IV)" } fis8-1_\markup { \italic \bold "m↑" } d'8-2_\markup { \italic \bold "a↑" } b'8-4_\markup { \italic \bold "c↑>" } d'8-2_\markup { \italic \bold "a↑" } fis8-1_\markup { \italic \bold "m↑" } | b,8-1\downbow^\markup { \sans \bold \small "Bm (CII)" } fis8-3_\markup { \italic \bold "m↑" } d'8-4_\markup { \italic \bold "a↑" } fis'8-1_\markup { \italic \bold "c↑>" } d'8-4_\markup { \italic \bold "a↑" } fis8-3_\markup { \italic \bold "m↑" } | a,8\downbow^\markup { \sans \bold \small "D7/A" } fis8-3_\markup { \italic \bold "m↑" } c'8-2_\markup { \italic \bold "a↑" } a'8-4_\markup { \italic \bold "c↑>" } c'8-2_\markup { \italic \bold "a↑" } fis8-3_\markup { \italic \bold "m↑" } | \break b,8-1\downbow^\markup { \sans \bold \small "G/B" } d8_\markup { \italic \bold "m↑" } b8-2_\markup { \italic \bold "a↑" } g'8-3_\markup { \italic \bold "c↑>" } b8-2_\markup { \italic \bold "a↑" } d8_\markup { \italic \bold "m↑" } | bes,8-1\downbow^\markup { \sans \bold \small "Gm/Bb" } d8_\markup { \italic \bold "m↑" } bes8-2_\markup { \italic \bold "a↑" } g'8-4_\markup { \italic \bold "c↑>" } bes8-2_\markup { \italic \bold "a↑" } d8_\markup { \italic \bold "m↑" } | a,8\downbow^\markup { \sans \bold \small "D/A" } d8_\markup { \italic \bold "m↑" } a8_\markup { \italic \bold "a↑" } fis'8-1_\markup { \italic \bold "c↑>" } a8_\markup { \italic \bold "a↑" } d8_\markup { \italic \bold "m↑" } | a,8\downbow^\markup { \sans \bold \small "A7" } e8-1_\markup { \italic \bold "m↑" } cis'8-3_\markup { \italic \bold "a↑" } g'8-2_\markup { \italic \bold "c↑>" } e'8_\markup { \italic \bold "c↑" } cis'8-3_\markup { \italic \bold "a↑" } | \break \mark \markup { \box \bold \small "B" } b,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em (Roll inverso P-c-a-m)" } g'8-2_\markup { \italic \bold "c↑>" } b8-1_\markup { \italic \bold "a↑" } e8-1_\markup { \italic \bold "m↑" } b8-1_\markup { \italic \bold "a↑" } g'8-2_\markup { \italic \bold "c↑" } | cis8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7/C# (Pos. IV)" } a'8-3_\markup { \italic \bold "c↑>" } cis'8-1_\markup { \italic \bold "a↑" } g8-2_\markup { \italic \bold "m↑" } cis'8-1_\markup { \italic \bold "a↑" } a'8-3_\markup { \italic \bold "c↑" } | d8-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D (Pos. IV-V)" } b'8-4_\markup { \italic \bold "c↑>" } d'8-3_\markup { \italic \bold "a↑" } fis8-1_\markup { \italic \bold "m↑" } d'8-3_\markup { \italic \bold "a↑" } b'8-4_\markup { \italic \bold "c↑" } | cis8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "F#7 (Pos. IV)" } bes'8-4_\markup { \italic \bold "c↑>" } cis'8-1_\markup { \italic \bold "a↑" } fis8-1_\markup { \italic \bold "m↑" } cis'8-1_\markup { \italic \bold "a↑" } bes'8-4_\markup { \italic \bold "c↑" } | \break b,8-1\downbow^\markup { \sans \bold \small "Bm → Bm/A" } fis8-3_\markup { \italic \bold "m↑" } b8-1_\markup { \italic \bold "a↑" } a'8-4_\markup { \italic \bold "c↑>" } a,8\downbow b8-1_\markup { \italic \bold "a↑" } | gis8-3\downbow^\markup { \sans \bold \small "E7/G# → E7" } d'8-2_\markup { \italic \bold "m↑" } b'8-4_\markup { \italic \bold "a↑" } gis'8^\markup { \tiny \bold "-1" }_\markup { \italic \bold "c↑>" } b8-1_\markup { \italic \bold "a↑" } d8_\markup { \italic \bold "m↑" } | a,8\downbow^\markup { \sans \bold \small "A7sus4 → A7" } e8-1_\markup { \italic \bold "m↑" } d'8-4_\markup { \italic \bold "a↑" } a'8-4_\markup { \italic \bold "c↑>" } cis'8-3_\markup { \italic \bold "a↑" } g'8-2_\markup { \italic \bold "c↑" } | d8\downbow^\markup { \sans \bold \small "D" } d'8-4_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "a↑" } <a, d a fis'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \break \mark \markup { \box \bold \small "A'" } d8\downbow^\markup { \sans \bold \small "G/D (Pos. VII)" } g'8-4_\markup { \italic \bold "m↑" } b'8-1_\markup { \italic \bold "a↑" } d''8-4_\markup { \italic \bold "c↑>" } b'8-1_\markup { \italic \bold "a↑" } g'8-4_\markup { \italic \bold "m↑" } | a,8\downbow^\markup { \sans \bold \small "Dmaj9/A (Pos. V)" } e'8-2_\markup { \italic \bold "m↑" } a'8-1_\markup { \italic \bold "a↑" } cis''8-4_\markup { \italic \bold "c↑>" } a'8-1_\markup { \italic \bold "a↑" } e'8-2_\markup { \italic \bold "m↑" } | e8-1\downbow^\markup { \sans \bold \small "Em7" } d'8-4_\markup { \italic \bold "m↑" } g'8-2_\markup { \italic \bold "a↑" } a'8-4_\markup { \italic \bold "c↑>" } g'8-2_\markup { \italic \bold "a↑" } b8-1_\markup { \italic \bold "m↑" } | a,8\downbow^\markup { \sans \bold \small "A7" } e8-1_\markup { \italic \bold "m↑" } cis'8-3_\markup { \italic \bold "a↑" } a'8-4_\markup { \italic \bold "c↑>" } cis'8-3_\markup { \italic \bold "a↑" } e8-1_\markup { \italic \bold "m↑" } | \break \mark \markup { \box \bold \small "Coda" } d8-4\downbow^\markup { \box \tiny \bold "Z4 (Eco)" }^\markup { \sans \bold \small "D (Z4 Eco)" } d8_\markup { \italic \bold "m↑" } a8_\markup { \italic \bold "a↑" } fis'8-1_\markup { \italic \bold "c↑" } a8_\markup { \italic \bold "a↑" } d8_\markup { \italic \bold "m↑" } | d8\downbow^\markup { \sans \bold \small "Gm/D" } c'8-1_\markup { \italic \bold "m↑" } g'8-1_\markup { \italic \bold "a↑" } bes'8-4_\markup { \italic \bold "c↑>" } g'8-1_\markup { \italic \bold "a↑" } c'8-1_\markup { \italic \bold "m↑" } | a,8\downbow^\markup { \box \tiny \bold "Z2" }^\markup { \sans \bold \small "D (Z2)" } d8_\markup { \italic \bold "m↑" } e'8-1_\markup { \italic \bold "a↑" } b'8-1_\markup { \italic \bold "c↑" } cis''8-3_\markup { \italic \bold "c↑" } d''8-4_\markup { \italic \bold "c↑>" } | <d fis d' a'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "D" } <d'\harmonic>4.-4^\markup { \tiny \italic \bold "Arm. XII" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\4>8 <fis\3>8 <d'\2>8 <a'\1>8 <d'\2>8 <fis\3>8 | <cis\4>8 <fis\3>8 <d'\2>8 <b'\1>8 <d'\2>8 <fis\3>8 | <b,\4>8 <fis\3>8 <d'\2>8 <fis'\1>8 <d'\2>8 <fis\3>8 | <a,\4>8 <fis\3>8 <c'\2>8 <a'\1>8 <c'\2>8 <fis\3>8 | <b,\4>8 <d\3>8 <b\2>8 <g'\1>8 <b\2>8 <d\3>8 | <bes,\4>8 <d\3>8 <bes\2>8 <g'\1>8 <bes\2>8 <d\3>8 | <a,\4>8 <d\3>8 <a\2>8 <fis'\1>8 <a\2>8 <d\3>8 | <a,\4>8 <e\3>8 <cis'\2>8 <g'\1>8 <e'\1>8 <cis'\2>8 | <b,\4>8 <g'\1>8 <b\2>8 <e\3>8 <b\2>8 <g'\1>8 | <cis\4>8 <a'\1>8 <cis'\2>8 <g\3>8 <cis'\2>8 <a'\1>8 | <d\4>8 <b'\1>8 <d'\2>8 <fis\3>8 <d'\2>8 <b'\1>8 | <cis\4>8 <bes'\1>8 <cis'\2>8 <fis\3>8 <cis'\2>8 <bes'\1>8 | <b,\4>8 <fis\3>8 <b\2>8 <a'\1>8 <a,\4>8 <b\2>8 | <gis\3>8 <d'\2>8 <b'\1>8 <gis'\1>8 <b\2>8 <d\3>8 | <a,\4>8 <e\3>8 <d'\2>8 <a'\1>8 <cis'\2>8 <g'\1>8 | <d\3>8 <d'\2>8 <fis'\1>8 <a,\4 d\3 a\2 fis'\1>4. | <d\3>8 <g'\2>8 <b'\1>8 <d''\1>8 <b'\1>8 <g'\2>8 | <a,\4>8 <e'\2>8 <a'\1>8 <cis''\1>8 <a'\1>8 <e'\2>8 | <e\3>8 <d'\2>8 <g'\1>8 <a'\1>8 <g'\1>8 <b\2>8 | <a,\4>8 <e\3>8 <cis'\2>8 <a'\1>8 <cis'\2>8 <e\3>8 | <d\4>8 <d\3>8 <a\2>8 <fis'\1>8 <a\2>8 <d\3>8 | <d\3>8 <c'\2>8 <g'\1>8 <bes'\1>8 <g'\1>8 <c'\2>8 | <a,\4>8 <d\3>8 <e'\2>8 <b'\1>8 <cis''\1>8 <d''\1>8 | <d\4 fis\3 d'\2 a'\1>4. <d'\harmonic\3>4. | \bar "|."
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
