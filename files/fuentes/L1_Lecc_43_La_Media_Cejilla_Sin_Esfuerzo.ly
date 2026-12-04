\version "2.24.4"
#(set-global-staff-size 17.8)

\paper {
  paper-width = 175\mm
  left-margin = 0\mm
  right-margin = 8\mm
  indent = 11\mm
  short-indent = 4\mm
  tagline = ##f
}

bandolaTuning = \stringTuning <a, d a e'>

\score {
  <<
    \new StaffGroup \with {
      instrumentName = \markup { \bold \normalsize "43" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 76
        \key d \major
        \time 3/4
        b,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bm (½CII: 1 cubre 1ª-3ª)" } <fis b fis'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } <fis b fis'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "F#m/A (½CII)" } <fis a fis'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } fis4-3\downbow | g4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G → E7/G#" } <e b gis'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } gis'4-3\downbow | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A (½CII) → D" } <e cis' a'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } <d a fis'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <b,\4>4 <fis\3 b\2 fis'\1>4 <fis\3 b\2 fis'\1>4 | <a,\4>4 <fis\3 a\2 fis'\1>4 <fis\3>4 | <g\3>4 <e\3 b\2 gis'\1>4 <gis'\1>4 | <a,\4>4 <e\3 cis'\2 a'\1>4 <d\3 a\2 fis'\1>4 | \bar "|."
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
