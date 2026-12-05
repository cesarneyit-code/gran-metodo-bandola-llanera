\version "2.24.4"
#(set-global-staff-size 17.6)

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
      instrumentName = \markup { \bold \normalsize "33" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 60
        \key d \major
        \time 6/8
        b8-4\downbow^\markup { \circle \tiny \bold "3" }^\markup { \sans \bold \small "D (3ª pisada + 2ª aire + 1ª aire)" } a8_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "a↑" } a8-2\downbow^\markup { \circle \tiny \bold "3" } a8_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "a↑" } | d8-1\downbow^\markup { \sans \bold \small "G/D" } fis'8-4\downbow^\markup { \circle \tiny \bold "2" } e'8_\markup { \italic \bold "a↑" } e'8-2\downbow^\markup { \circle \tiny \bold "2" } e'8_\markup { \italic \bold "a↑" } d'8-1_\markup { \italic \bold "m↑" } | g8-1\downbow^\markup { \circle \tiny \bold "3" }^\markup { \sans \bold \small "Em7 → A7" } a8_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "a↑" } a,8\downbow^\markup { \tiny \italic "ap." } cis'8-1_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "a↑" } | d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D → D7" } e'8-3\downbow^\markup { \circle \tiny \bold "2" } e'8_\markup { \italic \bold "a↑" } fis8-1\downbow c'8-1_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "a↑" } | \break g8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G (Cascada alta)" } fis'8-4\downbow^\markup { \circle \tiny \bold "2" } e'8_\markup { \italic \bold "a↑" } g'8-4\downbow^\markup { \circle \tiny \bold "2" } e'8_\markup { \italic \bold "a↑" } e'8-1\downbow^\markup { \circle \tiny \bold "2" } | fis8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D/F#" } e'8-4\downbow^\markup { \circle \tiny \bold "2" } e'8_\markup { \italic \bold "a↑" } d'8-2\downbow^\markup { \circle \tiny \bold "2" } e'8_\markup { \italic \bold "a↑" } fis'8-1_\markup { \italic \bold "a↑" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } a8-3\downbow^\markup { \circle \tiny \bold "3" } a8_\markup { \italic \bold "m↑" } cis'8-1\downbow^\markup { \circle \tiny \bold "2" } e'8_\markup { \italic \bold "a↑" } g'8-2_\markup { \italic \bold "c↑" } | d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } e'8-3\downbow^\markup { \circle \tiny \bold "2" } fis'8-1_\markup { \italic \bold "a↑" } <d a fis'>4._\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <b\3>8 <a\2>8 <e'\1>8 <a\3>8 <a\2>8 <e'\1>8 | <d\4>8 <fis'\2>8 <e'\1>8 <e'\2>8 <e'\1>8 <d'\2>8 | <g\3>8 <a\2>8 <e'\1>8 <a,\4>8 <cis'\2>8 <e'\1>8 | <d\3>8 <e'\2>8 <e'\1>8 <fis\3>8 <c'\2>8 <fis'\1>8 | <g\3>8 <fis'\2>8 <e'\1>8 <g'\2>8 <e'\1>8 <e'\2>8 | <fis\3>8 <e'\2>8 <e'\1>8 <d'\2>8 <e'\1>8 <fis'\1>8 | <a,\4>8 <a\3>8 <a\2>8 <cis'\2>8 <e'\1>8 <g'\1>8 | <d\3>8 <e'\2>8 <fis'\1>8 <d\3 a\2 fis'\1>4. | \bar "|."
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
