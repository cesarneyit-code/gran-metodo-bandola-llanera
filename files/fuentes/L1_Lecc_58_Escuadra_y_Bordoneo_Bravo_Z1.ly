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
      instrumentName = \markup { \bold \normalsize "58" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 94
        \key d \minor
        \time 3/4
        d4\downbow^\markup { \box \tiny \bold "Z1" }^\markup { \sans \bold \small "Dm (Z1 Bravo)" } d8\downbow^\markup { \tiny \italic "ap." } a'8-4_\markup { \italic \bold "c↑" } f4-3\downbow^\markup { \tiny \italic "ap." } | bes,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Gm" } d8\downbow g8-4\upbow f4-3\downbow^\markup { \tiny \italic "ap." } | a,8\downbow^\markup { \sans \bold \small "A7" } bes,8-1\upbow cis8-4\downbow e8-2\upbow a,4\downbow^\markup { \tiny \italic "ap." } | e8-2\downbow^\markup { \sans \bold \small "A7" } d8\upbow cis4-4\downbow^\markup { \tiny \italic "ap." } a,4\downbow^\markup { \tiny \italic "ap." } | \break d8\downbow^\markup { \sans \bold \small "Dm" } f8-3\upbow a8\downbow d'8-4\upbow f'4-1\downbow-> | bes,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bb" } d'8-4\downbow c'8-3\upbow bes4-1\downbow | a,8\downbow^\markup { \sans \bold \small "A7" } bes,8-1\upbow cis8-4\downbow d8\upbow e8-2\downbow cis8-4\upbow | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } <a, d a f'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>4 <d\3>8 <a'\1>8 <f\3>4 | <bes,\4>4 <d\3>8 <g\3>8 <f\3>4 | <a,\4>8 <bes,\4>8 <cis\4>8 <e\3>8 <a,\4>4 | <e\3>8 <d\3>8 <cis\4>4 <a,\4>4 | <d\3>8 <f\3>8 <a\2>8 <d'\2>8 <f'\1>4 | <bes,\4>4 <d'\2>8 <c'\2>8 <bes\2>4 | <a,\4>8 <bes,\4>8 <cis\4>8 <d\3>8 <e\3>8 <cis\4>8 | <d\3>4 <a,\4 d\3 a\2 f'\1>2 | \bar "|."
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
