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
      instrumentName = \markup { \bold \normalsize "21" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 72
        \key d \major
        \time 3/4
        d8-1\downbow^\markup { \sans \bold \small "Dmaj7 (CV)" } fis8-1\downbow d'8-1\downbow gis'8^\markup { \tiny \bold "-1" }\upbow-> d'8-2\upbow fis8-1\upbow | fis8-3\downbow^\markup { \sans \bold \small "Bm7 (CVII)" } a8-1\downbow e'8-1\downbow b'8-1\upbow-> e'8-1\upbow a8-1\upbow | e8-3\downbow^\markup { \sans \bold \small "Em7" } g8-1\downbow d'8-1\downbow b'8-3\upbow-> d'8-1\upbow g8-1\upbow | cis8-1\downbow^\markup { \sans \bold \small "A7" } g8-2\downbow cis'8-1\downbow a'8-2\upbow-> cis''4-4\downbow-> | \break d8-1\downbow^\markup { \sans \bold \small "Gmaj7" } g8-1\downbow d'8-1\downbow b'8-3\upbow-> bes'8-2\downbow b'8-3\upbow | cis8-3\downbow^\markup { \sans \bold \small "F#m7 → B7" } fis8-3\downbow cis'8-3\downbow b,8-2\downbow dis8-1\downbow fis'8-3\upbow-> | b,8-1\downbow^\markup { \sans \bold \small "Em7 → A7" } e8-1\downbow a8\downbow a,8\downbow cis'8-3_\markup { \italic \bold "m↑" } g'8-2_\markup { \italic \bold "c↑>" } | d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dmaj7" } d'8-4_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "a↑" } <d fis d' gis'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\4>8 <fis\3>8 <d'\2>8 <gis'\1>8 <d'\2>8 <fis\3>8 | <fis\4>8 <a\3>8 <e'\2>8 <b'\1>8 <e'\2>8 <a\3>8 | <e\4>8 <g\3>8 <d'\2>8 <b'\1>8 <d'\2>8 <g\3>8 | <cis\4>8 <g\3>8 <cis'\2>8 <a'\1>8 <cis''\1>4 | <d\4>8 <g\3>8 <d'\2>8 <b'\1>8 <bes'\1>8 <b'\1>8 | <cis\4>8 <fis\3>8 <cis'\2>8 <b,\4>8 <dis\3>8 <fis'\1>8 | <b,\4>8 <e\3>8 <a\2>8 <a,\4>8 <cis'\2>8 <g'\1>8 | <d\3>8 <d'\2>8 <fis'\1>8 <d\4 fis\3 d'\2 gis'\1>4. | \bar "|."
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
