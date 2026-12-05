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
      instrumentName = \markup { \bold \normalsize "A.3" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 88
        \key d \minor
        \time 3/4
        d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "1) Dm → Gm" } e4-2\downbow fis4-4\downbow | g4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "2) Gm → C7" } f4-3\downbow e4-2\downbow | c4-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "3) C7 → F" } d4\downbow e4-2\downbow | f4-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "4) F → Bb" } d4\downbow c4-3\downbow | \break bes,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "5) Bb → Gm" } c4-3\downbow d4\downbow | g4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "6) Gm → A7" } f4-3\downbow e4-2\downbow | a,8\downbow^\markup { \sans \bold \small "Fechamento A7" } bes,8-1\upbow cis8-4\downbow d8\upbow e8-2\downbow cis8-4\upbow | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } <a, d a f'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>4 <e\3>4 <fis\3>4 | <g\3>4 <f\3>4 <e\3>4 | <c\4>4 <d\3>4 <e\3>4 | <f\3>4 <d\3>4 <c\4>4 | <bes,\4>4 <c\4>4 <d\3>4 | <g\3>4 <f\3>4 <e\3>4 | <a,\4>8 <bes,\4>8 <cis\4>8 <d\3>8 <e\3>8 <cis\4>8 | <d\3>4 <a,\4 d\3 a\2 f'\1>2 | \bar "|."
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
