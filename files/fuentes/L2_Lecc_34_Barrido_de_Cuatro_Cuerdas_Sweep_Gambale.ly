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
      instrumentName = \markup { \bold \normalsize "34" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 80
        \key d \minor
        \time 3/4
        d8-1\downbow^\markup { \sans \bold \small "Dm (CV: 1 solo deslizamiento ∏∏∏)" } a8-3\downbow f'8-4\downbow a'8-1\upbow f'8-4\upbow a8-3\upbow | d8-1\downbow^\markup { \sans \bold \small "Gm (CV)" } g8-1\downbow d'8-1\downbow bes'8-2\upbow d'8-1\upbow g8-1\upbow | cis8-1\downbow^\markup { \sans \bold \small "A7 (Pos. IV)" } g8-2\downbow cis'8-1\downbow a'8-3\upbow cis'8-1\upbow g8-2\upbow | d8-1\downbow^\markup { \sans \bold \small "Dm" } a8-3\downbow f'8-4\downbow a'4.-1\downbow-> | \break c8-1\downbow^\markup { \sans \bold \small "C (Pos. III)" } g8-3\downbow c'8-1\downbow g'8-1\upbow c'8-1\upbow g8-3\upbow | c8-1\downbow^\markup { \sans \bold \small "F (Pos. III)" } f8-1\downbow d'8-3\downbow a'8-3\upbow d'8-3\upbow f8-1\upbow | bes,8-1\downbow^\markup { \sans \bold \small "Bb → A7" } f8-3\downbow c'8-3\downbow f'8-1\upbow a,4\downbow^\markup { \tiny \italic "ap." } | d8-1\downbow^\markup { \sans \bold \small "Dm (CV)" } a8-3\downbow f'8-4\downbow <d a f' a'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\4>8 <a\3>8 <f'\2>8 <a'\1>8 <f'\2>8 <a\3>8 | <d\4>8 <g\3>8 <d'\2>8 <bes'\1>8 <d'\2>8 <g\3>8 | <cis\4>8 <g\3>8 <cis'\2>8 <a'\1>8 <cis'\2>8 <g\3>8 | <d\4>8 <a\3>8 <f'\2>8 <a'\1>4. | <c\4>8 <g\3>8 <c'\2>8 <g'\1>8 <c'\2>8 <g\3>8 | <c\4>8 <f\3>8 <d'\2>8 <a'\1>8 <d'\2>8 <f\3>8 | <bes,\4>8 <f\3>8 <c'\2>8 <f'\1>8 <a,\4>4 | <d\4>8 <a\3>8 <f'\2>8 <d\4 a\3 f'\2 a'\1>4. | \bar "|."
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
