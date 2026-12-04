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
      instrumentName = \markup { \bold \normalsize "A.4" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 92
        \key d \minor
        \time 3/4
        d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } <d a f'>8\upbow <d d a f'>8\downbow-.->^\markup { \tiny \bold "ch" } <d a f'>8\upbow <d d a f'>4\downbow^\markup { \tiny \bold "0°/90°" } | bes,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Gm" } <d bes g'>8\upbow <bes, d bes g'>8\downbow-.->^\markup { \tiny \bold "ch" } <d bes g'>8\upbow <bes, d bes g'>4\downbow^\markup { \tiny \bold "0°/90°" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } <e cis' g'>8\upbow <a, e cis' g'>8\downbow-.->^\markup { \tiny \bold "ch" } <e cis' g'>8\upbow <a, e cis' g'>4\downbow^\markup { \tiny \bold "0°/90°" } | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } <d d a f'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>8 <d\3 a\2 f'\1>8 <d\4 d\3 a\2 f'\1>8 <d\3 a\2 f'\1>8 <d\4 d\3 a\2 f'\1>4 | <bes,\4>8 <d\3 bes\2 g'\1>8 <bes,\4 d\3 bes\2 g'\1>8 <d\3 bes\2 g'\1>8 <bes,\4 d\3 bes\2 g'\1>4 | <a,\4>8 <e\3 cis'\2 g'\1>8 <a,\4 e\3 cis'\2 g'\1>8 <e\3 cis'\2 g'\1>8 <a,\4 e\3 cis'\2 g'\1>4 | <d\3>4 <d\4 d\3 a\2 f'\1>2 | \bar "|."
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
