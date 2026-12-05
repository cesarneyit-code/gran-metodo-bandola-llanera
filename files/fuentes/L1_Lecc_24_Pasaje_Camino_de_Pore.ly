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
      instrumentName = \markup { \bold \normalsize "24" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 96
        \key d \major
        \time 3/4
        r8^\markup { \column { \sans \bold \small "D («Yo nací...»)" \vspace #0.15 \tiny \italic "(∏)" } } a8\upbow d'8-4\downbow cis'8-3\upbow d'8-4\downbow e'8\upbow | fis'8-1\downbow^\markup { \sans \bold \small "D (síncopa)" } e'4\upbow-> d'8-4\downbow fis'4-1\upbow | e'8\downbow^\markup { \sans \bold \small "A7 («del Arauca»)" } cis'4-3\upbow-> a8\downbow cis'4-3\upbow | a4\downbow->^\markup { \sans \bold \small "A7 (hemiola)" } e4-1\downbow a,4\downbow-> | \break r8^\markup { \column { \sans \bold \small "A7 → G (clímax)" \vspace #0.15 \tiny \italic "(∏)" } } a8\upbow e'8\downbow fis'8-1\upbow g'8-2\downbow a'8-4\upbow-> | g'8-2\downbow^\markup { \sans \bold \small "G" } a'4-4\upbow-> g'8-2\downbow fis'4-1\upbow | e'8\downbow^\markup { \sans \bold \small "A7 («y del sol»)" } cis'4-3\upbow-> d'8-4\downbow cis'4-3\upbow | d'4-4\downbow->^\markup { \sans \bold \small "D (corte)" } <a, d a fis'>2\downbow^\markup { \tiny \bold "0°/90°" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        s8 <a\2>8 <d'\2>8 <cis'\2>8 <d'\2>8 <e'\1>8 | <fis'\1>8 <e'\1>4 <d'\2>8 <fis'\1>4 | <e'\1>8 <cis'\2>4 <a\2>8 <cis'\2>4 | <a\2>4 <e\3>4 <a,\4>4 | s8 <a\2>8 <e'\1>8 <fis'\1>8 <g'\1>8 <a'\1>8 | <g'\1>8 <a'\1>4 <g'\1>8 <fis'\1>4 | <e'\1>8 <cis'\2>4 <d'\2>8 <cis'\2>4 | <d'\2>4 <a,\4 d\3 a\2 fis'\1>2 | \bar "|."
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
