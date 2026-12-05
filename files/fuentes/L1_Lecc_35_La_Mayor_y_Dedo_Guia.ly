\version "2.24.4"
#(set-global-staff-size 15.8)

\paper {
  paper-width = 175\mm
  left-margin = 0\mm
  right-margin = 8\mm
  indent = 11\mm
  short-indent = 4\mm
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
        \tempo 4 = 78
        \key a \major
        \time 4/4
        a,8\downbow^\markup { \sans \bold \small "A (Pos. II→IV)" } b,8-1\upbow cis8-3\downbow d8\upbow e8-1\downbow fis8^\markup { \tiny \bold "-1" }\upbow gis8-3\downbow a8\upbow | b8-1\downbow^\markup { \sans \bold \small "E7" } cis'8-3\upbow e'8\downbow fis'8-1\upbow gis'4-3\downbow-> fis'8-1\downbow e'8\upbow | d'8-4\downbow^\markup { \sans \bold \small "D → E7 (regreso -1)" } cis'8-3\upbow b8-1\downbow a8\upbow gis8-3\downbow fis8-1\upbow e4^\markup { \tiny \bold "-1" }\downbow | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A" } e4-1\downbow cis'2-3\downbow^\markup { \tiny \italic "ap." } | \break a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A (Guía -1 en 2ª)" } a8\downbow b8-1\upbow cis'8^\markup { \tiny \bold "-1" }\downbow e'8-4\upbow a'4-2\downbow-> | gis'8-1\downbow^\markup { \sans \bold \small "D" } fis'8^\markup { \tiny \bold "-1" }\upbow e'4\downbow d'4-4\downbow b4-1\downbow | b,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "E7" } d8\downbow b8-2\upbow gis'4-4\downbow e'4\downbow | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A" } <a, e cis' e'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } a,2\downbow^\markup { \tiny \italic "ap." } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 4/4
        <a,\4>8 <b,\4>8 <cis\4>8 <d\3>8 <e\3>8 <fis\3>8 <gis\3>8 <a\2>8 | <b\2>8 <cis'\2>8 <e'\1>8 <fis'\1>8 <gis'\1>4 <fis'\1>8 <e'\1>8 | <d'\2>8 <cis'\2>8 <b\2>8 <a\2>8 <gis\3>8 <fis\3>8 <e\3>4 | <a,\4>4 <e\3>4 <cis'\2>2 | <a,\4>4 <a\2>8 <b\2>8 <cis'\2>8 <e'\2>8 <a'\1>4 | <gis'\1>8 <fis'\1>8 <e'\1>4 <d'\2>4 <b\2>4 | <b,\4>4 <d\3>8 <b\2>8 <gis'\1>4 <e'\1>4 | <a,\4>4 <a,\4 e\3 cis'\2 e'\1>4 <a,\4>2 | \bar "|."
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
