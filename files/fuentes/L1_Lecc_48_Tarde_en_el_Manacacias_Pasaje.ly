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
      instrumentName = \markup { \bold \normalsize "48" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 88
        \key d \major
        \time 3/4
        r8^\markup { \column { \sans \bold \small "D" \vspace #0.15 \tiny \italic "(∏)" } } a8\upbow~ a8 cis'8-3\upbow d'4-4\downbow | b,4-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "B7" } <dis a fis'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } fis'4-3\downbow | r8^\markup { \column { \sans \bold \small "Em" \vspace #0.15 \tiny \italic "(∏)" } } g'8-2\upbow~ g'8-2 fis'8-1\upbow e'4\downbow | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } cis'8-3\downbow(^\markup { \tiny \bold "P.O." } b8)-1 a4\downbow | \break b,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bm (½CII)" } <fis b fis'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } a'4-4\downbow-> | <b g'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" }^\markup { \sans \bold \small "G" } <a fis'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } g4-4\downbow | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7 (Baixaria)" } b,4-1\downbow cis4-3\downbow | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <a, d a fis'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        s8 <a\2>8~ <a\2>8 <cis'\2>8 <d'\2>4 | <b,\4>4 <dis\3 a\2 fis'\1>4 <fis'\1>4 | s8 <g'\1>8~ <g'\1>8 <fis'\1>8 <e'\1>4 | <a,\4>4 <cis'\2>8( <b\2>8) <a\2>4 | <b,\4>4 <fis\3 b\2 fis'\1>4 <a'\1>4 | <b\2 g'\1>4 <a\2 fis'\1>4 <g\3>4 | <a,\4>4 <b,\4>4 <cis\4>4 | <d\3>4 <a,\4 d\3 a\2 fis'\1>2 | \bar "|."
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
