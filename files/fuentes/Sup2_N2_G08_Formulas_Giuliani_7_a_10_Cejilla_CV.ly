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
      instrumentName = \markup { \bold \normalsize "G.8" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 62
        \key d \minor
        \time 6/8
        d8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Fórm. 7: Dm(CV)" } a'8-1_\markup { \italic \bold "c↑" } f'8-4_\markup { \italic \bold "a↑" } a8-3_\markup { \italic \bold "m↑" } f'8-4_\markup { \italic \bold "a↑" } a'8-1_\markup { \italic \bold "c↑" } | d8-1\downbow^\markup { \sans \bold \small "Fórm. 8: Gm(CV)" } d'8-1_\markup { \italic \bold "a↑" } g8-1_\markup { \italic \bold "m↑" } bes'8-2_\markup { \italic \bold "c↑" } g8-1_\markup { \italic \bold "m↑" } d'8-1_\markup { \italic \bold "a↑" } | <cis a'>8_\markup { \halign #0.45 \tiny \italic \bold "P+c" }^\markup { \sans \bold \small "Fórm. 9: A7(IV)" } g8-2_\markup { \italic \bold "m↑" } cis'8-1_\markup { \italic \bold "a↑" } <cis a'>8_\markup { \halign #0.45 \tiny \italic \bold "P+c" } cis'8-1_\markup { \italic \bold "a↑" } g8-2_\markup { \italic \bold "m↑" } | d8-1\downbow^\markup { \sans \bold \small "Fórm. 10: Dm" } <a f'>8_\markup { \tiny \italic \bold "m+a↑" } a'8-1_\markup { \italic \bold "c↑" } <d a f' a'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\4>8 <a'\1>8 <f'\2>8 <a\3>8 <f'\2>8 <a'\1>8 | <d\4>8 <d'\2>8 <g\3>8 <bes'\1>8 <g\3>8 <d'\2>8 | <cis\4 a'\1>8 <g\3>8 <cis'\2>8 <cis\4 a'\1>8 <cis'\2>8 <g\3>8 | <d\4>8 <a\3 f'\2>8 <a'\1>8 <d\4 a\3 f'\2 a'\1>4. | \bar "|."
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
