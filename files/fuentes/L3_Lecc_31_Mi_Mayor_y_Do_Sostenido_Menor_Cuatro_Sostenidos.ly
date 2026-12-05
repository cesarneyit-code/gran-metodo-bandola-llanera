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
      instrumentName = \markup { \bold \normalsize "31" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 76
        \key e \major
        \time 3/4
        b,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "E (CII)" } e8-1\downbow b8-1\upbow e'4\downbow | fis'8-1\downbow^\markup { \sans \bold \small "A → B7" } gis'8-3\upbow a'4-4\downbow-> fis'4-1\downbow | <cis e cis' gis'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "C#m" } b'4-4_\markup { \italic \bold "c↑>" } gis'4-1_\markup { \italic \bold "a↑" } | <dis fis c' gis'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "G#7 → C#m" } gis'4-3_\markup { \italic \bold "a↑>" } cis'4-2\downbow^\markup { \tiny \italic "ap." } | \break a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A → F#m" } a'8-4\downbow gis'8-3\upbow fis'4-1\downbow | <b, dis b fis'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "B7" } gis'8-3\downbow fis'8-1\upbow dis'4-4\downbow^\markup { \tiny \italic "ap." } | e'4\downbow^\markup { \sans \bold \small "E → A → B7" } cis'4-3\downbow dis'4-4\downbow^\markup { \tiny \italic "ap." } | e'4\downbow->^\markup { \sans \bold \small "E" } <b, e b gis'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <b,\4>4 <e\3>8 <b\2>8 <e'\1>4 | <fis'\1>8 <gis'\1>8 <a'\1>4 <fis'\1>4 | <cis\4 e\3 cis'\2 gis'\1>4 <b'\1>4 <gis'\1>4 | <dis\4 fis\3 c'\2 gis'\1>4 <gis'\1>4 <cis'\2>4 | <a,\4>4 <a'\1>8 <gis'\1>8 <fis'\1>4 | <b,\4 dis\3 b\2 fis'\1>4 <gis'\1>8 <fis'\1>8 <dis'\2>4 | <e'\1>4 <cis'\2>4 <dis'\2>4 | <e'\1>4 <b,\4 e\3 b\2 gis'\1>2 | \bar "|."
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
