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
      instrumentName = \markup { \bold \normalsize "47" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 88
        \key d \major
        \time 3/4
        r8^\markup { \tiny \italic "(∏)" }^\markup { \sans \bold \small "D (No pulses la 2ª nota ligada)" } a8\upbow~ a8 d'8-4\upbow fis'4-1\downbow | r8^\markup { \tiny \italic "(∏)" }^\markup { \sans \bold \small "Bm" } fis'8-1\upbow~ fis'8-1 e'8\upbow b4-1\downbow | e8-1\downbow^\markup { \sans \bold \small "Em → A7" } b8-1\upbow~ b8-1 cis'8-3\upbow a4\downbow | d'4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <d d a fis'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        s8 <a\2>8~ <a\2>8 <d'\2>8 <fis'\1>4 | s8 <fis'\1>8~ <fis'\1>8 <e'\1>8 <b\2>4 | <e\3>8 <b\2>8~ <b\2>8 <cis'\2>8 <a\2>4 | <d'\2>4 <d\4 d\3 a\2 fis'\1>2 | \bar "|."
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
