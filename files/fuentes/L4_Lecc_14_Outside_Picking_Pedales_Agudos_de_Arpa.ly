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
      instrumentName = \markup { \bold \normalsize "14" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 72
        \key a \major
        \time 2/4
        cis'16-2\downbow^\markup { \sans \bold \small "A" } a'16-4\upbow-> cis'16-2\downbow gis'16-3\upbow cis'16-2\downbow fis'16-1\upbow cis'16-2\downbow e'16\upbow | d'16-3\downbow^\markup { \sans \bold \small "D" } fis'16-1\upbow-> d'16-3\downbow a'16-4\upbow d'16-2\downbow b'16-4\upbow-> a'8-1\downbow | b16-1\downbow^\markup { \sans \bold \small "E7" } gis'16-3\upbow-> b16-1\downbow fis'16-2\upbow b16-1\downbow e'16\upbow d'8-4\downbow | cis'8-3\downbow^\markup { \sans \bold \small "A" } a'8-4_\markup { \italic \bold "c↑>" } a,4\downbow^\markup { \tiny \italic "ap." } | \break a16\downbow^\markup { \sans \bold \small "F#m" } fis'16-1\upbow-> a16\downbow a'16-4\upbow a16\downbow gis'16-3\upbow fis'8-1\downbow | fis16-3\downbow^\markup { \sans \bold \small "Bm → E7" } d'16-4\upbow-> fis16-3\downbow b16-1\upbow e16-1\downbow b16-2\upbow gis'8-4\downbow-> | a16\downbow^\markup { \sans \bold \small "A → E7" } a'16-4\upbow-> a16\downbow gis'16-3\upbow b16-2\downbow fis'16-1\upbow e'8\downbow | cis'8-3\downbow^\markup { \sans \bold \small "A" } a8_\markup { \italic \bold "m↑" } <a, e cis' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 2/4
        <cis'\2>16 <a'\1>16 <cis'\2>16 <gis'\1>16 <cis'\2>16 <fis'\1>16 <cis'\2>16 <e'\1>16 | <d'\2>16 <fis'\1>16 <d'\2>16 <a'\1>16 <d'\2>16 <b'\1>16 <a'\1>8 | <b\2>16 <gis'\1>16 <b\2>16 <fis'\1>16 <b\2>16 <e'\1>16 <d'\2>8 | <cis'\2>8 <a'\1>8 <a,\4>4 | <a\2>16 <fis'\1>16 <a\2>16 <a'\1>16 <a\2>16 <gis'\1>16 <fis'\1>8 | <fis\3>16 <d'\2>16 <fis\3>16 <b\2>16 <e\3>16 <b\2>16 <gis'\1>8 | <a\2>16 <a'\1>16 <a\2>16 <gis'\1>16 <b\2>16 <fis'\1>16 <e'\1>8 | <cis'\2>8 <a\2>8 <a,\4 e\3 cis'\2 a'\1>4 | \bar "|."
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
