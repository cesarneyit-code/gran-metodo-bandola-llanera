\version "2.24.4"
#(set-global-staff-size 15.6)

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
      instrumentName = \markup { \bold \normalsize "23" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 84
        \key d \minor
        \time 3/4
        d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm (Baixaria 7C)" } a,8\downbow bes,8-1\upbow c8-2\downbow d8-4\upbow | d8-4\downbow^\markup { \sans \bold \small "Gm" } g8-4\upbow f8-2\downbow d8\upbow g4-4\downbow^\markup { \tiny \italic "ap." } | a,8\downbow^\markup { \sans \bold \small "A7" } bes,8-1\upbow cis8-4\downbow e8-1\upbow g4-4\downbow^\markup { \tiny \italic "ap." } | d4\downbow^\markup { \sans \bold \small "Dm" } <d a>8\upbow-.->^\markup { \tiny \bold "ch" } d4.-4\downbow^\markup { \tiny \italic "ap." } | \break d8\downbow^\markup { \sans \bold \small "D7" } d8-4\upbow fis4-3\downbow^\markup { \tiny \italic "ap." } d4\downbow^\markup { \tiny \italic "ap." } | g8-4\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "Gm" } f8-2\upbow d8-4\downbow_\markup { \tiny \italic "P.M." } bes,8-1\upbow d4-4\downbow^\markup { \tiny \italic "ap." } | c8-2\downbow^\markup { \sans \bold \small "C7 → F" } e8-1\upbow f4-2\downbow^\markup { \tiny \italic "ap." } c4-2\downbow^\markup { \tiny \italic "ap." } | bes,4-1\downbow^\markup { \sans \bold \small "Bb → A7" } a,8\downbow cis8-3\upbow a,4\downbow^\markup { \tiny \italic "ap." } | \break d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } d4-4\downbow^\markup { \tiny \italic "ap." } f4-2\downbow^\markup { \tiny \italic "ap." } | g4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Gm → Bb" } f4-2\downbow^\markup { \tiny \italic "ap." } bes,4-1\downbow^\markup { \tiny \italic "ap." } | a,8\downbow^\markup { \sans \bold \small "A7" } b,8-1\upbow cis8-3\downbow e8-1\upbow a,4\downbow^\markup { \tiny \italic "ap." } | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm → D" } <d fis d'>2_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>4 <a,\4>8 <bes,\4>8 <c\4>8 <d\4>8 | <d\4>8 <g\3>8 <f\3>8 <d\3>8 <g\3>4 | <a,\4>8 <bes,\4>8 <cis\4>8 <e\3>8 <g\3>4 | <d\3>4 <d\3 a\2>8 <d\4>4. | <d\3>8 <d\4>8 <fis\3>4 <d\3>4 | <g\3>8 <f\3>8 <d\4>8 <bes,\4>8 <d\4>4 | <c\4>8 <e\3>8 <f\3>4 <c\4>4 | <bes,\4>4 <a,\4>8 <cis\4>8 <a,\4>4 | <d\3>4 <d\4>4 <f\3>4 | <g\3>4 <f\3>4 <bes,\4>4 | <a,\4>8 <b,\4>8 <cis\4>8 <e\3>8 <a,\4>4 | <d\3>4 <d\4 fis\3 d'\2>2 | \bar "|."
      }
    >>
    
  >>
  \layout {
    \context {
      \Voice
      \override TupletBracket.direction = #DOWN
    }
    \context {
      \TabStaff
      \revert TimeSignature.stencil
    }
    \context {
      \TabVoice
      \override TextScript.stencil = #ly:text-interface::print
      \override TextScript.direction = #UP
      \override TextScript.staff-padding = #0.9
    }
  }
}
