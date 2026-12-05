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
        d8-2\downbow^\markup { \sans \bold \small "Dmaj7 (CIV)" } fis8-1\downbow cis'8-1\downbow a'8-3\upbow-> cis'8-1\upbow fis8-1\upbow | fis8-4\downbow^\markup { \sans \bold \small "Bm7" } a8-2\downbow d'8-1\downbow b'8-3\upbow-> d'8-1\upbow a8-2\upbow | e8-3\downbow^\markup { \sans \bold \small "Em7" } g8-1\downbow d'8-1\downbow b'8-3\upbow-> d'8-1\upbow g8-1\upbow | cis8-1\downbow^\markup { \sans \bold \small "A7" } g8-2\downbow cis'8-1\downbow a'8-2\upbow-> cis''4-4\downbow-> | \break g8-2\downbow^\markup { \sans \bold \small "Gmaj7 (CIX)" } b8-1\downbow fis'8-1\downbow d''8-3\upbow-> fis'8-1\upbow b8-1\upbow | cis8-3\downbow^\markup { \sans \bold \small "F#m7 → B7" } e8-1\downbow a8\upbow b,8-2\downbow dis8-1\downbow fis'8-3\upbow-> | b,8-1\downbow^\markup { \sans \bold \small "Em7 → A7" } e8-1\downbow a8\upbow a,8\downbow cis'8-3_\markup { \italic \bold "m↑" } g'8-2_\markup { \italic \bold "c↑>" } | d8\downbow^\markup { \sans \bold \small "Dmaj7" } d'8-4_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "a↑" } <d fis cis' a'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\4>8 <fis\3>8 <cis'\2>8 <a'\1>8 <cis'\2>8 <fis\3>8 | <fis\4>8 <a\3>8 <d'\2>8 <b'\1>8 <d'\2>8 <a\3>8 | <e\4>8 <g\3>8 <d'\2>8 <b'\1>8 <d'\2>8 <g\3>8 | <cis\4>8 <g\3>8 <cis'\2>8 <a'\1>8 <cis''\1>4 | <g\4>8 <b\3>8 <fis'\2>8 <d''\1>8 <fis'\2>8 <b\3>8 | <cis\4>8 <e\3>8 <a\2>8 <b,\4>8 <dis\3>8 <fis'\1>8 | <b,\4>8 <e\3>8 <a\2>8 <a,\4>8 <cis'\2>8 <g'\1>8 | <d\3>8 <d'\2>8 <fis'\1>8 <d\4 fis\3 cis'\2 a'\1>4. | \bar "|."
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
