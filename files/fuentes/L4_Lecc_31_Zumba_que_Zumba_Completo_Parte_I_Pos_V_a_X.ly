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
      instrumentName = \markup { \bold \normalsize "31" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 88
        \key d \minor
        \time 3/4
        <d a f' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Dm (Pos. V)" } d''4-4_\markup { \italic \bold "c↑>" } a'4-1_\markup { \italic \bold "a↑" } | <c e c' g'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "C" } c''4-4_\markup { \italic \bold "c↑>" } g'4-1_\markup { \italic \bold "a↑" } | bes,8-1\downbow^\markup { \sans \bold \small "Bb" } d8\upbow bes8-1\downbow bes'8-4\upbow a'4-3\downbow | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } a'8-4\downbow g'8-2\upbow cis'4-3\downbow^\markup { \tiny \italic "ap." } | \break d8\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "Dm" } d8-4\upbow d8\downbow_\markup { \tiny \italic "P.M." } a'8-4_\markup { \italic \bold "c↑>" } f'4-1_\markup { \italic \bold "a↑" } | d8\downbow^\markup { \sans \bold \small "Dm" } d'8-4_\markup { \italic \bold "m↑" } a'8-4_\markup { \italic \bold "c↑>" } bes'8-4\downbow a'4-3\upbow | <fis c' a'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" }^\markup { \sans \bold \small "D7 (I7 → IVm)" } c''4-4_\markup { \italic \bold "c↑>" } a'4-1_\markup { \italic \bold "a↑" } | <d g d' bes'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Gm" } d''4-4_\markup { \italic \bold "c↑>" } bes'4-2_\markup { \italic \bold "a↑" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\4 a\3 f'\2 a'\1>4 <d''\1>4 <a'\1>4 | <c\4 e\3 c'\2 g'\1>4 <c''\1>4 <g'\1>4 | <bes,\4>8 <d\3>8 <bes\2>8 <bes'\1>8 <a'\1>4 | <a,\4>4 <a'\1>8 <g'\1>8 <cis'\2>4 | <d\3>8 <d\4>8 <d\3>8 <a'\1>8 <f'\1>4 | <d\3>8 <d'\2>8 <a'\1>8 <bes'\1>8 <a'\1>4 | <fis\3 c'\2 a'\1>4 <c''\1>4 <a'\1>4 | <d\4 g\3 d'\2 bes'\1>4 <d''\1>4 <bes'\1>4 | \bar "|."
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
