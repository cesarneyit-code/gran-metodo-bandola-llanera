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
      instrumentName = \markup { \bold \normalsize "20" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 60
        \key d \minor
        \time 6/8
        d8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Gm (CV: Ancla en Sib4)" } bes'8-2_\markup { \italic \bold "c↑" } g8-1\downbow^\markup { \tiny \italic "ap." } bes'8-2_\markup { \italic \bold "c↑" } bes8-4\downbow^\markup { \tiny \italic "ap." } bes'8-2_\markup { \italic \bold "c↑" } | d8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm (CV: Ancla en La4)" } a'8-1_\markup { \italic \bold "c↑" } a8-3\downbow^\markup { \tiny \italic "ap." } a'8-1_\markup { \italic \bold "c↑" } f'8-4\downbow a'8-1_\markup { \italic \bold "c↑" } | cis8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7 (Pos. IV)" } a'8-3_\markup { \italic \bold "c↑" } g8-2\downbow^\markup { \tiny \italic "ap." } a'8-3_\markup { \italic \bold "c↑" } cis'8-1\downbow a'8-3_\markup { \italic \bold "c↑" } | d8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm → D7/F#" } a'8-1_\markup { \italic \bold "c↑" } a8-3\downbow^\markup { \tiny \italic "ap." } a'8-1_\markup { \italic \bold "c↑" } fis8-1\downbow^\markup { \tiny \italic "ap." } c''8-4_\markup { \italic \bold "c↑" } | \break d8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Gm (CV)" } bes'8-2_\markup { \italic \bold "c↑" } bes8-4\downbow^\markup { \tiny \italic "ap." } bes'8-2_\markup { \italic \bold "c↑" } f'8-4\downbow bes'8-2_\markup { \italic \bold "c↑" } | f8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm/F (Pos. III)" } a'8-3_\markup { \italic \bold "c↑" } c'8-1\downbow a'8-3_\markup { \italic \bold "c↑" } f8-1\downbow^\markup { \tiny \italic "ap." } a'8-3_\markup { \italic \bold "c↑" } | bes,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bb → A7" } f'8-1_\markup { \italic \bold "c↑" } f8-3\downbow^\markup { \tiny \italic "ap." } f'8-1_\markup { \italic \bold "c↑" } a,8\downbow^\markup { \tiny \italic "ap." } cis'8-4_\markup { \italic \bold "a↑" } | d8\downbow^\markup { \sans \bold \small "Dm" } a8_\markup { \italic \bold "m↑" } f'8-1_\markup { \italic \bold "a↑" } <a, d a f'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\4>8 <bes'\1>8 <g\3>8 <bes'\1>8 <bes\3>8 <bes'\1>8 | <d\4>8 <a'\1>8 <a\3>8 <a'\1>8 <f'\2>8 <a'\1>8 | <cis\4>8 <a'\1>8 <g\3>8 <a'\1>8 <cis'\2>8 <a'\1>8 | <d\4>8 <a'\1>8 <a\3>8 <a'\1>8 <fis\3>8 <c''\1>8 | <d\4>8 <bes'\1>8 <bes\3>8 <bes'\1>8 <f'\2>8 <bes'\1>8 | <f\3>8 <a'\1>8 <c'\2>8 <a'\1>8 <f\3>8 <a'\1>8 | <bes,\4>8 <f'\1>8 <f\3>8 <f'\1>8 <a,\4>8 <cis'\2>8 | <d\3>8 <a\2>8 <f'\1>8 <a,\4 d\3 a\2 f'\1>4. | \bar "|."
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
