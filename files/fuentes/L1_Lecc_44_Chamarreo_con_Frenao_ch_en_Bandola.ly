\version "2.24.4"
#(set-global-staff-size 15.6)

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
      instrumentName = \markup { \bold \normalsize "44" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 84
        \key d \major
        \time 3/4
        d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <a, d a fis'>8\downbow^\markup { \tiny \bold "0°/90°" } <d a fis'>8\upbow <a, d a fis'>4\downbow-.->^\markup { \tiny \bold "ch" } | b,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G/B" } <b, d b g'>8\downbow^\markup { \tiny \bold "0°/90°" } <d b g'>8\upbow <b, d b g'>4\downbow-.->^\markup { \tiny \bold "ch" } | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } <a, e cis' g'>8\downbow^\markup { \tiny \bold "0°/90°" } <e cis' g'>8\upbow <a, e cis' g'>4\downbow-.->^\markup { \tiny \bold "ch" } | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <a, d a fis'>2\downbow^\markup { \tiny \bold "0°/90°" } | \break d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D7 (I7 → IV)" } <a, d c' fis'>8\downbow^\markup { \tiny \bold "0°/90°" } <d c' fis'>8\upbow <a, d c' fis'>4\downbow-.->^\markup { \tiny \bold "ch" } | b,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G/B" } <b, d b g'>8\downbow^\markup { \tiny \bold "0°/90°" } <d b g'>8\upbow <b, d b g'>4\downbow-.->^\markup { \tiny \bold "ch" } | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } <a, e cis' e'>8\downbow^\markup { \tiny \bold "0°/90°" } <e cis' e'>8\upbow <a, e cis' e'>4\downbow-.->^\markup { \tiny \bold "ch" } | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <a, d a fis'>2\downbow^\markup { \tiny \bold "0°/90°" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>4 <a,\4 d\3 a\2 fis'\1>8 <d\3 a\2 fis'\1>8 <a,\4 d\3 a\2 fis'\1>4 | <b,\4>4 <b,\4 d\3 b\2 g'\1>8 <d\3 b\2 g'\1>8 <b,\4 d\3 b\2 g'\1>4 | <a,\4>4 <a,\4 e\3 cis'\2 g'\1>8 <e\3 cis'\2 g'\1>8 <a,\4 e\3 cis'\2 g'\1>4 | <d\3>4 <a,\4 d\3 a\2 fis'\1>2 | <d\3>4 <a,\4 d\3 c'\2 fis'\1>8 <d\3 c'\2 fis'\1>8 <a,\4 d\3 c'\2 fis'\1>4 | <b,\4>4 <b,\4 d\3 b\2 g'\1>8 <d\3 b\2 g'\1>8 <b,\4 d\3 b\2 g'\1>4 | <a,\4>4 <a,\4 e\3 cis'\2 e'\1>8 <e\3 cis'\2 e'\1>8 <a,\4 e\3 cis'\2 e'\1>4 | <d\3>4 <a,\4 d\3 a\2 fis'\1>2 | \bar "|."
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
