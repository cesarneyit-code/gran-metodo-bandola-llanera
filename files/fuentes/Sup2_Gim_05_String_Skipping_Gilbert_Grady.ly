\version "2.24.4"
#(set-global-staff-size 17.8)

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
        a,8\downbow^\markup { \sans \bold \small "4ª ↔ 2ª" } a8\upbow b,8-1\downbow b8-1\upbow cis8-3\downbow cis'8-3\upbow d8-4\downbow d'8-4\upbow | d8\downbow^\markup { \sans \bold \small "3ª ↔ 1ª" } e'8\upbow e8-1\downbow fis'8-1\upbow fis8-3\downbow g'8-2\upbow g8-4\downbow a'8-4\upbow | a,8\downbow^\markup { \sans \bold \small "4ª ↔ 1ª extremo" } fis'8-1\upbow cis8-3\downbow e'8\upbow d4\downbow d'4-4\downbow^\markup { \tiny \italic "ap." } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 4/4
        <a,\4>8 <a\2>8 <b,\4>8 <b\2>8 <cis\4>8 <cis'\2>8 <d\4>8 <d'\2>8 | <d\3>8 <e'\1>8 <e\3>8 <fis'\1>8 <fis\3>8 <g'\1>8 <g\3>8 <a'\1>8 | <a,\4>8 <fis'\1>8 <cis\4>8 <e'\1>8 <d\3>4 <d'\2>4 | \bar "|."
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
