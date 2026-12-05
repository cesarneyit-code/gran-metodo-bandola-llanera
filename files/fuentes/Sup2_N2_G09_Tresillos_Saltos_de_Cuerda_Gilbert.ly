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
      instrumentName = \markup { \bold \normalsize "G.9" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 72
        \key d \major
        \time 2/4
        \tuplet 3/2 { d8-1\downbow^\markup { \sans \bold \small "D (Pos. V)" } d'8-1\upbow a'8-1\downbow } \tuplet 3/2 { a8-3\upbow b'8-3\downbow d'8-1\upbow } | \tuplet 3/2 { d8-1\downbow^\markup { \sans \bold \small "G/D" } d'8-1\upbow b'8-3\downbow } \tuplet 3/2 { g8-1\upbow b'8-3\downbow d'8-1\upbow } | \tuplet 3/2 { b,8-1\downbow^\markup { \sans \bold \small "Em7 (CII)" } b8-1\upbow g'8-2\downbow } \tuplet 3/2 { e8-1\upbow g'8-2\downbow b8-1\upbow } | \tuplet 3/2 { cis8-1\downbow^\markup { \sans \bold \small "A7 (Pos. IV)" } cis'8-1\upbow a'8-3\downbow } \tuplet 3/2 { g8-2\upbow a'8-3\downbow cis'8-1\upbow } | \break \tuplet 3/2 { b,8-1\downbow^\markup { \sans \bold \small "Bm (CII)" } d'8-4\upbow fis'8-1\downbow } \tuplet 3/2 { fis8-3\upbow a'8-4\downbow b8-1\upbow } | \tuplet 3/2 { b,8-1\downbow^\markup { \sans \bold \small "G" } a8\upbow g'8-2\downbow } \tuplet 3/2 { d8\upbow b'8-4\downbow d'8-2\upbow } | \tuplet 3/2 { a,8\downbow^\markup { \sans \bold \small "A7" } cis'8-3\upbow g'8-2\downbow } \tuplet 3/2 { e8-1\upbow e'8\downbow cis'8-3\upbow } | <d fis d' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "D" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 2/4
        \tuplet 3/2 { <d\4>8 <d'\2>8 <a'\1>8 } \tuplet 3/2 { <a\3>8 <b'\1>8 <d'\2>8 } | \tuplet 3/2 { <d\4>8 <d'\2>8 <b'\1>8 } \tuplet 3/2 { <g\3>8 <b'\1>8 <d'\2>8 } | \tuplet 3/2 { <b,\4>8 <b\2>8 <g'\1>8 } \tuplet 3/2 { <e\3>8 <g'\1>8 <b\2>8 } | \tuplet 3/2 { <cis\4>8 <cis'\2>8 <a'\1>8 } \tuplet 3/2 { <g\3>8 <a'\1>8 <cis'\2>8 } | \tuplet 3/2 { <b,\4>8 <d'\2>8 <fis'\1>8 } \tuplet 3/2 { <fis\3>8 <a'\1>8 <b\2>8 } | \tuplet 3/2 { <b,\4>8 <a\2>8 <g'\1>8 } \tuplet 3/2 { <d\3>8 <b'\1>8 <d'\2>8 } | \tuplet 3/2 { <a,\4>8 <cis'\2>8 <g'\1>8 } \tuplet 3/2 { <e\3>8 <e'\1>8 <cis'\2>8 } | <d\4 fis\3 d'\2 a'\1>2 | \bar "|."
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
