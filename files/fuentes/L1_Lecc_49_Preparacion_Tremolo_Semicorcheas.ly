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
      instrumentName = \markup { \bold \normalsize "49" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 68
        \key d \major
        \time 2/4
        d'16-4\downbow^\markup { \sans \bold \small "D (1 mm superficial)" } d'16\upbow d'16\downbow d'16\upbow fis'16-1\downbow fis'16\upbow fis'16\downbow fis'16\upbow | g'16-2\downbow^\markup { \sans \bold \small "G" } g'16\upbow g'16\downbow g'16\upbow fis'16-1\downbow fis'16\upbow e'8\downbow | cis'16-3\downbow^\markup { \sans \bold \small "A7" } cis'16\upbow cis'16\downbow cis'16\upbow b16-1\downbow b16\upbow a8\downbow | d'4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } d4\downbow^\markup { \tiny \italic "ap." } | \break b16-1\downbow^\markup { \sans \bold \small "Bm" } b16\upbow b16\downbow b16\upbow d'16-4\downbow d'16\upbow d'16\downbow d'16\upbow | e'16\downbow^\markup { \sans \bold \small "Em (Clímax)" } e'16\upbow e'16\downbow e'16\upbow g'16-2\downbow g'16\upbow a'8-4\downbow-> | g'16-2\downbow^\markup { \sans \bold \small "A7" } g'16\upbow fis'16-1\downbow fis'16\upbow e'16\downbow e'16\upbow cis'8-3\downbow | d'4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } d4\downbow^\markup { \tiny \italic "ap." } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 2/4
        <d'\2>16 <d'\2>16 <d'\2>16 <d'\2>16 <fis'\1>16 <fis'\1>16 <fis'\1>16 <fis'\1>16 | <g'\1>16 <g'\1>16 <g'\1>16 <g'\1>16 <fis'\1>16 <fis'\1>16 <e'\1>8 | <cis'\2>16 <cis'\2>16 <cis'\2>16 <cis'\2>16 <b\2>16 <b\2>16 <a\2>8 | <d'\2>4 <d\3>4 | <b\2>16 <b\2>16 <b\2>16 <b\2>16 <d'\2>16 <d'\2>16 <d'\2>16 <d'\2>16 | <e'\1>16 <e'\1>16 <e'\1>16 <e'\1>16 <g'\1>16 <g'\1>16 <a'\1>8 | <g'\1>16 <g'\1>16 <fis'\1>16 <fis'\1>16 <e'\1>16 <e'\1>16 <cis'\2>8 | <d'\2>4 <d\3>4 | \bar "|."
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
