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
        \tempo 4. = 58
        \key d \major
        \time 6/8
        \mark \markup { \box \bold \small "A" } d8\downbow^\markup { \sans \bold \small "D" } a8\upbow fis'8-1\downbow a'8-4\downbow fis'8-1\upbow a8\downbow | b,8-1\downbow^\markup { \sans \bold \small "G/B" } d8\upbow b8-2\downbow g'8-3\downbow b8-2\upbow d8\downbow | a,8\downbow^\markup { \sans \bold \small "A7" } e8-1\upbow cis'8-3\downbow g'8-2\downbow e'8\upbow cis'8-3\downbow | d'8-4\downbow^\markup { \sans \bold \small "D" } a8\upbow fis8-3\downbow d4.\downbow^\markup { \tiny \italic "ap." } | \mark \markup { \box \bold \small "B" } fis'8-1\downbow^\markup { \sans \bold \small "D" } g'8-2\upbow a'8-4\downbow fis'8-1\downbow d'8-4\upbow a8\downbow | e'8\downbow^\markup { \sans \bold \small "Em" } fis'8-1\upbow g'8-2\downbow e'8\downbow b8-2\upbow e8-1\downbow | a,8\downbow^\markup { \sans \bold \small "A7" } a8\upbow cis'8-3\downbow e'8\downbow cis'8-3\upbow b8-1\downbow | d'4.-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } d4.\downbow^\markup { \tiny \italic "ap." } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\3>8 <a\2>8 <fis'\1>8 <a'\1>8 <fis'\1>8 <a\2>8 | <b,\4>8 <d\3>8 <b\2>8 <g'\1>8 <b\2>8 <d\3>8 | <a,\4>8 <e\3>8 <cis'\2>8 <g'\1>8 <e'\1>8 <cis'\2>8 | <d'\2>8 <a\2>8 <fis\3>8 <d\3>4. | <fis'\1>8 <g'\1>8 <a'\1>8 <fis'\1>8 <d'\2>8 <a\2>8 | <e'\1>8 <fis'\1>8 <g'\1>8 <e'\1>8 <b\2>8 <e\3>8 | <a,\4>8 <a\2>8 <cis'\2>8 <e'\1>8 <cis'\2>8 <b\2>8 | <d'\2>4. <d\3>4. | \bar "|."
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
