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
      instrumentName = \markup { \bold \normalsize "18" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 86
        \key d \minor
        \time 3/4
        d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm (Pos. I)" } bes8-1\downbow a8\upbow f4-3\downbow^\markup { \tiny \italic "ap." } | <d g d' bes'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Gm (CV) → A7" } a'4-1\downbow cis'4-3\downbow^\markup { \tiny \italic "ap." } | bes,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bb → A7" } c'8-3\downbow bes8-1\upbow cis'4-4\downbow^\markup { \tiny \italic "ap." } | d'4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } f'8-1\downbow(^\markup { \tiny \bold "H" } g'8)-3 a'4-4\downbow | \break \key d \major <d fis d' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "D (Luz Mayor Pos. V)" } <d' b'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } <e' cis''>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } | <d g d' b'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "G/D (CV)" } a'8-3\downbow g'8-1\upbow fis'4^\markup { \tiny \bold "-1" }\downbow | e4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em → A7" } g'8-2\downbow(^\markup { \tiny \bold "P.O." } e'8) cis'4-3\downbow | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <d fis d' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>4 <bes\2>8 <a\2>8 <f\3>4 | <d\4 g\3 d'\2 bes'\1>4 <a'\1>4 <cis'\2>4 | <bes,\4>4 <c'\2>8 <bes\2>8 <cis'\2>4 | <d'\2>4 <f'\1>8( <g'\1>8) <a'\1>4 | <d\4 fis\3 d'\2 a'\1>4 <d'\2 b'\1>4 <e'\2 cis''\1>4 | <d\4 g\3 d'\2 b'\1>4 <a'\1>8 <g'\1>8 <fis'\1>4 | <e\3>4 <g'\1>8( <e'\1>8) <cis'\2>4 | <d\3>4 <d\4 fis\3 d'\2 a'\1>2 | \bar "|."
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
