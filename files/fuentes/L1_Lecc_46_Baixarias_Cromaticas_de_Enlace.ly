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
      instrumentName = \markup { \bold \normalsize "46" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 84
        \key d \major
        \time 3/4
        d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D (Baixaria→B7)" } cis4-3\downbow c4-2\downbow | b,4-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "B7 (Baixaria→Em)" } <dis a fis'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } dis4-1\downbow | e4-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em (Baixaria→A7)" } d4\downbow b,4-2\downbow | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7 → D" } cis4-3\downbow d4\downbow^\markup { \tiny \italic "ap." } | \break d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D7 (Baixaria→G)" } e4-1\downbow fis4-3\downbow | g4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G" } <b g'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } fis4-3\downbow | e4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em → A7" } a,8\downbow b,8-1\upbow cis4-3\downbow^\markup { \tiny \italic "ap." } | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <a, d a fis'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>4 <cis\4>4 <c\4>4 | <b,\4>4 <dis\3 a\2 fis'\1>4 <dis\3>4 | <e\3>4 <d\3>4 <b,\4>4 | <a,\4>4 <cis\4>4 <d\3>4 | <d\3>4 <e\3>4 <fis\3>4 | <g\3>4 <b\2 g'\1>4 <fis\3>4 | <e\3>4 <a,\4>8 <b,\4>8 <cis\4>4 | <d\3>4 <a,\4 d\3 a\2 fis'\1>2 | \bar "|."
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
