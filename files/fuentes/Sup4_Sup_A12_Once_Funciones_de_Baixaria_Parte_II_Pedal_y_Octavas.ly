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
      instrumentName = \markup { \bold \normalsize "A.12" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 76
        \key a \minor
        \time 3/4
        << \new Voice { \mark \markup { \box \bold \small "7-8. Pedal/Frigia" } \voiceOne <c' a'>4._\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "Am → G" } <a g'>4._\markup { \tiny \italic \bold "m+a↑" } | \voiceOne <c' f'>4._\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "F → E7" } <b e'>4._\markup { \tiny \italic \bold "m+a↑" } | \mark \markup { \box \bold \small "9. Respuesta" } \oneVoice r8^\markup { \sans \bold \small "Am" } a,8\downbow c8-2\upbow e4-1\downbow^\markup { \tiny \italic "ap." } <c' a'>8_\markup { \tiny \italic \bold "P+a↑" } | \mark \markup { \box \bold \small "10. Octavas" } \oneVoice d8\downbow^\markup { \sans \bold \small "Dm → E7" } d'8-4_\markup { \italic \bold "m↑" } f8-1\downbow b,8-1\downbow e4-1\downbow^\markup { \tiny \italic "ap." } | \break \mark \markup { \box \bold \small "11. Fechamento" } \oneVoice a,8\downbow^\markup { \sans \bold \small "Am → A7" } b,8-1\upbow c8-2\downbow cis4.-3\downbow^\markup { \tiny \italic "ap." } | \oneVoice d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm → B7" } <b, dis b fis'>2_\markup { \tiny \italic \bold "P-m-a-c [T]" } | \oneVoice b,8-1\downbow^\markup { \sans \bold \small "E7" } cis8-3\upbow e8-1\downbow dis8-1\upbow e4-2\downbow^\markup { \tiny \italic "ap." } | \oneVoice a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Am" } <a, e c' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|." } \new Voice { \voiceTwo a,4.\downbow_\markup { \tiny \italic "ap." } g4.-4\downbow | \voiceTwo f4.-2\downbow e4.-1\downbow | s2. | s2. | s2. | s2. | s2. | s2. | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { <c'\2 a'\1>4. <a\2 g'\1>4. | <c'\2 f'\1>4. <b\2 e'\1>4. | s8 <a,\4>8 <c\4>8 <e\3>4 <c'\2 a'\1>8 | <d\3>8 <d'\2>8 <f\3>8 <b,\4>8 <e\3>4 | <a,\4>8 <b,\4>8 <c\4>8 <cis\4>4. | <d\3>4 <b,\4 dis\3 b\2 fis'\1>2 | <b,\4>8 <cis\4>8 <e\3>8 <dis\3>8 <e\3>4 | <a,\4>4 <a,\4 e\3 c'\2 a'\1>2 | \bar "|." } \new TabVoice { <a,\4>4. <g\3>4. | <f\3>4. <e\3>4. | s2. | s2. | s2. | s2. | s2. | s2. | } >>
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
