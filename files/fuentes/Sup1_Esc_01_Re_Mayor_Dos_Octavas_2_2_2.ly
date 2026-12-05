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
      instrumentName = \markup { \bold \normalsize "E.1" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 88
        \key d \major
        \time 3/4
        a,8\downbow^\markup { \sans \bold \small "Ascenso (∏ ∨)" } b,8-1\upbow cis8-3\downbow d8\upbow e8-1\downbow fis8-3\upbow | g8-4\downbow a8\upbow b8-1\downbow cis'8-3\upbow d'8-4\downbow e'8\upbow | fis'8-1\downbow^\markup { \sans \bold \small "Cumbre y descenso" } g'8-2\upbow a'4-4\downbow g'8-2\downbow fis'8-1\upbow | e'8\downbow d'8-4\upbow cis'8-3\downbow b8-1\upbow a8\downbow g8-4\upbow | \break fis8-3\downbow^\markup { \sans \bold \small "Vuelta a 4ª" } e8-1\upbow d8\downbow cis8-3\upbow b,8-1\downbow a,8\upbow | d8\downbow^\markup { \sans \bold \small "Terceras diatónicas" } fis8-3\upbow e8-1\downbow g8-4\upbow fis8-3\downbow a8\upbow | b8-1\downbow d'8-4\upbow cis'8-3\downbow b8-1\upbow a8\downbow cis8-3\upbow | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Cadencia" } d'2-4\downbow^\markup { \tiny \italic "ap." } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <a,\4>8 <b,\4>8 <cis\4>8 <d\3>8 <e\3>8 <fis\3>8 | <g\3>8 <a\2>8 <b\2>8 <cis'\2>8 <d'\2>8 <e'\1>8 | <fis'\1>8 <g'\1>8 <a'\1>4 <g'\1>8 <fis'\1>8 | <e'\1>8 <d'\2>8 <cis'\2>8 <b\2>8 <a\2>8 <g\3>8 | <fis\3>8 <e\3>8 <d\3>8 <cis\4>8 <b,\4>8 <a,\4>8 | <d\3>8 <fis\3>8 <e\3>8 <g\3>8 <fis\3>8 <a\2>8 | <b\2>8 <d'\2>8 <cis'\2>8 <b\2>8 <a\2>8 <cis\4>8 | <d\3>4 <d'\2>2 | \bar "|."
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
