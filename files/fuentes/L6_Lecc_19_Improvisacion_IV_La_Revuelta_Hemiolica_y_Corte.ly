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
      instrumentName = \markup { \bold \normalsize "19" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 82
        \key d \minor
        \time 6/8
        d8\downbow^\markup { \sans \bold \small "Dm (6/8)" } c'8-2\downbow a'8-4\upbow d8\downbow bes'8-4\upbow c'8-1\downbow | <d' bes'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "Gm → A7 (3/4 Hemiola)" } <c' a'>4_\markup { \tiny \italic \bold "P+a↑" } <cis' a'>4_\markup { \tiny \italic \bold "P+a↑" } | d''8-4\downbow->^\markup { \sans \bold \small "Dm (6/8)" } bes'8-1\upbow f'8-3\downbow a'8-1\upbow d'8-1\downbow a8-3\downbow^\markup { \tiny \italic "ap." } | <d' bes'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "Bb → A7 (3/4)" } <bes g'>4_\markup { \tiny \italic \bold "P+a↑" } <cis' a'>4_\markup { \tiny \italic \bold "P+a↑" } | \break <d' bes'>8\downbow^\markup { \sans \bold \small "Gm (Escobillao)" } <d' bes'>8\upbow <d' bes'>8\downbow-> d''8-4\downbow-> bes'8-1\upbow d'8-1\downbow^\markup { \tiny \italic "ap." } | a'8-4\downbow(^\markup { \tiny \bold "P.O." }^\markup { \sans \bold \small "Dm" } f'8)-1 c'8-2\downbow d4.\downbow^\markup { \tiny \italic "ap." } | a,8\downbow^\markup { \sans \bold \small "A7 (Arpegio de Corte)" } cis8-3\upbow e8-1\downbow cis'8-3\upbow e'8\downbow a'8-4\upbow-> | <d a f' a'>4\downbow->^\markup { \sans \bold \small "Dm (Corte Seco!)" } r2 | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\3>8 <c'\2>8 <a'\1>8 <d\3>8 <bes'\1>8 <c'\2>8 | <d'\2 bes'\1>4 <c'\2 a'\1>4 <cis'\2 a'\1>4 | <d''\1>8 <bes'\1>8 <f'\2>8 <a'\1>8 <d'\2>8 <a\3>8 | <d'\2 bes'\1>4 <bes\2 g'\1>4 <cis'\2 a'\1>4 | <d'\2 bes'\1>8 <d'\2 bes'\1>8 <d'\2 bes'\1>8 <d''\1>8 <bes'\1>8 <d'\2>8 | <a'\1>8( <f'\1>8) <c'\2>8 <d\3>4. | <a,\4>8 <cis\4>8 <e\3>8 <cis'\2>8 <e'\1>8 <a'\1>8 | <d\4 a\3 f'\2 a'\1>4 s2 | \bar "|."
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
