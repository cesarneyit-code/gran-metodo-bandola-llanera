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
        \tempo 4 = 80
        \key d \minor
        \time 3/4
        << \new Voice { \voiceOne a'8-4_\markup { \italic \bold "a↑" }^\markup { \sans \bold \small "Dm (Duo Style)" } a'8-4\upbow a'8-4\downbow a'8-4\upbow bes'8-4\downbow a'8-3\upbow | \oneVoice fis8-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D7 → Gm" } a'8-4_\markup { \italic \bold "a↑!" } c'8-2_\markup { \italic \bold "m↑" } <d g d' bes'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \oneVoice c8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "C7 → F" } bes'8-4_\markup { \italic \bold "a↑!" } d'8-3_\markup { \italic \bold "m↑" } <c f c' a'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \oneVoice bes,8-1\downbow^\markup { \sans \bold \small "Bb → A7" } c'8-3_\markup { \italic \bold "m↑" } <d c' f'>8\upbow-.->^\markup { \tiny \bold "ch" } a,8\downbow^\markup { \tiny \italic "ap." } cis'4-3_\markup { \italic \bold "m↑!" } | \break \oneVoice d8\downbow^\markup { \sans \bold \small "Dm (Campanella)" } d'8-4_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "c↑" } bes'8-4_\markup { \italic \bold "c↑>" } a'8-3_\markup { \italic \bold "a↑" } f'8-1_\markup { \italic \bold "a↑" } | \oneVoice g8-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Gm" } g'8-1_\markup { \italic \bold "a↑!" } d'8-3_\markup { \italic \bold "m↑" } <bes''\harmonic>4-4^\markup { \tiny \italic \bold "Arm.Pelliz.(P)" } g'8-1_\markup { \italic \bold "a↑" } | \oneVoice a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm/A → A7" } f'8-1_\markup { \italic \bold "a↑" } c'8-2_\markup { \italic \bold "m↑" } a,8\downbow^\markup { \tiny \italic "ap." } cis'4-3_\markup { \italic \bold "m↑>" } | \oneVoice d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm → D (Picardía)" } <d fis d' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|." } \new Voice { \voiceTwo d4\downbow d4-2_\markup { \tiny \bold "H izq." } d4-2_\markup { \tiny \bold "H izq." } | s2. | s2. | s2. | s2. | s2. | s2. | s2. | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { <a'\1>8 <a'\1>8 <a'\1>8 <a'\1>8 <bes'\1>8 <a'\1>8 | <fis\3>8 <a'\1>8 <c'\2>8 <d\4 g\3 d'\2 bes'\1>4. | <c\4>8 <bes'\1>8 <d'\2>8 <c\4 f\3 c'\2 a'\1>4. | <bes,\4>8 <c'\2>8 <d\3 c'\2 f'\1>8 <a,\4>8 <cis'\2>4 | <d\3>8 <d'\2>8 <e'\1>8 <bes'\1>8 <a'\1>8 <f'\1>8 | <g\3>8 <g'\1>8 <d'\2>8 <bes'\harmonic\1>4^\markup { \tiny "[18]" } <g'\1>8 | <a,\4>8 <f'\1>8 <c'\2>8 <a,\4>8 <cis'\2>4 | <d\3>4 <d\4 fis\3 d'\2 a'\1>2 | \bar "|." } \new TabVoice { <d\3>4 <d\4>4 <d\4>4 | s2. | s2. | s2. | s2. | s2. | s2. | s2. | } >>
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
