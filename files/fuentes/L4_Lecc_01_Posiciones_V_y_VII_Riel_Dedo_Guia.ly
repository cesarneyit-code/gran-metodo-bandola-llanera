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
      instrumentName = \markup { \bold \normalsize "1" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 78
        \key d \major
        \time 3/4
        fis4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D (Pos. V)" } d'8-2\downbow e'8-4\upbow a'4-1\downbow-> | b'4^\markup { \tiny \bold "-1" }\downbow^\markup { \sans \bold \small "G (→ Pos. VII)" } cis''8-3\downbow d''8-4\upbow b'4-1\downbow | cis''8-3\downbow^\markup { \sans \bold \small "A7" } b'8-1\upbow a'4^\markup { \tiny \bold "-1" }\downbow e'4-3\downbow^\markup { \tiny \italic "ap." } | d'2-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } fis4-1\downbow^\markup { \tiny \italic "ap." } | \break b4-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bm (Pos. VII)" } e'8-1\downbow fis'8-3\upbow b'4-1\downbow-> | d''4-4\downbow->^\markup { \sans \bold \small "Em → A7" } cis''8-3\downbow b'8-1\upbow fis'4-3\downbow^\markup { \tiny \italic "ap." } | a'4^\markup { \tiny \bold "-1" }\downbow^\markup { \sans \bold \small "D → G → A7" } b'4-3\downbow cis'4^\markup { \tiny \bold "-1" }\downbow^\markup { \tiny \italic "ap." } | d'4-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D (CV)" } <d fis d' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <fis\3>4 <d'\2>8 <e'\2>8 <a'\1>4 | <b'\1>4 <cis''\1>8 <d''\1>8 <b'\1>4 | <cis''\1>8 <b'\1>8 <a'\1>4 <e'\2>4 | <d'\2>2 <fis\3>4 | <b\3>4 <e'\2>8 <fis'\2>8 <b'\1>4 | <d''\1>4 <cis''\1>8 <b'\1>8 <fis'\2>4 | <a'\1>4 <b'\1>4 <cis'\2>4 | <d'\2>4 <d\4 fis\3 d'\2 a'\1>2 | \bar "|."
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
