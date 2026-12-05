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
      instrumentName = \markup { \bold \normalsize "21" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 62
        \key d \minor
        \time 6/8
        d8\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "Dm (Bajo P.M. + 1ª libre)" } f'8-1_\markup { \italic \bold "a↑" } f8-3\downbow_\markup { \tiny \italic "P.M." } f'8-1_\markup { \italic \bold "a↑" } e8-2\downbow_\markup { \tiny \italic "P.M." } f'8-1_\markup { \italic \bold "a↑" } | bes,8-1\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "Gm" } g'8-3_\markup { \italic \bold "c↑" } d8\downbow_\markup { \tiny \italic "P.M." } g'8-3_\markup { \italic \bold "c↑" } g8-4\downbow_\markup { \tiny \italic "P.M." } g'8-3_\markup { \italic \bold "c↑" } | a,8\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "A7" } e'8_\markup { \italic \bold "a↑" } cis8-4\downbow_\markup { \tiny \italic "P.M." } e'8_\markup { \italic \bold "a↑" } e8-2\downbow_\markup { \tiny \italic "P.M." } cis'8-4_\markup { \italic \bold "m↑" } | d8\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "Dm → D7" } f'8-1_\markup { \italic \bold "a↑" } f8-3\downbow_\markup { \tiny \italic "P.M." } f'8-1_\markup { \italic \bold "a↑" } fis8-3\downbow_\markup { \tiny \italic "P.M." } fis'8-1_\markup { \italic \bold "a↑" } | \break d8-1\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "Gm (CV P.M.)" } bes'8-2_\markup { \italic \bold "c↑" } g8-1\downbow_\markup { \tiny \italic "P.M." } bes'8-2_\markup { \italic \bold "c↑" } bes8-4\downbow_\markup { \tiny \italic "P.M." } bes'8-2_\markup { \italic \bold "c↑" } | d8-1\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "Dm (CV P.M.)" } a'8-1_\markup { \italic \bold "c↑" } a8-3\downbow_\markup { \tiny \italic "P.M." } a'8-1_\markup { \italic \bold "c↑" } g8-1\downbow_\markup { \tiny \italic "P.M." } a'8-1_\markup { \italic \bold "c↑" } | bes,8-1\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "Bb → A7" } f'8-1_\markup { \italic \bold "a↑" } d8\downbow_\markup { \tiny \italic "P.M." } f'8-1_\markup { \italic \bold "a↑" } a,8\downbow_\markup { \tiny \italic "P.M." } cis'8-4_\markup { \italic \bold "m↑" } | d8\downbow^\markup { \sans \bold \small "Dm (Abre sin P.M.)" } a8_\markup { \italic \bold "m↑" } f'8-1_\markup { \italic \bold "a↑" } <a, d a f'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\3>8 <f'\1>8 <f\3>8 <f'\1>8 <e\3>8 <f'\1>8 | <bes,\4>8 <g'\1>8 <d\3>8 <g'\1>8 <g\3>8 <g'\1>8 | <a,\4>8 <e'\1>8 <cis\4>8 <e'\1>8 <e\3>8 <cis'\2>8 | <d\3>8 <f'\1>8 <f\3>8 <f'\1>8 <fis\3>8 <fis'\1>8 | <d\4>8 <bes'\1>8 <g\3>8 <bes'\1>8 <bes\3>8 <bes'\1>8 | <d\4>8 <a'\1>8 <a\3>8 <a'\1>8 <g\3>8 <a'\1>8 | <bes,\4>8 <f'\1>8 <d\3>8 <f'\1>8 <a,\4>8 <cis'\2>8 | <d\3>8 <a\2>8 <f'\1>8 <a,\4 d\3 a\2 f'\1>4. | \bar "|."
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
