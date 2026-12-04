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
      instrumentName = \markup { \bold \normalsize "G.10" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 82
        \key d \minor
        \time 3/4
        d8\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "Dm" } <a f'>8_\markup { \tiny \italic \bold "a+c↑" } a,8\downbow_\markup { \tiny \italic "P.M." } <a f'>8_\markup { \tiny \italic \bold "a+c↑" } f8-3\downbow_\markup { \tiny \italic "P.M." } <a f'>8_\markup { \tiny \italic \bold "a+c↑" } | bes,8-1\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "Gm" } <bes g'>8_\markup { \tiny \italic \bold "a+c↑" } d8\downbow_\markup { \tiny \italic "P.M." } <bes g'>8_\markup { \tiny \italic \bold "a+c↑" } g8-4\downbow_\markup { \tiny \italic "P.M." } <bes g'>8_\markup { \tiny \italic \bold "a+c↑" } | a,8\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "A7" } <cis' e'>8_\markup { \tiny \italic \bold "a+c↑" } cis8-4\downbow_\markup { \tiny \italic "P.M." } <cis' e'>8_\markup { \tiny \italic \bold "a+c↑" } e8-2\downbow_\markup { \tiny \italic "P.M." } <cis' e'>8_\markup { \tiny \italic \bold "a+c↑" } | d4\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "Dm" } <d d a f'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>8 <a\2 f'\1>8 <a,\4>8 <a\2 f'\1>8 <f\3>8 <a\2 f'\1>8 | <bes,\4>8 <bes\2 g'\1>8 <d\3>8 <bes\2 g'\1>8 <g\3>8 <bes\2 g'\1>8 | <a,\4>8 <cis'\2 e'\1>8 <cis\4>8 <cis'\2 e'\1>8 <e\3>8 <cis'\2 e'\1>8 | <d\3>4 <d\4 d\3 a\2 f'\1>2 | \bar "|."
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
