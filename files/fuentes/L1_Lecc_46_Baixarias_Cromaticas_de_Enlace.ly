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
        d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D (Baixaria→B7)" } cis4-3\downbow c4-2\downbow | b,4-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "B7 (Baixaria→Em)" } <dis a fis'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } dis4-1\downbow | e4-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em (Baixaria→A7)" } b,4-2\downbow bes,4-1\downbow | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7 → D" } cis4-3\downbow d4\downbow^\markup { \tiny \italic "ap." } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>4 <cis\4>4 <c\4>4 | <b,\4>4 <dis\3 a\2 fis'\1>4 <dis\3>4 | <e\3>4 <b,\4>4 <bes,\4>4 | <a,\4>4 <cis\4>4 <d\3>4 | \bar "|."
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
