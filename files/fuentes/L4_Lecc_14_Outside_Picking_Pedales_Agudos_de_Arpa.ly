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
        a'16-4\downbow->^\markup { \sans \bold \small "A" } cis'16-3\upbow gis'16-3\downbow cis'16-3\upbow fis'16-1\downbow cis'16-3\upbow e'16\downbow cis'16-3\upbow | fis'16-1\downbow->^\markup { \sans \bold \small "D" } d'16-4\upbow a'16-4\downbow d'16-4\upbow b'16-4\downbow-> d'16-2\upbow a'8-1\downbow | gis'16-3\downbow->^\markup { \sans \bold \small "E7" } b16-1\upbow fis'16-1\downbow b16-1\upbow e'16\downbow b16-1\upbow d'8-4\downbow^\markup { \tiny \italic "ap." } | cis'8-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A" } a'8-4_\markup { \italic \bold "c↑>" } a,4\downbow^\markup { \tiny \italic "ap." } | \break fis'16-1\downbow->^\markup { \sans \bold \small "F#m" } a16\upbow a'16-4\downbow a16\upbow gis'16-3\downbow a16\upbow fis'8-1\downbow | d'16-4\downbow->^\markup { \sans \bold \small "Bm → E7" } fis16-3\upbow b16-1\downbow fis16-3\upbow b16-1\downbow e16-1\upbow gis'8-3\downbow-> | a'16-4\downbow->^\markup { \sans \bold \small "A → E7" } a16\upbow gis'16-3\downbow a16\upbow fis'16-1\downbow b16-1\upbow e'8\downbow | cis'8-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A" } a8_\markup { \italic \bold "m↑" } <a, e cis' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 2/4
        <a'\1>16 <cis'\2>16 <gis'\1>16 <cis'\2>16 <fis'\1>16 <cis'\2>16 <e'\1>16 <cis'\2>16 | <fis'\1>16 <d'\2>16 <a'\1>16 <d'\2>16 <b'\1>16 <d'\2>16 <a'\1>8 | <gis'\1>16 <b\2>16 <fis'\1>16 <b\2>16 <e'\1>16 <b\2>16 <d'\2>8 | <cis'\2>8 <a'\1>8 <a,\4>4 | <fis'\1>16 <a\2>16 <a'\1>16 <a\2>16 <gis'\1>16 <a\2>16 <fis'\1>8 | <d'\2>16 <fis\3>16 <b\2>16 <fis\3>16 <b\2>16 <e\3>16 <gis'\1>8 | <a'\1>16 <a\2>16 <gis'\1>16 <a\2>16 <fis'\1>16 <b\2>16 <e'\1>8 | <cis'\2>8 <a\2>8 <a,\4 e\3 cis'\2 a'\1>4 | \bar "|."
      }
    >>
    
  >>
  \layout {
    \context {
      \TabStaff
      \revert TimeSignature.stencil
    }
  }
}
