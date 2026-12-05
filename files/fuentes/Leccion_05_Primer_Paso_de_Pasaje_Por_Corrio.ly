\version "2.24.4"
#(set-global-staff-size 18.2)

\paper {
  paper-width = 174\mm
  left-margin = 0\mm
  right-margin = 8\mm
  indent = 13\mm
  short-indent = 5\mm
  tagline = ##f
}

bandolaTuning = \stringTuning <a, d a e'>

\score {
  <<
    \new StaffGroup \with {
      instrumentName = \markup { \bold \small "Bandola" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 88
        \key d \major
        \time 3/4
        \mark \markup { \box \bold \small "A" } r8^\markup { \sans \bold \small "D" } a8\upbow d'8-4\downbow fis'8-1\upbow a'4-4\downbow | fis'4.-1\downbow^\markup { \sans \bold \small "Bm" } e'8\upbow b4-1\downbow | r8^\markup { \sans \bold \small "Em" } e8-1\upbow a8\downbow b8-1\upbow e'4\downbow | cis'4.-3\downbow^\markup { \sans \bold \small "A7" } b8-1\upbow a4\downbow | \mark \markup { \box \bold \small "B" } b8-1\downbow^\markup { \sans \bold \small "G" } e'8\upbow g'4-2\downbow fis'4-1\downbow | fis'8-1\downbow^\markup { \sans \bold \small "D" } e'8\upbow d'4-4\downbow a4\downbow | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } b8-1\downbow cis'8-3\upbow e'8\downbow cis'8-3\upbow | d'4-4\downbow^\markup { \sans \bold \small "D" } d2\downbow^\markup { \tiny \italic "ap." } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        s8 <a\2>8 <d'\2>8 <fis'\1>8 <a'\1>4 | <fis'\1>4. <e'\1>8 <b\2>4 | s8 <e\3>8 <a\2>8 <b\2>8 <e'\1>4 | <cis'\2>4. <b\2>8 <a\2>4 | <b\2>8 <e'\1>8 <g'\1>4 <fis'\1>4 | <fis'\1>8 <e'\1>8 <d'\2>4 <a\2>4 | <a,\4>4 <b\2>8 <cis'\2>8 <e'\1>8 <cis'\2>8 | <d'\2>4 <d\3>2 | \bar "|."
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
