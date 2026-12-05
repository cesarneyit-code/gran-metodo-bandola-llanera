\version "2.24.4"
#(set-global-staff-size 16.2)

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
      instrumentName = \markup { \bold \normalsize "Est. I" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 86
        \key d \major
        \time 3/4
        \mark \markup { \box \bold \small "A" } d8\downbow^\markup { \box \tiny \bold "Z2" }^\markup { \sans \bold \small "D (Z2)" } a4\upbow-> cis'8-3\downbow fis'4-1\upbow | d8\downbow^\markup { \sans \bold \small "G/D" } b4-1\upbow-> e'8\downbow g'4-2\upbow | d8\downbow^\markup { \sans \bold \small "A7/D (Clímax)" } cis'4-3\upbow-> e'8\downbow a'4-4\upbow-> | g'8-2\downbow^\markup { \sans \bold \small "D" } fis'8-1\upbow e'4\downbow a4\downbow | \break \mark \markup { \box \bold \small "Eco" } b,8-1\downbow^\markup { \box \tiny \bold "Z4 (Eco)" }^\markup { \sans \bold \small "Bm (Z4)" } a4\upbow-> b8-1\downbow fis'4-2\upbow | e8-1\downbow^\markup { \sans \bold \small "Em" } b4-2\upbow-> e'8\downbow g'4-2\upbow | a,8\downbow^\markup { \box \tiny \bold "Z2" }^\markup { \sans \bold \small "A7 (Z2)" } cis'4-3\upbow-> b8-1\downbow a4\upbow | d4\downbow->^\markup { \sans \bold \small "D (campanas)" } a4\downbow fis'4-1\downbow-> | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>8 <a\2>4 <cis'\2>8 <fis'\1>4 | <d\3>8 <b\2>4 <e'\1>8 <g'\1>4 | <d\3>8 <cis'\2>4 <e'\1>8 <a'\1>4 | <g'\1>8 <fis'\1>8 <e'\1>4 <a\2>4 | <b,\4>8 <a\2>4 <b\2>8 <fis'\1>4 | <e\3>8 <b\2>4 <e'\1>8 <g'\1>4 | <a,\4>8 <cis'\2>4 <b\2>8 <a\2>4 | <d\3>4 <a\2>4 <fis'\1>4 | \bar "|."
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
