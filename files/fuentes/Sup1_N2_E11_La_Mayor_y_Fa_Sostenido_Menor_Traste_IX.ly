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
        a,8\downbow^\markup { \sans \bold \small "A Mayor (2 octavas)" } b,8-1\upbow cis8-3\downbow d8\upbow e8-1\downbow fis8-3\upbow gis8^\markup { \tiny \bold "-3" }\downbow a8\upbow | b8-1\downbow cis'8-3\upbow e'8\downbow fis'8-1\upbow gis'8-3\downbow a'8-4\upbow b'8^\markup { \tiny \bold "-2" }\downbow cis''8-4\upbow | fis8-1\downbow^\markup { \sans \bold \small "F#m armónica (Mi#=Tr.8 en 2ª)" } gis8-3\upbow a8-4\downbow b8-1\upbow cis'8-3\downbow d'8-4\upbow f'8^\markup { \tiny \bold "-4" }\downbow fis'8-1\upbow | a'8-4\downbow gis'8-3\upbow fis'8-1\downbow e'8\upbow cis'8-3\downbow b8-1\upbow fis4-1\downbow^\markup { \tiny \italic "ap." } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 4/4
        <a,\4>8 <b,\4>8 <cis\4>8 <d\3>8 <e\3>8 <fis\3>8 <gis\3>8 <a\2>8 | <b\2>8 <cis'\2>8 <e'\1>8 <fis'\1>8 <gis'\1>8 <a'\1>8 <b'\1>8 <cis''\1>8 | <fis\3>8 <gis\3>8 <a\3>8 <b\2>8 <cis'\2>8 <d'\2>8 <f'\2>8 <fis'\1>8 | <a'\1>8 <gis'\1>8 <fis'\1>8 <e'\1>8 <cis'\2>8 <b\2>8 <fis\3>4 | \bar "|."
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
