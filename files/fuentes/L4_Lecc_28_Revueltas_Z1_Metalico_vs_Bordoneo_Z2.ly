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
      instrumentName = \markup { \bold \normalsize "28" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 80
        \key d \minor
        \time 6/8
        d''4-4\downbow^\markup { \box \tiny \bold "Z1" }^\markup { \sans \bold \small "Dm (Z1 Metálico)" } d''8-4\upbow c''8-2\downbow bes'8^\markup { \tiny \bold "-1" }\upbow a'8-1\downbow | g8-4\downbow^\markup { \box \tiny \bold "Z2" }^\markup { \sans \bold \small "Gm (Z2 Bordón)" } f8-2\upbow d8\downbow d8-4\downbow c8-2\upbow bes,8-1\downbow | cis''4-4\downbow^\markup { \box \tiny \bold "Z1" }^\markup { \sans \bold \small "A7 (Z1)" } a'8-1\upbow g'8-2\downbow e'8\upbow cis'8-3\downbow | d8\downbow^\markup { \box \tiny \bold "Z2" }^\markup { \sans \bold \small "Dm (Z2)" } d8-4\downbow d8\downbow^\markup { \tiny \italic "ap." } d'4.-4\downbow^\markup { \tiny \italic "ap." } | \break bes,8-1\downbow^\markup { \sans \bold \small "Bb → A7" } d8\upbow d'8-4\downbow a,8\downbow cis'8-3\upbow a'8-4\downbow-> | bes'8-2\downbow^\markup { \sans \bold \small "Dm → Gm" } a'8-1\upbow g'8^\markup { \tiny \bold "-1" }\downbow g4.-4\downbow^\markup { \tiny \italic "ap." } | a,8\downbow^\markup { \sans \bold \small "A7" } cis8-3\upbow e8-1\downbow cis'8-3\upbow e'8\downbow a'8-4\upbow-> | f'8-1\downbow->^\markup { \sans \bold \small "Dm" } a8\upbow d8\downbow <d a f'>4._\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d''\1>4 <d''\1>8 <c''\1>8 <bes'\1>8 <a'\1>8 | <g\3>8 <f\3>8 <d\3>8 <d\4>8 <c\4>8 <bes,\4>8 | <cis''\1>4 <a'\1>8 <g'\1>8 <e'\1>8 <cis'\2>8 | <d\3>8 <d\4>8 <d\3>8 <d'\2>4. | <bes,\4>8 <d\3>8 <d'\2>8 <a,\4>8 <cis'\2>8 <a'\1>8 | <bes'\1>8 <a'\1>8 <g'\1>8 <g\3>4. | <a,\4>8 <cis\4>8 <e\3>8 <cis'\2>8 <e'\1>8 <a'\1>8 | <f'\1>8 <a\2>8 <d\3>8 <d\3 a\2 f'\1>4. | \bar "|."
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
