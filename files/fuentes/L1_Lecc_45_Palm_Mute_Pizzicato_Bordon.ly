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
      instrumentName = \markup { \bold \normalsize "45" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 86
        \key d \minor
        \time 3/4
        d8\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "Dm (P.M. junto al puente)" } a,8\upbow d8\downbow_\markup { \tiny \italic "P.M." } f8-3\upbow e8-2\downbow_\markup { \tiny \italic "P.M." } d8\upbow | bes,8-1\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "Gm" } d8\upbow g8-4\downbow_\markup { \tiny \italic "P.M." } f8-3\upbow d4\downbow_\markup { \tiny \italic "P.M." } | a,8\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "A7 (Abre sin P.M. en c.4)" } bes,8-1\upbow cis8-4\downbow_\markup { \tiny \italic "P.M." } e8-2\upbow a4\downbow | d'4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm (Abierto)" } <d d a f'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>8 <a,\4>8 <d\3>8 <f\3>8 <e\3>8 <d\3>8 | <bes,\4>8 <d\3>8 <g\3>8 <f\3>8 <d\3>4 | <a,\4>8 <bes,\4>8 <cis\4>8 <e\3>8 <a\2>4 | <d'\2>4 <d\4 d\3 a\2 f'\1>2 | \bar "|."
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
