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
      instrumentName = \markup { \bold \normalsize "G.12" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 68
        \key d \minor
        \time 2/4
        a'16-1\downbow^\markup { \sans \bold \small "Dm (1ª superficial 1 mm)" } a'16-1\upbow a'16-1\downbow a'16-1\upbow bes'16-2\downbow bes'16-2\upbow bes'16-2\downbow bes'16-2\upbow | c''16-4\downbow^\markup { \sans \bold \small "Gm" } c''16-4\upbow c''16-4\downbow c''16-4\upbow bes'16-2\downbow bes'16-2\upbow a'8-1\downbow | f'16-4\downbow^\markup { \sans \bold \small "A7" } f'16-4\upbow f'16-4\downbow f'16-4\upbow cis'16-1\downbow cis'16-1\upbow cis'8-1\downbow | d'16-2\downbow^\markup { \sans \bold \small "Dm" } d'16-2\upbow d'16-2\downbow d'16-2\upbow d4\downbow^\markup { \tiny \italic "ap." } | \break g'16-1\downbow^\markup { \sans \bold \small "C → F (Pos. III)" } g'16-1\upbow g'16-1\downbow g'16-1\upbow a'16-3\downbow a'16-3\upbow a'16-3\downbow a'16-3\upbow | bes'16-4\downbow^\markup { \sans \bold \small "Bb" } bes'16-4\upbow bes'16-4\downbow bes'16-4\upbow g'16-1\downbow g'16-1\upbow f'8^\markup { \tiny \bold "-1" }\downbow | e'16\downbow^\markup { \sans \bold \small "A7" } e'16\upbow e'16\downbow e'16\upbow cis'16-3\downbow cis'16-3\upbow cis'8-3\downbow | <d a f' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Dm" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 2/4
        <a'\1>16 <a'\1>16 <a'\1>16 <a'\1>16 <bes'\1>16 <bes'\1>16 <bes'\1>16 <bes'\1>16 | <c''\1>16 <c''\1>16 <c''\1>16 <c''\1>16 <bes'\1>16 <bes'\1>16 <a'\1>8 | <f'\2>16 <f'\2>16 <f'\2>16 <f'\2>16 <cis'\2>16 <cis'\2>16 <cis'\2>8 | <d'\2>16 <d'\2>16 <d'\2>16 <d'\2>16 <d\3>4 | <g'\1>16 <g'\1>16 <g'\1>16 <g'\1>16 <a'\1>16 <a'\1>16 <a'\1>16 <a'\1>16 | <bes'\1>16 <bes'\1>16 <bes'\1>16 <bes'\1>16 <g'\1>16 <g'\1>16 <f'\1>8 | <e'\1>16 <e'\1>16 <e'\1>16 <e'\1>16 <cis'\2>16 <cis'\2>16 <cis'\2>8 | <d\4 a\3 f'\2 a'\1>2 | \bar "|."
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
