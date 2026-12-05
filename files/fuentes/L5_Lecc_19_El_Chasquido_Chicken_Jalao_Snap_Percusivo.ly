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
      instrumentName = \markup { \bold \normalsize "19" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 78
        \key d \major
        \time 6/8
        d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } fis'8-1_\markup { \italic \bold "a↑!" } a8_\markup { \italic \bold "m↑" } fis8-3\downbow^\markup { \tiny \italic "ap." } a'8-4_\markup { \italic \bold "a↑!" } a8_\markup { \italic \bold "m↑" } | g8-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G" } g'8-2_\markup { \italic \bold "a↑!" } a8_\markup { \italic \bold "m↑" } d8-1\downbow^\markup { \tiny \italic "ap." } b'8-4_\markup { \italic \bold "a↑!" } d'8-2_\markup { \italic \bold "m↑" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } g'8-2_\markup { \italic \bold "a↑!" } cis'8-3_\markup { \italic \bold "m↑" } e8-1\downbow^\markup { \tiny \italic "ap." } e'8_\markup { \italic \bold "a↑!" } cis'8-3_\markup { \italic \bold "m↑!" } | d8\downbow^\markup { \sans \bold \small "D" } d'8-4_\markup { \italic \bold "m↑!" } fis'8-1_\markup { \italic \bold "a↑" } d'4.-4\downbow^\markup { \tiny \italic "ap." } | \break b,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bm → E7" } fis'8-1_\markup { \italic \bold "a↑!" } b8-1_\markup { \italic \bold "m↑" } b,8-1\downbow^\markup { \tiny \italic "ap." } gis'8-3_\markup { \italic \bold "a↑!" } b8-1_\markup { \italic \bold "m↑" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } a'8-4_\markup { \italic \bold "a↑!" } cis'8-3_\markup { \italic \bold "m↑" } g'8-2\downbow fis'8-1\upbow e'8\downbow | d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D → G → A7" } fis'8-1_\markup { \italic \bold "a↑!" } g8-4\downbow^\markup { \tiny \italic "ap." } g'8-2_\markup { \italic \bold "a↑!" } a,8\downbow^\markup { \tiny \italic "ap." } cis'8-3_\markup { \italic \bold "m↑!" } | d8\downbow^\markup { \sans \bold \small "D" } d'8-4_\markup { \italic \bold "m↑!" } fis'8-1_\markup { \italic \bold "a↑!" } <d a fis'>4._\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\3>8 <fis'\1>8 <a\2>8 <fis\3>8 <a'\1>8 <a\2>8 | <g\3>8 <g'\1>8 <a\2>8 <d\4>8 <b'\1>8 <d'\2>8 | <a,\4>8 <g'\1>8 <cis'\2>8 <e\3>8 <e'\1>8 <cis'\2>8 | <d\3>8 <d'\2>8 <fis'\1>8 <d'\2>4. | <b,\4>8 <fis'\1>8 <b\2>8 <b,\4>8 <gis'\1>8 <b\2>8 | <a,\4>8 <a'\1>8 <cis'\2>8 <g'\1>8 <fis'\1>8 <e'\1>8 | <d\3>8 <fis'\1>8 <g\3>8 <g'\1>8 <a,\4>8 <cis'\2>8 | <d\3>8 <d'\2>8 <fis'\1>8 <d\3 a\2 fis'\1>4. | \bar "|."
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
