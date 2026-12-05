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
      instrumentName = \markup { \bold \normalsize "G.16" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 74
        \key d \major
        \time 6/8
        fis8-3\downbow^\markup { \sans \bold \small "D (Outside)" } a8\upbow fis8-3\downbow d'8-4\upbow d'8-4\downbow fis'8-1\upbow | g'8-2\downbow^\markup { \sans \bold \small "G (Inside)" } a8\upbow a'8-4\downbow a8\upbow b'8-4\downbow-> d'8-1\upbow | a,8\downbow^\markup { \sans \bold \small "A7 (Crosspicking)" } e8-1\downbow cis'8-3\upbow e8-1\downbow g'8-2\upbow cis'8-3\downbow | d8\downbow^\markup { \sans \bold \small "D" } a8\downbow fis'8-1\upbow d'4.-4\downbow^\markup { \tiny \italic "ap." } | \break b,8-1\downbow^\markup { \sans \bold \small "Bm" } fis8-3\downbow b8-1\upbow fis8-3\downbow a'8-4\upbow b8-1\downbow | e8-1\downbow^\markup { \sans \bold \small "Em → A7" } a8\upbow g'8-2\downbow a8\upbow cis'8-3\downbow e'8\upbow | d8\downbow^\markup { \sans \bold \small "D → G → A7" } fis'8-1\upbow g8-4\downbow g'8-2\upbow a,8\downbow cis'8-3\upbow | d8\downbow^\markup { \sans \bold \small "D" } d'8-4_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "a↑" } <d fis d' a'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <fis\3>8 <a\2>8 <fis\3>8 <d'\2>8 <d'\2>8 <fis'\1>8 | <g'\1>8 <a\2>8 <a'\1>8 <a\2>8 <b'\1>8 <d'\2>8 | <a,\4>8 <e\3>8 <cis'\2>8 <e\3>8 <g'\1>8 <cis'\2>8 | <d\3>8 <a\2>8 <fis'\1>8 <d'\2>4. | <b,\4>8 <fis\3>8 <b\2>8 <fis\3>8 <a'\1>8 <b\2>8 | <e\3>8 <a\2>8 <g'\1>8 <a\2>8 <cis'\2>8 <e'\1>8 | <d\3>8 <fis'\1>8 <g\3>8 <g'\1>8 <a,\4>8 <cis'\2>8 | <d\3>8 <d'\2>8 <fis'\1>8 <d\4 fis\3 d'\2 a'\1>4. | \bar "|."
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
