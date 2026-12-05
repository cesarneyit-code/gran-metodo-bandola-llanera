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
        \tempo 4. = 84
        \key d \minor
        \time 6/8
        << \new Voice { \oneVoice d8\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "Dm (Bordoneo)" } d8-4\upbow f8-2\downbow-> d8\downbow_\markup { \tiny \italic "P.M." } c8-2\upbow d8\downbow-> | \oneVoice g8-4\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "Gm" } f8-2\upbow d8-4\downbow-> c8-2\upbow bes,8-1\downbow g8-4\upbow-> | \oneVoice a,8\downbow^\markup { \sans \bold \small "A7" } bes,8-1\upbow cis8-4\downbow e8-1\upbow g8-4\downbow cis'8-3\upbow-> | \oneVoice d'8-4\downbow->^\markup { \sans \bold \small "A7 → Dm" } cis'8-3\upbow a8\downbow d4.\downbow^\markup { \tiny \italic "ap." } | \break \voiceOne a'8-4_\markup { \italic \bold "a↑" }^\markup { \sans \bold \small "Dm (Duo Style)" } a'8-4\upbow a'8-4\downbow bes'8-4\upbow a'8-3\downbow a'8-3\upbow | \voiceOne bes'8-4\downbow^\markup { \sans \bold \small "Gm" } bes'8-4\upbow bes'8-4\downbow g'8-1\upbow g'8-1\downbow g'8-1\upbow | \oneVoice a'8-4\downbow^\markup { \sans \bold \small "A7" } g'8-2\upbow e'8\downbow cis'8-3\upbow e8-1\downbow a,8\downbow^\markup { \tiny \italic "ap." } | \oneVoice d8\downbow^\markup { \sans \bold \small "Dm" } d8-4\downbow d8\downbow <d a f' a'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|." } \new Voice { s2. | s2. | s2. | s2. | \voiceTwo d4.\downbow_\markup { \tiny \italic "ap." } d4.-2_\markup { \tiny \bold "H izq." } | \voiceTwo g4.-3_\markup { \tiny \bold "H izq." } d4.-3_\markup { \tiny \bold "H izq." } | s2. | s2. | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        << \new TabVoice { <d\3>8 <d\4>8 <f\3>8 <d\3>8 <c\4>8 <d\3>8 | <g\3>8 <f\3>8 <d\4>8 <c\4>8 <bes,\4>8 <g\3>8 | <a,\4>8 <bes,\4>8 <cis\4>8 <e\3>8 <g\3>8 <cis'\2>8 | <d'\2>8 <cis'\2>8 <a\2>8 <d\3>4. | <a'\1>8 <a'\1>8 <a'\1>8 <bes'\1>8 <a'\1>8 <a'\1>8 | <bes'\1>8 <bes'\1>8 <bes'\1>8 <g'\1>8 <g'\1>8 <g'\1>8 | <a'\1>8 <g'\1>8 <e'\1>8 <cis'\2>8 <e\3>8 <a,\4>8 | <d\3>8 <d\4>8 <d\3>8 <d\4 a\3 f'\2 a'\1>4. | \bar "|." } \new TabVoice { s2. | s2. | s2. | s2. | <d\3>4. <d\4>4. | <g\3>4. <d\4>4. | s2. | s2. | } >>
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
