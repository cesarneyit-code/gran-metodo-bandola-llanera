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
      instrumentName = \markup { \bold \normalsize "G.5" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 80
        \key d \major
        \time 4/4
        a,8\downbow^\markup { \sans \bold \small "4ª ↔ 2ª (ascenso)" } a8\upbow b,8-1\downbow b8-2\upbow cis8-2\downbow cis'8-3\upbow d8-3\downbow d'8-4\upbow | cis8-2\downbow^\markup { \sans \bold \small "4ª ↔ 2ª (descenso)" } cis'8-3\upbow b,8-1\downbow b8-2\upbow a,4\downbow a4\upbow | d8\downbow^\markup { \sans \bold \small "3ª ↔ 1ª (ascenso)" } e'8\upbow e8-1\downbow fis'8-2\upbow fis8-3\downbow g'8-2\upbow g8-3\downbow a'8-4\upbow | fis8-3\downbow^\markup { \sans \bold \small "3ª ↔ 1ª (descenso)" } g'8-2\upbow e8-1\downbow fis'8-2\upbow d4\downbow e'4\upbow | \break d8\downbow^\markup { \sans \bold \small "Salto triple 4ª ↔ 1ª: D" } fis'8-1\upbow a,8\downbow fis'8-1\upbow fis8-3\downbow a'8-4\upbow d4\downbow | b,8-1\downbow^\markup { \sans \bold \small "G/B" } g'8-3\upbow d8\downbow g'8-3\upbow b,8-1\downbow b8-2\upbow d4\downbow | a,8\downbow^\markup { \sans \bold \small "A7" } g'8-2\upbow e8-1\downbow e'8\upbow a,8\downbow cis'8-3\upbow cis4-3\downbow^\markup { \tiny \italic "ap." } | d4\downbow^\markup { \sans \bold \small "D" } fis'4-1\upbow d'2-4\downbow^\markup { \tiny \italic "ap." } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 4/4
        <a,\4>8 <a\2>8 <b,\4>8 <b\2>8 <cis\4>8 <cis'\2>8 <d\4>8 <d'\2>8 | <cis\4>8 <cis'\2>8 <b,\4>8 <b\2>8 <a,\4>4 <a\2>4 | <d\3>8 <e'\1>8 <e\3>8 <fis'\1>8 <fis\3>8 <g'\1>8 <g\3>8 <a'\1>8 | <fis\3>8 <g'\1>8 <e\3>8 <fis'\1>8 <d\3>4 <e'\1>4 | <d\3>8 <fis'\1>8 <a,\4>8 <fis'\1>8 <fis\3>8 <a'\1>8 <d\3>4 | <b,\4>8 <g'\1>8 <d\3>8 <g'\1>8 <b,\4>8 <b\2>8 <d\3>4 | <a,\4>8 <g'\1>8 <e\3>8 <e'\1>8 <a,\4>8 <cis'\2>8 <cis\4>4 | <d\3>4 <fis'\1>4 <d'\2>2 | \bar "|."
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
