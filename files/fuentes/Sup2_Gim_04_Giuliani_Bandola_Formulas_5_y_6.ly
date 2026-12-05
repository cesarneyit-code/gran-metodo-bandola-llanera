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
      instrumentName = \markup { \bold \normalsize "G.4" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 80
        \key d \major
        \time 3/4
        d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Fórm. 5: D" } <fis c' fis'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } <fis c' fis'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | b,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G/B" } <d b g'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } <d b g'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } <e cis' g'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } <e cis' g'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <a, d a fis'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \break b,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Fórm. 6 (2 bajos): Bm" } fis4-3\downbow <fis b fis'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | e4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em" } g4-4\downbow <e b e'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } cis4-3\downbow^\markup { \tiny \italic "ap." } <e cis' e'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <a, d a fis'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>4 <fis\3 c'\2 fis'\1>4 <fis\3 c'\2 fis'\1>4 | <b,\4>4 <d\3 b\2 g'\1>4 <d\3 b\2 g'\1>4 | <a,\4>4 <e\3 cis'\2 g'\1>4 <e\3 cis'\2 g'\1>4 | <d\3>4 <a,\4 d\3 a\2 fis'\1>2 | <b,\4>4 <fis\3>4 <fis\3 b\2 fis'\1>4 | <e\3>4 <g\3>4 <e\3 b\2 e'\1>4 | <a,\4>4 <cis\4>4 <e\3 cis'\2 e'\1>4 | <d\3>4 <a,\4 d\3 a\2 fis'\1>2 | \bar "|."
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
