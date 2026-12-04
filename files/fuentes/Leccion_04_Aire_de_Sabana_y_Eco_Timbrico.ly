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
        \tempo 4 = 90
        \key d \major
        \time 3/4
        \mark \markup { \box \bold \small "A" } d4\downbow^\markup { \box \tiny \bold "Z2 (L/7)" }^\markup { \sans \bold \small "D (Z2)" } a8\downbow cis'8-3\upbow fis'4-1\downbow | g'4-2\downbow^\markup { \sans \bold \small "G" } fis'8-1\downbow e'8\upbow d'4-4\downbow | e'4\downbow^\markup { \sans \bold \small "A7" } cis'8-3\downbow b8-1\upbow a4\downbow | d'2-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } d4\downbow | \mark \markup { \box \bold \small "Eco" } d4\downbow^\markup { \box \tiny \bold "Z4 (L/2)" }^\markup { \sans \bold \small "D (Z4 Sul tasto)" } a8\downbow cis'8-3\upbow a'4-4\downbow | g'8-2\downbow^\markup { \sans \bold \small "Em" } fis'8-1\upbow e'4\downbow b4-1\downbow | cis'4\downbow^\markup { \box \tiny \bold "Z2 (L/7)" }^\markup { \sans \bold \small "A7 (Z2 Concierto)" } e'8\downbow g'8-2\upbow fis'8-1\downbow cis'8-3\upbow | d'4-4\downbow^\markup { \sans \bold \small "D" } fis'2-1\downbow^\markup { \tiny \italic "ap. aire" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>4 <a\2>8 <cis'\2>8 <fis'\1>4 | <g'\1>4 <fis'\1>8 <e'\1>8 <d'\2>4 | <e'\1>4 <cis'\2>8 <b\2>8 <a\2>4 | <d'\2>2 <d\3>4 | <d\3>4 <a\2>8 <cis'\2>8 <a'\1>4 | <g'\1>8 <fis'\1>8 <e'\1>4 <b\2>4 | <cis'\2>4 <e'\1>8 <g'\1>8 <fis'\1>8 <cis'\2>8 | <d'\2>4 <fis'\1>2 | \bar "|."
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
