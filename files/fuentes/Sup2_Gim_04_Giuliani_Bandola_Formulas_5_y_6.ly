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
        d4-4\downbow^\markup { \sans \bold \small "Fórm. 5 (Vals): D" } <d a fis'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } <d a fis'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | b,4-1\downbow^\markup { \sans \bold \small "G/B" } <d b g'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } <d b g'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | a,4\downbow^\markup { \sans \bold \small "A7" } <e cis' g'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } <e cis' g'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | <d d a fis'>2._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "D (Plaqué)" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\4>4 <d\3 a\2 fis'\1>4 <d\3 a\2 fis'\1>4 | <b,\4>4 <d\3 b\2 g'\1>4 <d\3 b\2 g'\1>4 | <a,\4>4 <e\3 cis'\2 g'\1>4 <e\3 cis'\2 g'\1>4 | <d\4 d\3 a\2 fis'\1>2. | \bar "|."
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
