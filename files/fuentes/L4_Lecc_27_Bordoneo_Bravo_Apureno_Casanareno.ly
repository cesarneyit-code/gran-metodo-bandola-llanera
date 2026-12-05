\version "2.24.4"
#(set-global-staff-size 16.0)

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
      instrumentName = \markup { \bold \normalsize "27" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 82
        \key d \minor
        \time 3/4
        d4\downbow^\markup { \sans \bold \small "Dm" } d8-4\downbow c8-2\upbow d4\downbow^\markup { \tiny \italic "ap." } | g4-4\downbow^\markup { \sans \bold \small "Gm" } f8-2\downbow e8-1\upbow d4-4\downbow^\markup { \tiny \italic "ap." } | a,8\downbow^\markup { \sans \bold \small "A7 (Cromático)" } bes,8-1\upbow b,8-2\downbow cis8-4\upbow e4-1\downbow^\markup { \tiny \italic "ap." } | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } d'4-4_\markup { \italic \bold "m↑>" } d4\downbow^\markup { \tiny \italic "ap." } | \break c8-3\downbow^\markup { \sans \bold \small "C → Bb" } e8-2\upbow c8-3\downbow bes,8-1\upbow d4\downbow^\markup { \tiny \italic "ap." } | a,8\downbow^\markup { \sans \bold \small "A7" } cis8-3\upbow e8-1\downbow g8-4\upbow a,4\downbow^\markup { \tiny \italic "ap." } | d8-4\downbow^\markup { \sans \bold \small "Gm → A7" } c8-2\upbow bes,8-1\downbow a,8\upbow cis4-3\downbow^\markup { \tiny \italic "ap." } | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } <d a f' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>4 <d\4>8 <c\4>8 <d\3>4 | <g\3>4 <f\3>8 <e\3>8 <d\4>4 | <a,\4>8 <bes,\4>8 <b,\4>8 <cis\4>8 <e\3>4 | <d\3>4 <d'\2>4 <d\3>4 | <c\4>8 <e\3>8 <c\4>8 <bes,\4>8 <d\3>4 | <a,\4>8 <cis\4>8 <e\3>8 <g\3>8 <a,\4>4 | <d\4>8 <c\4>8 <bes,\4>8 <a,\4>8 <cis\4>4 | <d\3>4 <d\4 a\3 f'\2 a'\1>2 | \bar "|."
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
