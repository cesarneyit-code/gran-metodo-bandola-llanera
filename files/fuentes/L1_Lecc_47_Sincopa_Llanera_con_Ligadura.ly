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
        r8^\markup { \column { \sans \bold \small "D (No pulses la 2ª ligada)" \vspace #0.15 \tiny \italic "(∏)" } } a8\upbow~ a8 d'8-4\upbow fis'4-1\downbow | r8^\markup { \column { \sans \bold \small "Bm" \vspace #0.15 \tiny \italic "(∏)" } } fis'8-1\upbow~ fis'8-1 e'8\upbow b4-1\downbow | e8-1\downbow^\markup { \sans \bold \small "Em → A7" } b8-2\upbow~ b8-2 cis'8-3\upbow a4\downbow | d'2-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } d4\downbow^\markup { \tiny \italic "ap." } | \break r8^\markup { \column { \sans \bold \small "G (Clímax sincopado)" \vspace #0.15 \tiny \italic "(∏)" } } g'8-2\upbow~ g'8-2 a'8-4\upbow g'4-2\downbow | r8^\markup { \column { \sans \bold \small "D" \vspace #0.15 \tiny \italic "(∏)" } } fis'8-1\upbow~ fis'8-1 e'8\upbow d'4-4\downbow | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } cis'8-3\downbow b8-1\upbow a4\downbow | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <a, d a fis'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        s8 <a\2>8~ <a\2>8 <d'\2>8 <fis'\1>4 | s8 <fis'\1>8~ <fis'\1>8 <e'\1>8 <b\2>4 | <e\3>8 <b\2>8~ <b\2>8 <cis'\2>8 <a\2>4 | <d'\2>2 <d\3>4 | s8 <g'\1>8~ <g'\1>8 <a'\1>8 <g'\1>4 | s8 <fis'\1>8~ <fis'\1>8 <e'\1>8 <d'\2>4 | <a,\4>4 <cis'\2>8 <b\2>8 <a\2>4 | <d\3>4 <a,\4 d\3 a\2 fis'\1>2 | \bar "|."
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
