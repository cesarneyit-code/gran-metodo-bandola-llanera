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
        \tempo 4 = 88
        \key d \major
        \time 3/4
        r8^\markup { \column { \sans \bold \small "D" \vspace #0.15 \tiny \italic "(∏)" } } d8\upbow a8\downbow d'8-4\upbow fis'4-1\downbow | e'4.\downbow^\markup { \sans \bold \small "Bm" } d'8-4\upbow b4-1\downbow | r8^\markup { \column { \sans \bold \small "Em" \vspace #0.15 \tiny \italic "(∏)" } } e8-1\upbow b8-2\downbow e'8\upbow g'4-3\downbow | fis'4.-1\downbow^\markup { \sans \bold \small "A7" } e'8\upbow cis'4-3\downbow^\markup { \tiny \italic "ap." } | \break r8^\markup { \column { \sans \bold \small "D (Clímax)" \vspace #0.15 \tiny \italic "(∏)" } } a8\upbow e'8\downbow fis'8-1\upbow a'4-4\downbow-> | g'4.-2\downbow^\markup { \sans \bold \small "G" } fis'8-1\upbow e'4\downbow | d'8-4\downbow^\markup { \sans \bold \small "A7" } cis'8-3\upbow b8-1\downbow a8\upbow cis4-3\downbow^\markup { \tiny \italic "ap." } | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } d'2-4\downbow^\markup { \tiny \italic "ap." } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        s8 <d\3>8 <a\2>8 <d'\2>8 <fis'\1>4 | <e'\1>4. <d'\2>8 <b\2>4 | s8 <e\3>8 <b\2>8 <e'\1>8 <g'\1>4 | <fis'\1>4. <e'\1>8 <cis'\2>4 | s8 <a\2>8 <e'\1>8 <fis'\1>8 <a'\1>4 | <g'\1>4. <fis'\1>8 <e'\1>4 | <d'\2>8 <cis'\2>8 <b\2>8 <a\2>8 <cis\4>4 | <d\3>4 <d'\2>2 | \bar "|."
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
