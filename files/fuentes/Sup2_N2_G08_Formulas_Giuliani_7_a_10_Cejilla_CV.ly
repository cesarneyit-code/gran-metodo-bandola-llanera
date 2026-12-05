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
        d8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Fórm. 7: Dm(CV)" } a'8-1_\markup { \italic \bold "c↑" } f'8-4_\markup { \italic \bold "a↑" } a8-3_\markup { \italic \bold "m↑" } f'8-4_\markup { \italic \bold "a↑" } a'8-1_\markup { \italic \bold "c↑" } | d8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Gm(CV)" } bes'8-2_\markup { \italic \bold "c↑" } d'8-1_\markup { \italic \bold "a↑" } g8-1_\markup { \italic \bold "m↑" } d'8-1_\markup { \italic \bold "a↑" } bes'8-2_\markup { \italic \bold "c↑" } | cis8-1\downbow^\markup { \sans \bold \small "Fórm. 8: A7(IV)" } cis'8-1_\markup { \italic \bold "a↑" } g8-2_\markup { \italic \bold "m↑" } a'8-3_\markup { \italic \bold "c↑" } g8-2_\markup { \italic \bold "m↑" } cis'8-1_\markup { \italic \bold "a↑" } | d8-1\downbow^\markup { \sans \bold \small "Dm(CV)" } f'8-4_\markup { \italic \bold "a↑" } a8-3_\markup { \italic \bold "m↑" } a'8-1_\markup { \italic \bold "c↑" } a8-3_\markup { \italic \bold "m↑" } f'8-4_\markup { \italic \bold "a↑" } | \break <d bes'>8_\markup { \halign #0.45 \tiny \italic \bold "P+c" }^\markup { \sans \bold \small "Fórm. 9: Gm(CV)" } g8-1_\markup { \italic \bold "m↑" } d'8-1_\markup { \italic \bold "a↑" } <d bes'>8_\markup { \halign #0.45 \tiny \italic \bold "P+c" } d'8-1_\markup { \italic \bold "a↑" } g8-1_\markup { \italic \bold "m↑" } | <cis a'>8_\markup { \halign #0.45 \tiny \italic \bold "P+c" }^\markup { \sans \bold \small "A7(IV)" } g8-2_\markup { \italic \bold "m↑" } cis'8-1_\markup { \italic \bold "a↑" } <cis a'>8_\markup { \halign #0.45 \tiny \italic \bold "P+c" } cis'8-1_\markup { \italic \bold "a↑" } g8-2_\markup { \italic \bold "m↑" } | bes,8-1\downbow^\markup { \sans \bold \small "Fórm. 10: Bb → A7" } <f c'>8_\markup { \tiny \italic \bold "m+a↑" } f'8-1_\markup { \italic \bold "c↑" } a,8\downbow <e cis'>8_\markup { \tiny \italic \bold "m+a↑" } g'8-2_\markup { \italic \bold "c↑" } | d8-1\downbow^\markup { \sans \bold \small "Dm(CV)" } <a f'>8_\markup { \tiny \italic \bold "m+a↑" } a'8-1_\markup { \italic \bold "c↑" } <d a f' a'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\4>8 <a'\1>8 <f'\2>8 <a\3>8 <f'\2>8 <a'\1>8 | <d\4>8 <bes'\1>8 <d'\2>8 <g\3>8 <d'\2>8 <bes'\1>8 | <cis\4>8 <cis'\2>8 <g\3>8 <a'\1>8 <g\3>8 <cis'\2>8 | <d\4>8 <f'\2>8 <a\3>8 <a'\1>8 <a\3>8 <f'\2>8 | <d\4 bes'\1>8 <g\3>8 <d'\2>8 <d\4 bes'\1>8 <d'\2>8 <g\3>8 | <cis\4 a'\1>8 <g\3>8 <cis'\2>8 <cis\4 a'\1>8 <cis'\2>8 <g\3>8 | <bes,\4>8 <f\3 c'\2>8 <f'\1>8 <a,\4>8 <e\3 cis'\2>8 <g'\1>8 | <d\4>8 <a\3 f'\2>8 <a'\1>8 <d\4 a\3 f'\2 a'\1>4. | \bar "|."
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
