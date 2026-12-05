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
      instrumentName = \markup { \bold \normalsize "E.15" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 76
        \key d \major
        \time 6/8
        \mark \markup { \box \bold \small "Re Mixolidio (Do♮)" } d8\downbow^\markup { \sans \bold \small "D7" } e8-1\upbow fis8-3\downbow a8\upbow b8-1\downbow c'8-2\upbow | d'8-4\downbow^\markup { \sans \bold \small "C → D7" } e'8\upbow fis'8-1\downbow g'8-2\upbow a'8-4\downbow-> c'8-2\upbow | \key d \minor \mark \markup { \box \bold \small "Re Dórico (Fa♮/Si♮)" } d8\downbow^\markup { \sans \bold \small "Dm6" } e8-1\upbow f8-2\downbow g8-4\upbow a8\downbow b8-1\upbow | c'8-2\downbow^\markup { \sans \bold \small "G7 → Dm" } d'8-4\upbow f'8-1\downbow e'8\upbow b8-1\downbow d'8-4\downbow | \break \mark \markup { \box \bold \small "La Frigio Mayorizado" } a,8\downbow^\markup { \sans \bold \small "A7(b9) (Sib + Do#)" } bes,8-1\upbow cis8-4\downbow d8\upbow e8-2\downbow f8-3\upbow | g8-4\downbow^\markup { \sans \bold \small "Gm → A7" } a8\upbow bes8-1\downbow cis'8-4\upbow e'8\downbow g'8-3\upbow-> | a'8-4\downbow->^\markup { \sans \bold \small "Bb → A7" } g'8-2\upbow f'8-1\downbow e'8\upbow cis'8-3\downbow bes8-1\upbow | d'8-4\downbow^\markup { \sans \bold \small "Dm" } d4\downbow^\markup { \tiny \italic "ap." } <d a f'>4._\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\3>8 <e\3>8 <fis\3>8 <a\2>8 <b\2>8 <c'\2>8 | <d'\2>8 <e'\1>8 <fis'\1>8 <g'\1>8 <a'\1>8 <c'\2>8 | <d\3>8 <e\3>8 <f\3>8 <g\3>8 <a\2>8 <b\2>8 | <c'\2>8 <d'\2>8 <f'\1>8 <e'\1>8 <b\2>8 <d'\2>8 | <a,\4>8 <bes,\4>8 <cis\4>8 <d\3>8 <e\3>8 <f\3>8 | <g\3>8 <a\2>8 <bes\2>8 <cis'\2>8 <e'\1>8 <g'\1>8 | <a'\1>8 <g'\1>8 <f'\1>8 <e'\1>8 <cis'\2>8 <bes\2>8 | <d'\2>8 <d\3>4 <d\3 a\2 f'\1>4. | \bar "|."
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
