\version "2.24.4"
#(set-global-staff-size 17.6)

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
      instrumentName = \markup { \bold \normalsize "E.11" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 88
        \key a \major
        \time 4/4
        a,8\downbow^\markup { \sans \bold \small "A Mayor (Ascenso 2 octavas)" } b,8-1\upbow cis8-3\downbow d8\upbow e8-1\downbow fis8-3\upbow gis8^\markup { \tiny \bold "-3" }\downbow a8\upbow | b8-1\downbow cis'8-3\upbow e'8\downbow fis'8-1\upbow gis'8-3\downbow a'8-4\upbow b'8^\markup { \tiny \bold "-2" }\downbow cis''8-4\upbow | b'8-4\downbow^\markup { \sans \bold \small "Descenso limpio" } a'8-2\upbow gis'8-1\downbow fis'8^\markup { \tiny \bold "-1" }\upbow e'8\downbow cis'8-3\upbow b8-1\downbow a8\upbow | gis8-4\downbow fis8-2\upbow e8^\markup { \tiny \bold "-1" }\downbow d8\upbow cis8-3\downbow b,8-1\upbow a,4\downbow^\markup { \tiny \italic "ap." } | \break fis8-1\downbow^\markup { \sans \bold \small "F#m armónica (Mi#=Tr.1 en 1ª)" } gis8-3\upbow a8-4\downbow b8-1\upbow cis'8-3\downbow d'8-4\upbow f'8-1\downbow fis'8^\markup { \tiny \bold "-1" }\upbow | gis'8-3\downbow a'8-4\upbow gis'8-3\downbow fis'8-1\upbow f'8^\markup { \tiny \bold "-1" }\downbow fis'8-2\upbow a'4-4\downbow-> | gis'8-3\downbow^\markup { \sans \bold \small "C#7 → F#m" } fis'8-1\upbow f'8^\markup { \tiny \bold "-1" }\downbow cis'8-4\upbow b8-1\downbow gis8-4\upbow fis4-1\downbow^\markup { \tiny \italic "ap." } | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A" } b4-1\downbow <a, e cis' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 4/4
        <a,\4>8 <b,\4>8 <cis\4>8 <d\3>8 <e\3>8 <fis\3>8 <gis\3>8 <a\2>8 | <b\2>8 <cis'\2>8 <e'\1>8 <fis'\1>8 <gis'\1>8 <a'\1>8 <b'\1>8 <cis''\1>8 | <b'\1>8 <a'\1>8 <gis'\1>8 <fis'\1>8 <e'\1>8 <cis'\2>8 <b\2>8 <a\2>8 | <gis\3>8 <fis\3>8 <e\3>8 <d\3>8 <cis\4>8 <b,\4>8 <a,\4>4 | <fis\3>8 <gis\3>8 <a\3>8 <b\2>8 <cis'\2>8 <d'\2>8 <f'\1>8 <fis'\1>8 | <gis'\1>8 <a'\1>8 <gis'\1>8 <fis'\1>8 <f'\1>8 <fis'\1>8 <a'\1>4 | <gis'\1>8 <fis'\1>8 <f'\1>8 <cis'\2>8 <b\2>8 <gis\3>8 <fis\3>4 | <a,\4>4 <b\2>4 <a,\4 e\3 cis'\2 a'\1>2 | \bar "|."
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
