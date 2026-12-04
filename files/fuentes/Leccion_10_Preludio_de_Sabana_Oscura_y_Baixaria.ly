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
        \key d \minor
        \time 3/4
        \mark \markup { \box \bold \small "A" } d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } f4-3\downbow a4\downbow | d'2-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } a4\downbow | cis'4-4\downbow^\markup { \sans \bold \small "A7" } bes4-1\downbow a4\downbow | d8\downbow^\markup { \sans \bold \small "Dm (Baixaria→Gm)" } f8-3\upbow e8-2\downbow d8\upbow c4-3\downbow | \mark \markup { \box \bold \small "B" } bes,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Gm/Bb" } d4\downbow g4-4\downbow | f4-3\downbow^\markup { \sans \bold \small "Dm" } e8-2\downbow d8\upbow a4\downbow | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } bes,8-1\downbow cis8-4\upbow d8\downbow e8-2\upbow | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D7 (Baixaria 7ª→Gm)" } c4-3\downbow fis4-4\downbow | \mark \markup { \box \bold \small "C" } g4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Gm" } bes8-1\downbow e'8\upbow g'4-3\downbow | f'4-1\downbow^\markup { \sans \bold \small "Dm" } e'4\downbow d'4-4\downbow | cis'8-4\downbow^\markup { \sans \bold \small "A7" } bes8-1\upbow a4\downbow cis4-4\downbow | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } <d d a f'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>4 <f\3>4 <a\2>4 | <d'\2>2 <a\2>4 | <cis'\2>4 <bes\2>4 <a\2>4 | <d\3>8 <f\3>8 <e\3>8 <d\3>8 <c\4>4 | <bes,\4>4 <d\3>4 <g\3>4 | <f\3>4 <e\3>8 <d\3>8 <a\2>4 | <a,\4>4 <bes,\4>8 <cis\4>8 <d\3>8 <e\3>8 | <d\3>4 <c\4>4 <fis\3>4 | <g\3>4 <bes\2>8 <e'\1>8 <g'\1>4 | <f'\1>4 <e'\1>4 <d'\2>4 | <cis'\2>8 <bes\2>8 <a\2>4 <cis\4>4 | <d\3>4 <d\4 d\3 a\2 f'\1>2 | \bar "|."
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
