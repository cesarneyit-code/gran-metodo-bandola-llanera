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
      instrumentName = \markup { \bold \normalsize "20" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 82
        \key fis \minor
        \time 3/4
        r8^\markup { \sans \bold \small "F#m (CII)" } fis'8-1\downbow a'8-4\upbow fis'8-1\downbow cis'4-3\downbow^\markup { \tiny \italic "ap." } | <cis fis a fis'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "F#m" } a'8-4\downbow(^\markup { \tiny \bold "P.O." } fis'8)-1 a4\downbow^\markup { \tiny \italic "ap." } | cis4-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "C#7" } f8-2\downbow cis'8-3\upbow gis'4-3\downbow-> | a'8-4\downbow^\markup { \sans \bold \small "C#7" } gis'8-3\upbow fis'8-1\downbow f'8^\markup { \tiny \bold "-1" }\upbow cis'4-3\downbow^\markup { \tiny \italic "ap." } | \break fis4-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "F#m → F#7" } fis'4-1_\markup { \italic \bold "a↑" } e4-1\downbow^\markup { \tiny \italic "ap." } | b,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bm → G#7/B#" } fis'8-1_\markup { \italic \bold "a↑" } d'4-4\downbow c4-2\downbow^\markup { \tiny \italic "ap." } | cis8-3\downbow^\markup { \sans \bold \small "C#7 (Bordoneo)" } f8-2\upbow fis8-3\downbow cis'8-3\upbow gis'4-3\downbow-> | fis'4-1\downbow->^\markup { \sans \bold \small "F#m" } <cis fis a fis'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        s8 <fis'\1>8 <a'\1>8 <fis'\1>8 <cis'\2>4 | <cis\4 fis\3 a\2 fis'\1>4 <a'\1>8( <fis'\1>8) <a\2>4 | <cis\4>4 <f\3>8 <cis'\2>8 <gis'\1>4 | <a'\1>8 <gis'\1>8 <fis'\1>8 <f'\1>8 <cis'\2>4 | <fis\3>4 <fis'\1>4 <e\3>4 | <b,\4>8 <fis'\1>8 <d'\2>4 <c\4>4 | <cis\4>8 <f\3>8 <fis\3>8 <cis'\2>8 <gis'\1>4 | <fis'\1>4 <cis\4 fis\3 a\2 fis'\1>2 | \bar "|."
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
