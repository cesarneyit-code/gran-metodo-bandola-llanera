\version "2.24.4"
#(set-global-staff-size 16.0)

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
      instrumentName = \markup { \bold \normalsize "E.13" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 76
        \key a \major
        \time 2/4
        \mark \markup { \box \bold \small "1. Alternado" } a,16\downbow^\markup { \sans \bold \small "A (2 octavas ↗)" } b,16-1\upbow cis16-3\downbow d16\upbow e16-1\downbow fis16-3\upbow gis16-4\downbow a16\upbow | b16-1\downbow^\markup { \sans \bold \small "E7 → A" } cis'16-3\upbow e'16\downbow fis'16-1\upbow gis'16-3\downbow a'16-4\upbow-> b'16-2\downbow cis''16-4\upbow | \mark \markup { \box \bold \small "2. Risha 3+3" } e''8-4\downbow->^\markup { \sans \bold \small "A (Pos. IX → II)" } d''16-2\downbow cis''16-1\upbow b'8^\markup { \tiny \bold "-1" }\downbow a'16^\markup { \tiny \bold "-1" }\downbow gis'16^\markup { \tiny \bold "-1" }\upbow | fis'8-1\downbow^\markup { \sans \bold \small "D → E7" } e'16\downbow cis'16-3\upbow b8-1\downbow a8\downbow | \break \mark \markup { \box \bold \small "3. Economy" } a,16\downbow^\markup { \sans \bold \small "A (3 por cuerda)" } b,16-1\upbow cis16-3\downbow^\markup { \tiny \italic "press" } d16\downbow e16-1\upbow fis16-3\downbow^\markup { \tiny \italic "press" } a8\downbow-> | b16-1\downbow^\markup { \sans \bold \small "E7" } cis'16-3\upbow d'16-4\downbow^\markup { \tiny \italic "press" } e'16\downbow fis'16-1\upbow gis'16-3\downbow a'8-4\upbow-> | \mark \markup { \box \bold \small "4. Híbrido P-m-a" } a,16\downbow^\markup { \sans \bold \small "A → D → E7" } e16-1_\markup { \italic \bold "m↑" } cis'16-3_\markup { \italic \bold "a↑" } a'16-4_\markup { \italic \bold "c↑>" } gis'16-3_\markup { \italic \bold "a↑" } fis'16-1_\markup { \italic \bold "a↑" } e'8_\markup { \italic \bold "a↑" } | cis'8-3\downbow^\markup { \sans \bold \small "A" } a,8\downbow <a, e cis' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 2/4
        <a,\4>16 <b,\4>16 <cis\4>16 <d\3>16 <e\3>16 <fis\3>16 <gis\3>16 <a\2>16 | <b\2>16 <cis'\2>16 <e'\1>16 <fis'\1>16 <gis'\1>16 <a'\1>16 <b'\1>16 <cis''\1>16 | <e''\1>8 <d''\1>16 <cis''\1>16 <b'\1>8 <a'\1>16 <gis'\1>16 | <fis'\1>8 <e'\1>16 <cis'\2>16 <b\2>8 <a\2>8 | <a,\4>16 <b,\4>16 <cis\4>16 <d\3>16 <e\3>16 <fis\3>16 <a\2>8 | <b\2>16 <cis'\2>16 <d'\2>16 <e'\1>16 <fis'\1>16 <gis'\1>16 <a'\1>8 | <a,\4>16 <e\3>16 <cis'\2>16 <a'\1>16 <gis'\1>16 <fis'\1>16 <e'\1>8 | <cis'\2>8 <a,\4>8 <a,\4 e\3 cis'\2 a'\1>4 | \bar "|."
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
