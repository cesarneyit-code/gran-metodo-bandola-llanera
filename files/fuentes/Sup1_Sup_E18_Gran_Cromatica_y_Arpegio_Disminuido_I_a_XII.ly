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
      instrumentName = \markup { \bold \normalsize "E.18" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 74
        \key d \minor
        \time 2/4
        a,16\downbow^\markup { \sans \bold \small "Cromática ↗" } bes,16-1\upbow b,16-2\downbow c16-3\upbow cis16-4\downbow d16\upbow ees16-1\downbow e16-2\upbow | f16-3\downbow^\markup { \sans \bold \small "(3ª y 2ª)" } fis16-4\upbow g16^\markup { \tiny \bold "-1" }\downbow gis16-2\upbow a16\downbow bes16-1\upbow b16-2\downbow c'16-3\upbow | cis'16-4\downbow^\markup { \sans \bold \small "(2ª y 1ª → XII)" } d'16^\markup { \tiny \bold "-1" }\upbow ees'16-2\downbow e'16\upbow f'16-1\downbow fis'16-2\upbow g'16-3\downbow gis'16-4\upbow | a'16^\markup { \tiny \bold "-1" }\downbow^\markup { \sans \bold \small "(Pos. V → IX)" } bes'16-2\upbow b'16-3\downbow c''16-4\upbow cis''16^\markup { \tiny \bold "-1" }\downbow d''16-2\upbow ees''16-3\downbow e''16-4\upbow-> | \break <bes, e cis' g'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Edim7 → Gdim7" } <cis g e' bes'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | <e bes g' cis''>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Bbdim7 → C#dim7" } e''8-4\downbow-> cis''8-1\upbow | bes'16-2\downbow^\markup { \sans \bold \small "A7" } a'16-1\upbow g'16^\markup { \tiny \bold "-2" }\downbow e'16\upbow cis'8-3\downbow a,8\downbow^\markup { \tiny \italic "ap." } | d8\downbow^\markup { \sans \bold \small "Dm" } d'8-4_\markup { \italic \bold "m↑" } <d a f'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 2/4
        <a,\4>16 <bes,\4>16 <b,\4>16 <c\4>16 <cis\4>16 <d\3>16 <ees\3>16 <e\3>16 | <f\3>16 <fis\3>16 <g\3>16 <gis\3>16 <a\2>16 <bes\2>16 <b\2>16 <c'\2>16 | <cis'\2>16 <d'\2>16 <ees'\2>16 <e'\1>16 <f'\1>16 <fis'\1>16 <g'\1>16 <gis'\1>16 | <a'\1>16 <bes'\1>16 <b'\1>16 <c''\1>16 <cis''\1>16 <d''\1>16 <ees''\1>16 <e''\1>16 | <bes,\4 e\3 cis'\2 g'\1>4 <cis\4 g\3 e'\2 bes'\1>4 | <e\4 bes\3 g'\2 cis''\1>4 <e''\1>8 <cis''\1>8 | <bes'\1>16 <a'\1>16 <g'\1>16 <e'\1>16 <cis'\2>8 <a,\4>8 | <d\3>8 <d'\2>8 <d\3 a\2 f'\1>4 | \bar "|."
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
