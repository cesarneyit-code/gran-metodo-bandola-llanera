\version "2.24.4"
#(set-global-staff-size 15.8)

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
      instrumentName = \markup { \bold \normalsize "30" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 82
        \key a \major
        \time 3/4
        r8^\markup { \sans \bold \small "A" } a'8-4\downbow gis'8-3\upbow fis'8-1\downbow e'4\downbow | cis'4-3\downbow^\markup { \sans \bold \small "F#m (CII)" } fis'8-1\downbow(^\markup { \tiny \bold "H" } a'8)-4 fis'4-1\downbow | r8^\markup { \sans \bold \small "Bm7" } fis'8-1\downbow gis'8-3\upbow a'8-4\downbow b'4-4\downbow-> | a'8-2\downbow(^\markup { \tiny \bold "P.O." }^\markup { \sans \bold \small "E7" } gis'8)-1 fis'4-1\downbow d'4-4\downbow^\markup { \tiny \italic "ap." } | \break cis'4-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A → A7" } e'8\downbow g'8-2\upbow a'4-4\downbow-> | b'4-4\downbow->^\markup { \sans \bold \small "D" } a'8-2\downbow fis'8-1\upbow d'4-4\downbow^\markup { \tiny \italic "ap." } | gis'8-3\downbow(^\markup { \tiny \bold "Mord." }^\markup { \sans \bold \small "E7" } a'16-4 gis'16)-3 fis'4-1\downbow e'4\downbow | cis'4-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A" } <cis' a'>2_\markup { \tiny \italic \bold "P+a↑" } | \break r8^\markup { \sans \bold \small "F#m → C#7" } fis'8-1\downbow a'8-4\upbow gis'8-3\downbow gis'4-3\downbow-> | a'4-4\downbow^\markup { \sans \bold \small "D → B7" } fis'4-1\downbow b'4-4\downbow-> | a'8-2\downbow^\markup { \sans \bold \small "A/E → E7" } gis'8-1\upbow fis'8-1\downbow e'8\upbow d'4-4\downbow | a'4-4\downbow->^\markup { \sans \bold \small "A" } <e cis' a'>2_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        s8 <a'\1>8 <gis'\1>8 <fis'\1>8 <e'\1>4 | <cis'\2>4 <fis'\1>8( <a'\1>8) <fis'\1>4 | s8 <fis'\1>8 <gis'\1>8 <a'\1>8 <b'\1>4 | <a'\1>8( <gis'\1>8) <fis'\1>4 <d'\2>4 | <cis'\2>4 <e'\1>8 <g'\1>8 <a'\1>4 | <b'\1>4 <a'\1>8 <fis'\1>8 <d'\2>4 | <gis'\1>8( <a'\1>16 <gis'\1>16) <fis'\1>4 <e'\1>4 | <cis'\2>4 <cis'\2 a'\1>2 | s8 <fis'\1>8 <a'\1>8 <gis'\1>8 <gis'\1>4 | <a'\1>4 <fis'\1>4 <b'\1>4 | <a'\1>8 <gis'\1>8 <fis'\1>8 <e'\1>8 <d'\2>4 | <a'\1>4 <e\3 cis'\2 a'\1>2 | \bar "|."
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
