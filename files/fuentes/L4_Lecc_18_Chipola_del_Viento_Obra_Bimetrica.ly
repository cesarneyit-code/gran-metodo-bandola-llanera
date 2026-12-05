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
      instrumentName = \markup { \bold \normalsize "18" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 80
        \key a \major
        \time 6/8
        a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A (6/8)" } cis'8-3_\markup { \italic \bold "m↑" } a'8-4_\markup { \italic \bold "c↑>" } e8-1\downbow a8_\markup { \italic \bold "m↑" } gis'8-3_\markup { \italic \bold "c↑>" } | <d' b'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "D → E7 (3/4)" } <cis' a'>4_\markup { \tiny \italic \bold "P+a↑" } <b gis'>4_\markup { \tiny \italic \bold "P+a↑" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A (Pos. IX)" } fis'8-1_\markup { \italic \bold "m↑" } cis''8-2_\markup { \italic \bold "c↑>" } e''8-4\downbow-> d''8-2\upbow cis''8-1\downbow | <d' b'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "E7 → A (3/4)" } <b gis'>4_\markup { \tiny \italic \bold "P+a↑" } <cis' a'>4_\markup { \tiny \italic \bold "P+a↑" } | \break fis8-3\downbow^\markup { \sans \bold \small "F#m → B7 (6/8)" } cis'8-3\downbow fis'8-1\upbow b,8-2\downbow dis8-1\downbow fis'8-3\upbow | b,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "E7 (3/4 Hemiola)" } e4-1\downbow^\markup { \tiny \italic "ap." } gis'4-3_\markup { \italic \bold "c↑>" } | d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D → E7 (6/8)" } a'8-4_\markup { \italic \bold "c↑>" } fis'8-1_\markup { \italic \bold "a↑" } gis'8-3\downbow fis'8-1\upbow e'8\downbow | cis'4-3\downbow^\markup { \sans \bold \small "A" } a,4\downbow^\markup { \tiny \italic "ap." } <a, e cis' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <a,\4>8 <cis'\2>8 <a'\1>8 <e\3>8 <a\2>8 <gis'\1>8 | <d'\2 b'\1>4 <cis'\2 a'\1>4 <b\2 gis'\1>4 | <a,\4>8 <fis'\2>8 <cis''\1>8 <e''\1>8 <d''\1>8 <cis''\1>8 | <d'\2 b'\1>4 <b\2 gis'\1>4 <cis'\2 a'\1>4 | <fis\3>8 <cis'\2>8 <fis'\1>8 <b,\4>8 <dis\3>8 <fis'\1>8 | <b,\4>4 <e\3>4 <gis'\1>4 | <d\3>8 <a'\1>8 <fis'\1>8 <gis'\1>8 <fis'\1>8 <e'\1>8 | <cis'\2>4 <a,\4>4 <a,\4 e\3 cis'\2 a'\1>4 | \bar "|."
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
