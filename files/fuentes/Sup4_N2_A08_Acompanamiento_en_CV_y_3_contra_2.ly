\version "2.24.4"
#(set-global-staff-size 17.6)

\paper {
  paper-width = 175\mm
  left-margin = 0\mm
  right-margin = 8\mm
  indent = 12\mm
  short-indent = 5\mm
  tagline = ##f
}

bandolaTuning = \stringTuning <a, d a e'>

\score {
  <<
    \new StaffGroup \with {
      instrumentName = \markup { \bold \normalsize "A.8" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 96
        \key d \minor
        \time 3/4
        d8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm (CV)" } <a f' a'>8\upbow <d a f' a'>8\downbow-.->^\markup { \tiny \bold "ch" } <a f' a'>8\upbow <d a f' a'>4\downbow^\markup { \tiny \bold "0°/90°" } | d8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Gm (CV)" } <g d' bes'>8\upbow <d g d' bes'>8\downbow-.->^\markup { \tiny \bold "ch" } <g d' bes'>8\upbow <d g d' bes'>4\downbow^\markup { \tiny \bold "0°/90°" } | cis8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7 (IV)" } <g cis' a'>8\upbow <cis g cis' a'>8\downbow-.->^\markup { \tiny \bold "ch" } <g cis' a'>8\upbow <cis g cis' a'>4\downbow^\markup { \tiny \bold "0°/90°" } | d4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm (CV)" } <d a f' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\4>8 <a\3 f'\2 a'\1>8 <d\4 a\3 f'\2 a'\1>8 <a\3 f'\2 a'\1>8 <d\4 a\3 f'\2 a'\1>4 | <d\4>8 <g\3 d'\2 bes'\1>8 <d\4 g\3 d'\2 bes'\1>8 <g\3 d'\2 bes'\1>8 <d\4 g\3 d'\2 bes'\1>4 | <cis\4>8 <g\3 cis'\2 a'\1>8 <cis\4 g\3 cis'\2 a'\1>8 <g\3 cis'\2 a'\1>8 <cis\4 g\3 cis'\2 a'\1>4 | <d\4>4 <d\4 a\3 f'\2 a'\1>2 | \bar "|."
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
