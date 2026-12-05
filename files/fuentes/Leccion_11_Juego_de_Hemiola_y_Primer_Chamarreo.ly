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
        \key d \minor
        \time 6/8
        \mark \markup { \box \bold \small "3+3" } d8\downbow^\markup { \sans \bold \small "Dm" } a8\upbow f'8-1\downbow a'8-4\downbow f'8-1\upbow a8\downbow | \mark \markup { \box \bold \small "2+2+2" } d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } <a, d a f'>4\downbow^\markup { \tiny \bold "0°/90°" } <d a f'>4\upbow | a,8\downbow^\markup { \sans \bold \small "A7 (3+3)" } e8-2\upbow cis'8-4\downbow g'8-3\downbow e'8\upbow cis'8-4\downbow | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7 (2+2+2)" } <a, e cis' g'>4\downbow^\markup { \tiny \bold "0°/90°" } <e cis' g'>4\upbow | \mark \markup { \box \bold \small "B" } g8-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Gm" } g'8-2_\markup { \italic \bold "a↑" } g8-4\downbow^\markup { \tiny \italic "ap." } g'8-2_\markup { \italic \bold "a↑" } f8-3\downbow^\markup { \tiny \italic "ap." } f'8-1_\markup { \italic \bold "a↑" } | d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } f'8-1_\markup { \italic \bold "a↑" } f8-3\downbow^\markup { \tiny \italic "ap." } f'8-1_\markup { \italic \bold "a↑" } a4\downbow^\markup { \tiny \italic "ap." } | a,8\downbow^\markup { \sans \bold \small "A7" } bes,8-1\upbow cis8-4\downbow d8\upbow e8-2\downbow a8\upbow | d'4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } <a, d a f'>2\downbow^\markup { \tiny \bold "0°/90°" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\3>8 <a\2>8 <f'\1>8 <a'\1>8 <f'\1>8 <a\2>8 | <d\3>4 <a,\4 d\3 a\2 f'\1>4 <d\3 a\2 f'\1>4 | <a,\4>8 <e\3>8 <cis'\2>8 <g'\1>8 <e'\1>8 <cis'\2>8 | <a,\4>4 <a,\4 e\3 cis'\2 g'\1>4 <e\3 cis'\2 g'\1>4 | <g\3>8 <g'\1>8 <g\3>8 <g'\1>8 <f\3>8 <f'\1>8 | <d\3>8 <f'\1>8 <f\3>8 <f'\1>8 <a\2>4 | <a,\4>8 <bes,\4>8 <cis\4>8 <d\3>8 <e\3>8 <a\2>8 | <d'\2>4 <a,\4 d\3 a\2 f'\1>2 | \bar "|."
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
