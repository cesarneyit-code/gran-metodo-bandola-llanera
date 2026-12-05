\version "2.24.4"
#(set-global-staff-size 18.2)

\paper {
  paper-width = 174\mm
  left-margin = 0\mm
  right-margin = 8\mm
  indent = 13\mm
  short-indent = 5\mm
  tagline = ##f
}

bandolaTuning = \stringTuning <a, d a e'>

\score {
  <<
    \new StaffGroup \with {
      instrumentName = \markup { \bold \small "Bandola" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 72
        \key d \major
        \time 3/4
        d4\downbow^\markup { \box \tiny \bold "Z1 (L/10)" }^\markup { \sans \bold \small "D (Z1: Puente bravo)" } a8\downbow fis'8-1\upbow a4\downbow | d4\downbow^\markup { \box \tiny \bold "Z2 (L/7)" }^\markup { \sans \bold \small "D (Z2: Concierto lleno)" } a8\downbow fis'8-1\upbow a4\downbow | d4\downbow^\markup { \box \tiny \bold "Z3 (L/5)" }^\markup { \sans \bold \small "D (Z3: Sobre boca)" } a8\downbow fis'8-1\upbow a4\downbow | d4\downbow^\markup { \box \tiny \bold "Z4 (L/2)" }^\markup { \sans \bold \small "D (Z4: Sul tasto L/2)" } a8\downbow fis'8-1\upbow d4\downbow^\markup { \box \tiny \bold "Z2 (L/7)" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>4 <a\2>8 <fis'\1>8 <a\2>4 | <d\3>4 <a\2>8 <fis'\1>8 <a\2>4 | <d\3>4 <a\2>8 <fis'\1>8 <a\2>4 | <d\3>4 <a\2>8 <fis'\1>8 <d\3>4 | \bar "|."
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
