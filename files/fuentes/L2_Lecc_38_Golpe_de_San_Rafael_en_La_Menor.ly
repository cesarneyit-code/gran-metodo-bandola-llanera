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
      instrumentName = \markup { \bold \normalsize "38" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 64
        \key a \minor
        \time 6/8
        a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Am (Jalao)" } a'8-4_\markup { \italic \bold "c↑" } e8-1\downbow^\markup { \tiny \italic "ap." } a'8-4_\markup { \italic \bold "c↑" } c'8-2\downbow a'8-4_\markup { \italic \bold "c↑" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Am → A7" } a'8-4_\markup { \italic \bold "c↑" } e8-1\downbow^\markup { \tiny \italic "ap." } g'8-2_\markup { \italic \bold "c↑" } cis'8-3\downbow a'8-4_\markup { \italic \bold "c↑" } | d8\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "Dm (P.M.)" } f'8-1_\markup { \italic \bold "a↑" } f8-3\downbow_\markup { \tiny \italic "P.M." } f'8-1_\markup { \italic \bold "a↑" } e8-2\downbow_\markup { \tiny \italic "P.M." } e'8_\markup { \italic \bold "a↑" } | b,8-2\downbow->^\markup { \sans \bold \small "E7" } d8\upbow b8-2\downbow gis'4.-4\downbow-> | \break a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Am (Pos. V)" } c''8-4_\markup { \italic \bold "c↑" } d'8-1\downbow c''8-4_\markup { \italic \bold "c↑" } a'8-1\downbow b'8-3\upbow | g8-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G → F" } g'8-2_\markup { \italic \bold "c↑" } a8\downbow f8-3\downbow^\markup { \tiny \italic "ap." } f'8-1_\markup { \italic \bold "a↑" } a8_\markup { \italic \bold "m↑" } | b,8-1\downbow->^\markup { \sans \bold \small "E7 (Baixaria)" } d8\upbow e8-2\downbow gis'8-4\downbow-> fis'8-1\upbow e'8\downbow | c'8-2\downbow(^\markup { \tiny \bold "P.O." }^\markup { \sans \bold \small "Am" } a8) e8-1\downbow <a, e c' a'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <a,\4>8 <a'\1>8 <e\3>8 <a'\1>8 <c'\2>8 <a'\1>8 | <a,\4>8 <a'\1>8 <e\3>8 <g'\1>8 <cis'\2>8 <a'\1>8 | <d\3>8 <f'\1>8 <f\3>8 <f'\1>8 <e\3>8 <e'\1>8 | <b,\4>8 <d\3>8 <b\2>8 <gis'\1>4. | <a,\4>8 <c''\1>8 <d'\2>8 <c''\1>8 <a'\1>8 <b'\1>8 | <g\3>8 <g'\1>8 <a\2>8 <f\3>8 <f'\1>8 <a\2>8 | <b,\4>8 <d\3>8 <e\3>8 <gis'\1>8 <fis'\1>8 <e'\1>8 | <c'\2>8( <a\2>8) <e\3>8 <a,\4 e\3 c'\2 a'\1>4. | \bar "|."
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
