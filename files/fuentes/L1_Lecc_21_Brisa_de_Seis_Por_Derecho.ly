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
      instrumentName = \markup { \bold \normalsize "21" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 62
        \key d \major
        \time 6/8
        d8\downbow->^\markup { \sans \bold \small "D (llamado)" } a8\upbow fis'8-1\downbow a'8-4\downbow-> a'8\upbow a8\downbow | b,8-1\downbow->^\markup { \sans \bold \small "G/B (bajo 1-3-5)" } a8\upbow d8\downbow-> b8-1\upbow g8-4\downbow-> g'8-2\upbow | a,8\downbow->^\markup { \sans \bold \small "A7 (segundeo)" } cis'8-3\upbow e8-1\downbow-> cis'8-3\upbow e'8\downbow-> cis'8-3\upbow | a4\downbow->^\markup { \sans \bold \small "A7 (hemiola 3/4)" } fis4-3\downbow-> a,4\downbow-> | \break fis'8-1\downbow->^\markup { \sans \bold \small "D (floreo)" } g'8-2\upbow a'8-4\downbow a'8\downbow-> g'8-2\upbow fis'8-1\downbow | g'8-2\downbow->^\markup { \sans \bold \small "G (arpa)" } b8-1\upbow e'8\downbow d'8-4\downbow-> b8-1\upbow g8-4\downbow | fis8-3\downbow->^\markup { \sans \bold \small "A7 (bordoneo)" } e8-1\upbow d8\downbow cis8-3\downbow-> b,8-1\upbow a,8\downbow | d8\downbow->^\markup { \sans \bold \small "D (corte)" } a8\upbow fis8-3\downbow d'4.-4\downbow^\markup { \tiny \italic "ap." } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\3>8 <a\2>8 <fis'\1>8 <a'\1>8 <a'\1>8 <a\2>8 | <b,\4>8 <a\2>8 <d\3>8 <b\2>8 <g\3>8 <g'\1>8 | <a,\4>8 <cis'\2>8 <e\3>8 <cis'\2>8 <e'\1>8 <cis'\2>8 | <a\2>4 <fis\3>4 <a,\4>4 | <fis'\1>8 <g'\1>8 <a'\1>8 <a'\1>8 <g'\1>8 <fis'\1>8 | <g'\1>8 <b\2>8 <e'\1>8 <d'\2>8 <b\2>8 <g\3>8 | <fis\3>8 <e\3>8 <d\3>8 <cis\4>8 <b,\4>8 <a,\4>8 | <d\3>8 <a\2>8 <fis\3>8 <d'\2>4. | \bar "|."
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
