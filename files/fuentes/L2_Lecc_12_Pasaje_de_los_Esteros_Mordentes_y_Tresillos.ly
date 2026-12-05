\version "2.24.4"
#(set-global-staff-size 15.8)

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
      instrumentName = \markup { \bold \normalsize "12" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 82
        \key d \major
        \time 3/4
        d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } \tuplet 3/2 { fis'16-1\downbow(^\markup { \tiny \bold "Mord." } g'16-2 fis'16)-1 } a'8-4\upbow b'4-3\downbow | <d' b'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" }^\markup { \sans \bold \small "G (Pos. V)" }\glissando <e' cis''>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } <d' b'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } | e4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em" } \tuplet 3/2 { g'8-3\downbow fis'8-1\upbow e'8\downbow } b4-2\downbow | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } cis'2-3\downbow^\markup { \tiny \italic "ap." } | \break b,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bm (Pos. II)" } fis'8-1\downbow a'8-4\upbow b'4-4\downbow-> | \tuplet 3/2 { a'16-1\downbow(^\markup { \tiny \bold "Mord." }^\markup { \sans \bold \small "G" } b'16-3 a'16)-1 } g'8^\markup { \tiny \bold "-1" }\upbow d'4-4\downbow g4-3\downbow | \tuplet 3/2 { cis'8-3\downbow^\markup { \sans \bold \small "A7" } b8-1\upbow a8\downbow } e'4_\markup { \italic \bold "a↑" } cis'4-3\downbow | d'4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <d fis d' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>4 \tuplet 3/2 { <fis'\1>16( <g'\1>16 <fis'\1>16) } <a'\1>8 <b'\1>4 | <d'\2 b'\1>4\glissando <e'\2 cis''\1>4 <d'\2 b'\1>4 | <e\3>4 \tuplet 3/2 { <g'\1>8 <fis'\1>8 <e'\1>8 } <b\2>4 | <a,\4>4 <cis'\2>2 | <b,\4>4 <fis'\1>8 <a'\1>8 <b'\1>4 | \tuplet 3/2 { <a'\1>16( <b'\1>16 <a'\1>16) } <g'\1>8 <d'\2>4 <g\3>4 | \tuplet 3/2 { <cis'\2>8 <b\2>8 <a\2>8 } <e'\1>4 <cis'\2>4 | <d'\2>4 <d\4 fis\3 d'\2 a'\1>2 | \bar "|."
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
