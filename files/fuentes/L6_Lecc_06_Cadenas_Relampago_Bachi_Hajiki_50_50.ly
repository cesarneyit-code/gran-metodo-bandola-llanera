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
      instrumentName = \markup { \bold \normalsize "6" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 76
        \key d \minor
        \time 2/4
        bes'16-4\downbow(^\markup { \tiny \bold "P.O." }^\markup { \sans \bold \small "Dm" } a'16)-3 g'16-3\upbow(^\markup { \tiny \bold "P.O." } f'16)-1 a'16-4\downbow(^\markup { \tiny \bold "P.O." } g'16)-2 f'16-1\upbow(^\markup { \tiny \bold "P.O." } e'16) | d'16-4\downbow(^\markup { \tiny \bold "P.O." }^\markup { \sans \bold \small "Gm" } c'16)-2 bes16-1\upbow(^\markup { \tiny \bold "P.O." } a16) g8-4\downbow^\markup { \tiny \italic "ap." } d8\downbow | a'16-4\downbow(^\markup { \tiny \bold "P.O." }^\markup { \sans \bold \small "A7" } g'16)-2 e'16\upbow cis'16-3\downbow c'16-2\upbow(^\markup { \tiny \bold "P.O." } a16) a,8\downbow^\markup { \tiny \italic "ap." } | d8\downbow^\markup { \sans \bold \small "Dm" } d'8-4_\markup { \italic \bold "m↑" } f'4-1_\markup { \italic \bold "a↑>" } | \break c''16-4\downbow(^\markup { \tiny \bold "P.O." }^\markup { \sans \bold \small "C → Bb" } bes'16)-2 a'16-1\upbow f'16-4\downbow bes'16-4\downbow(^\markup { \tiny \bold "P.O." } a'16)-3 g'8-1\upbow | a'16-4\downbow(^\markup { \tiny \bold "P.O." }^\markup { \sans \bold \small "A7" } g'16)-2 f'16-1\upbow(^\markup { \tiny \bold "P.O." } e'16) cis'8-3\downbow a,8\downbow | d'16-4\downbow(^\markup { \tiny \bold "P.O." }^\markup { \sans \bold \small "Gm → A7" } c'16)-2 a8\upbow cis'16-3\downbow(^\markup { \tiny \bold "H" } d'16)-4 cis'8-3\upbow | d'8-4\downbow^\markup { \sans \bold \small "Dm" } d8\downbow <d a f'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 2/4
        <bes'\1>16( <a'\1>16) <g'\1>16( <f'\1>16) <a'\1>16( <g'\1>16) <f'\1>16( <e'\1>16) | <d'\2>16( <c'\2>16) <bes\2>16( <a\2>16) <g\3>8 <d\3>8 | <a'\1>16( <g'\1>16) <e'\1>16 <cis'\2>16 <c'\2>16( <a\2>16) <a,\4>8 | <d\3>8 <d'\2>8 <f'\1>4 | <c''\1>16( <bes'\1>16) <a'\1>16 <f'\2>16 <bes'\1>16( <a'\1>16) <g'\1>8 | <a'\1>16( <g'\1>16) <f'\1>16( <e'\1>16) <cis'\2>8 <a,\4>8 | <d'\2>16( <c'\2>16) <a\2>8 <cis'\2>16( <d'\2>16) <cis'\2>8 | <d'\2>8 <d\3>8 <d\3 a\2 f'\1>4 | \bar "|."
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
