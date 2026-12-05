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
      instrumentName = \markup { \bold \normalsize "16" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 78
        \key a \major
        \time 3/4
        a,4\downbow^\markup { \sans \bold \small "A" } b,8-1\downbow cis8-3\upbow d4\downbow^\markup { \tiny \italic "ap." } | e8-1\downbow^\markup { \sans \bold \small "D → E7" } fis8-3\upbow gis4-4\downbow^\markup { \tiny \italic "ap." } a4\downbow | b8-1\downbow^\markup { \sans \bold \small "A (CII)" } cis'8-3\upbow e'8\downbow fis'8-1\upbow gis'4-3\downbow-> | a'4-4\downbow->^\markup { \sans \bold \small "E7 → A" } gis'8-3\downbow fis'8-1\upbow a'4-4\downbow-> | \break <cis fis a fis'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "F#m (CII)" } a'4-4_\markup { \italic \bold "c↑>" } fis'4-1_\markup { \italic \bold "a↑" } | b,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bm → E7" } fis'8-1\downbow e'8\upbow d'4-4\downbow^\markup { \tiny \italic "ap." } | cis'4-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A → E7" } e'8\downbow gis'8-3\upbow fis'4-1\downbow | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A" } <a, e cis' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <a,\4>4 <b,\4>8 <cis\4>8 <d\3>4 | <e\3>8 <fis\3>8 <gis\3>4 <a\2>4 | <b\2>8 <cis'\2>8 <e'\1>8 <fis'\1>8 <gis'\1>4 | <a'\1>4 <gis'\1>8 <fis'\1>8 <a'\1>4 | <cis\4 fis\3 a\2 fis'\1>4 <a'\1>4 <fis'\1>4 | <b,\4>4 <fis'\1>8 <e'\1>8 <d'\2>4 | <cis'\2>4 <e'\1>8 <gis'\1>8 <fis'\1>4 | <a,\4>4 <a,\4 e\3 cis'\2 a'\1>2 | \bar "|."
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
