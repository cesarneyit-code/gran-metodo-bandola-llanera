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
      instrumentName = \markup { \bold \normalsize "7" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 76
        \key a \major
        \time 2/4
        e'16\downbow(^\markup { \tiny \bold "H" }^\markup { \sans \bold \small "A" } fis'16)-1 gis'16-3\upbow(^\markup { \tiny \bold "H" } a'16)-4 b'16-2\downbow(^\markup { \tiny \bold "H" } cis''16)-4 a'8-1\upbow-> | d''16-4\downbow(^\markup { \tiny \bold "P.O." }^\markup { \sans \bold \small "D" } cis''16)-3 b'16-3\upbow(^\markup { \tiny \bold "P.O." } a'16)-1 e'8-3\downbow d8\downbow | b'16-4\downbow(^\markup { \tiny \bold "P.O." }^\markup { \sans \bold \small "E7" } a'16)-2 gis'16-3\upbow(^\markup { \tiny \bold "P.O." } fis'16)-1 e'8\downbow b8-1\downbow^\markup { \tiny \italic "ap." } | cis'8-3\downbow^\markup { \sans \bold \small "A" } a'8-4_\markup { \italic \bold "c↑>" } a,4\downbow^\markup { \tiny \italic "ap." } | \break fis'16-1\downbow(^\markup { \tiny \bold "H" }^\markup { \sans \bold \small "F#m → Bm" } gis'16)-3 a'16-4\upbow(^\markup { \tiny \bold "P.O." } fis'16)-1 d'8-4\downbow b,8-1\downbow | b16-1\downbow(^\markup { \tiny \bold "H" }^\markup { \sans \bold \small "E7" } cis'16)-3 e'16\upbow(^\markup { \tiny \bold "H" } gis'16)-3 fis'8-1\downbow e'8\upbow | a'16-4\downbow(^\markup { \tiny \bold "P.O." }^\markup { \sans \bold \small "A → E7" } gis'16)-3 fis'16-1\upbow(^\markup { \tiny \bold "P.O." } e'16) cis'8-3\downbow b8-1\downbow | a,8\downbow^\markup { \sans \bold \small "A" } cis'8-3_\markup { \italic \bold "m↑" } <a, e cis' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 2/4
        <e'\1>16( <fis'\1>16) <gis'\1>16( <a'\1>16) <b'\1>16( <cis''\1>16) <a'\1>8 | <d''\1>16( <cis''\1>16) <b'\1>16( <a'\1>16) <e'\2>8 <d\3>8 | <b'\1>16( <a'\1>16) <gis'\1>16( <fis'\1>16) <e'\1>8 <b\2>8 | <cis'\2>8 <a'\1>8 <a,\4>4 | <fis'\1>16( <gis'\1>16) <a'\1>16( <fis'\1>16) <d'\2>8 <b,\4>8 | <b\2>16( <cis'\2>16) <e'\1>16( <gis'\1>16) <fis'\1>8 <e'\1>8 | <a'\1>16( <gis'\1>16) <fis'\1>16( <e'\1>16) <cis'\2>8 <b\2>8 | <a,\4>8 <cis'\2>8 <a,\4 e\3 cis'\2 a'\1>4 | \bar "|."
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
