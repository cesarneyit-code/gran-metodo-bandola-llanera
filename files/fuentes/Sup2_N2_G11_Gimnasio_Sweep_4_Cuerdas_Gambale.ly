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
      instrumentName = \markup { \bold \normalsize "G.11" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 80
        \key d \major
        \time 3/4
        d8-2\downbow^\markup { \sans \bold \small "D (Pos. IV-V)" } fis8-1\downbow d'8-3\downbow a'8-4\upbow d'8-3\upbow fis8-1\upbow | d8-1\downbow^\markup { \sans \bold \small "G/D (CV)" } g8-1\downbow d'8-1\downbow b'8-3\upbow d'8-1\upbow g8-1\upbow | cis8-1\downbow^\markup { \sans \bold \small "A7 (Pos. IV)" } g8-2\downbow cis'8-1\downbow a'8-3\upbow cis'8-1\upbow g8-2\upbow | d8-2\downbow^\markup { \sans \bold \small "D" } fis8-1\downbow d'8-3\downbow a'4.-4\downbow^\markup { \tiny \italic "ap. aire" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\4>8 <fis\3>8 <d'\2>8 <a'\1>8 <d'\2>8 <fis\3>8 | <d\4>8 <g\3>8 <d'\2>8 <b'\1>8 <d'\2>8 <g\3>8 | <cis\4>8 <g\3>8 <cis'\2>8 <a'\1>8 <cis'\2>8 <g\3>8 | <d\4>8 <fis\3>8 <d'\2>8 <a'\1>4. | \bar "|."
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
