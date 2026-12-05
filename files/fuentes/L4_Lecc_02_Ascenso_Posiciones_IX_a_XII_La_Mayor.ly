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
      instrumentName = \markup { \bold \normalsize "2" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 78
        \key a \major
        \time 3/4
        a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A (Pos. IX)" } fis'8-1\downbow gis'8-3\upbow cis''4-1\downbow-> | d''4-2\downbow->^\markup { \sans \bold \small "D" } e''4-4\downbow-> cis''4-1\downbow | e''8-4\downbow^\markup { \sans \bold \small "E7" } d''8-2\upbow cis''8-1\downbow a'8-4\upbow gis'4-3\downbow^\markup { \tiny \italic "ap." } | cis''2-1\downbow->^\markup { \sans \bold \small "A" } a4\downbow^\markup { \tiny \italic "ap." } | \break cis'4-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "F#m (Pos. IX)" } fis'8-1\downbow cis''8-1\upbow e''4-4\downbow-> | d''4-2\downbow^\markup { \sans \bold \small "Bm → E7" } cis''8-1\downbow b'8^\markup { \tiny \bold "-1" }\upbow fis'4-3\downbow^\markup { \tiny \italic "ap." } | cis''8-3\downbow^\markup { \sans \bold \small "A → E7" } b'8-1\upbow a'8^\markup { \tiny \bold "-1" }\downbow gis'8^\markup { \tiny \bold "-1" }\upbow b'4-4\downbow-> | a'4-1\downbow->^\markup { \sans \bold \small "A" } <a, e cis' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <a,\4>4 <fis'\2>8 <gis'\2>8 <cis''\1>4 | <d''\1>4 <e''\1>4 <cis''\1>4 | <e''\1>8 <d''\1>8 <cis''\1>8 <a'\2>8 <gis'\2>4 | <cis''\1>2 <a\2>4 | <cis'\3>4 <fis'\2>8 <cis''\1>8 <e''\1>4 | <d''\1>4 <cis''\1>8 <b'\1>8 <fis'\2>4 | <cis''\1>8 <b'\1>8 <a'\1>8 <gis'\1>8 <b'\1>4 | <a'\1>4 <a,\4 e\3 cis'\2 a'\1>2 | \bar "|."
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
