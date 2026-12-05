\version "2.24.4"
#(set-global-staff-size 15.6)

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
      instrumentName = \markup { \bold \normalsize "23" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 60
        \key d \major
        \time 6/8
        d8\downbow->^\markup { \sans \bold \small "D (3+3)" } a8\upbow fis'8-1\downbow a'8-4\downbow-> fis'8-1\upbow a8\downbow | b,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G/B (2+2+2)" } <b, d b g'>4\downbow^\markup { \tiny \bold "0°/90°" } <d b g'>4\upbow | a,8\downbow->^\markup { \sans \bold \small "A7 (3+3)" } e8-1\upbow cis'8-3\downbow e'8\downbow-> cis'8-3\upbow e8-1\downbow | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D (2+2+2)" } a4\downbow d'4-4\downbow^\markup { \tiny \italic "ap." } | \break fis'8-1\downbow->^\markup { \sans \bold \small "D (3+3)" } g'8-2\upbow a'8-4\downbow g'8-2\downbow-> fis'8-1\upbow e'8\downbow | e4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em (2+2+2)" } b4-2\downbow e'4\downbow-> | cis'8-3\downbow->^\markup { \sans \bold \small "A7 (3+3)" } b8-1\upbow a8\downbow fis8-3\downbow-> e8-1\upbow cis8-3\downbow^\markup { \tiny \italic "ap." } | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D (Corte)" } <a, d a fis'>2\downbow^\markup { \tiny \bold "0°/90°" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\3>8 <a\2>8 <fis'\1>8 <a'\1>8 <fis'\1>8 <a\2>8 | <b,\4>4 <b,\4 d\3 b\2 g'\1>4 <d\3 b\2 g'\1>4 | <a,\4>8 <e\3>8 <cis'\2>8 <e'\1>8 <cis'\2>8 <e\3>8 | <d\3>4 <a\2>4 <d'\2>4 | <fis'\1>8 <g'\1>8 <a'\1>8 <g'\1>8 <fis'\1>8 <e'\1>8 | <e\3>4 <b\2>4 <e'\1>4 | <cis'\2>8 <b\2>8 <a\2>8 <fis\3>8 <e\3>8 <cis\4>8 | <d\3>4 <a,\4 d\3 a\2 fis'\1>2 | \bar "|."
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
