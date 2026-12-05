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
      instrumentName = \markup { \bold \normalsize "26" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 58
        \key d \major
        \time 2/4
        d16\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } fis'16-1_\markup { \italic \bold "c↑" } fis'16-1_\markup { \italic \bold "a↑" } fis'16-1_\markup { \italic \bold "m↑" } a,16\downbow^\markup { \tiny \italic "ap." } fis'16-1_\markup { \italic \bold "c↑" } fis'16-1_\markup { \italic \bold "a↑" } fis'16-1_\markup { \italic \bold "m↑" } | d16\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G/D" } g'16-2_\markup { \italic \bold "c↑" } g'16-2_\markup { \italic \bold "a↑" } g'16-2_\markup { \italic \bold "m↑" } g16-4\downbow^\markup { \tiny \italic "ap." } g'16-2_\markup { \italic \bold "c↑" } g'16-2_\markup { \italic \bold "a↑" } g'16-2_\markup { \italic \bold "m↑" } | fis16-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D/F#" } a'16-4_\markup { \italic \bold "c↑" } a'16-4_\markup { \italic \bold "a↑" } a'16-4_\markup { \italic \bold "m↑" } d16\downbow^\markup { \tiny \italic "ap." } fis'16-1_\markup { \italic \bold "c↑" } fis'16-1_\markup { \italic \bold "a↑" } fis'16-1_\markup { \italic \bold "m↑" } | a,16\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } e'16_\markup { \italic \bold "c↑" } e'16_\markup { \italic \bold "a↑" } e'16_\markup { \italic \bold "m↑" } cis16-3\downbow^\markup { \tiny \italic "ap." } e'16_\markup { \italic \bold "c↑" } e'16_\markup { \italic \bold "a↑" } e'16_\markup { \italic \bold "m↑" } | \break b,16-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bm" } fis'16-1_\markup { \italic \bold "c↑" } fis'16-1_\markup { \italic \bold "a↑" } fis'16-1_\markup { \italic \bold "m↑" } fis16-3\downbow^\markup { \tiny \italic "ap." } a'16-4_\markup { \italic \bold "c↑" } a'16-4_\markup { \italic \bold "a↑" } a'16-4_\markup { \italic \bold "m↑" } | e16-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em" } g'16-2_\markup { \italic \bold "c↑" } g'16-2_\markup { \italic \bold "a↑" } g'16-2_\markup { \italic \bold "m↑" } b,16-1\downbow^\markup { \tiny \italic "ap." } e'16_\markup { \italic \bold "c↑" } e'16_\markup { \italic \bold "a↑" } e'16_\markup { \italic \bold "m↑" } | a,16\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } g'16-2_\markup { \italic \bold "c↑" } g'16-2_\markup { \italic \bold "a↑" } g'16-2_\markup { \italic \bold "m↑" } e16-1\downbow cis'16-3_\markup { \italic \bold "c↑" } cis'16-3_\markup { \italic \bold "a↑" } cis'16-3_\markup { \italic \bold "m↑" } | d16\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } fis'16-1_\markup { \italic \bold "c↑" } fis'16-1_\markup { \italic \bold "a↑" } fis'16-1_\markup { \italic \bold "m↑" } <d a fis'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 2/4
        <d\3>16 <fis'\1>16 <fis'\1>16 <fis'\1>16 <a,\4>16 <fis'\1>16 <fis'\1>16 <fis'\1>16 | <d\3>16 <g'\1>16 <g'\1>16 <g'\1>16 <g\3>16 <g'\1>16 <g'\1>16 <g'\1>16 | <fis\3>16 <a'\1>16 <a'\1>16 <a'\1>16 <d\3>16 <fis'\1>16 <fis'\1>16 <fis'\1>16 | <a,\4>16 <e'\1>16 <e'\1>16 <e'\1>16 <cis\4>16 <e'\1>16 <e'\1>16 <e'\1>16 | <b,\4>16 <fis'\1>16 <fis'\1>16 <fis'\1>16 <fis\3>16 <a'\1>16 <a'\1>16 <a'\1>16 | <e\3>16 <g'\1>16 <g'\1>16 <g'\1>16 <b,\4>16 <e'\1>16 <e'\1>16 <e'\1>16 | <a,\4>16 <g'\1>16 <g'\1>16 <g'\1>16 <e\3>16 <cis'\2>16 <cis'\2>16 <cis'\2>16 | <d\3>16 <fis'\1>16 <fis'\1>16 <fis'\1>16 <d\3 a\2 fis'\1>4 | \bar "|."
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
