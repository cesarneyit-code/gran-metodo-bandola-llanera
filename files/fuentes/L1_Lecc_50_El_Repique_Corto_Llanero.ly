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
      instrumentName = \markup { \bold \normalsize "50" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 78
        \key d \major
        \time 3/4
        d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D (Repique en t.3)" } a4\downbow d'16-4\downbow d'16\upbow d'8\downbow | g'4-2\downbow->^\markup { \sans \bold \small "G" } fis'4-1\downbow e'16\downbow e'16\upbow e'8\downbow | cis'4-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } b4-1\downbow a16\downbow a16\upbow cis'8-3\downbow | d'2-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } d4\downbow^\markup { \tiny \italic "ap." } | \break a4\downbow^\markup { \sans \bold \small "D (Clímax)" } fis'16-1\downbow fis'16\upbow fis'8\downbow a'4-4\downbow-> | e4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em" } b8-2\downbow e'8\upbow g'16-3\downbow g'16\upbow g'8\downbow | fis'4-1\downbow^\markup { \sans \bold \small "A7" } e'4\downbow cis'16-3\downbow cis'16\upbow cis'8\downbow | d'4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <a, d a fis'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>4 <a\2>4 <d'\2>16 <d'\2>16 <d'\2>8 | <g'\1>4 <fis'\1>4 <e'\1>16 <e'\1>16 <e'\1>8 | <cis'\2>4 <b\2>4 <a\2>16 <a\2>16 <cis'\2>8 | <d'\2>2 <d\3>4 | <a\2>4 <fis'\1>16 <fis'\1>16 <fis'\1>8 <a'\1>4 | <e\3>4 <b\2>8 <e'\1>8 <g'\1>16 <g'\1>16 <g'\1>8 | <fis'\1>4 <e'\1>4 <cis'\2>16 <cis'\2>16 <cis'\2>8 | <d'\2>4 <a,\4 d\3 a\2 fis'\1>2 | \bar "|."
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
