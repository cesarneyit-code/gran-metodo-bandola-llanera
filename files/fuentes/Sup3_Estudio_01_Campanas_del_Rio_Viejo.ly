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
      instrumentName = \markup { \bold \normalsize "Est. I" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 88
        \key d \major
        \time 3/4
        \mark \markup { \box \bold \small "A" } d4\downbow^\markup { \box \tiny \bold "Z2" }^\markup { \sans \bold \small "D (Z2)" } cis'8-3\downbow a8\upbow fis'4-1\downbow | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G/D" } b8-1\downbow e'8\upbow g'4-2\downbow | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7/D" } cis'8-3\downbow e'8\upbow a'4-4\downbow | fis'2-1\downbow^\markup { \tiny \italic "ap. aire" }^\markup { \sans \bold \small "D" } a4\downbow | \mark \markup { \box \bold \small "Eco" } b,4-1\downbow^\markup { \box \tiny \bold "Z4 (Eco)" }^\markup { \sans \bold \small "Bm (Z4)" } b8-2\downbow e'8\upbow fis'4-3\downbow | e4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em" } b8-2\downbow e'8\upbow g'4-3\downbow | a,4\downbow^\markup { \box \tiny \bold "Z2" }^\markup { \sans \bold \small "A7 (Z2)" } cis'8-3\downbow b8-1\upbow a4\downbow | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <d d a fis'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>4 <cis'\2>8 <a\2>8 <fis'\1>4 | <d\3>4 <b\2>8 <e'\1>8 <g'\1>4 | <d\3>4 <cis'\2>8 <e'\1>8 <a'\1>4 | <fis'\1>2 <a\2>4 | <b,\4>4 <b\2>8 <e'\1>8 <fis'\1>4 | <e\3>4 <b\2>8 <e'\1>8 <g'\1>4 | <a,\4>4 <cis'\2>8 <b\2>8 <a\2>4 | <d\3>4 <d\4 d\3 a\2 fis'\1>2 | \bar "|."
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
