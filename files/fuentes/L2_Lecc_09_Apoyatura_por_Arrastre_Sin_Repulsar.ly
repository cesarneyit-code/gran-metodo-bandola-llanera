\version "2.24.4"
#(set-global-staff-size 15.8)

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
      instrumentName = \markup { \bold \normalsize "9" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 78
        \key d \major
        \time 3/4
        cis'8-3\downbow(^\markup { \tiny \italic "arr." }^\markup { \sans \bold \small "D (Pulsa solo la 1ª)" }\glissando d'4.)-3 fis'4-1\downbow | a'8-3\downbow(^\markup { \tiny \italic "arr." }^\markup { \sans \bold \small "G" }\glissando b'4.)-3 g'4-1\downbow | b8-1\downbow(^\markup { \tiny \italic "arr." }^\markup { \sans \bold \small "A7" }\glissando cis'4.)-1 e'4\downbow | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } cis'8-3\downbow(^\markup { \tiny \italic "arr." }\glissando d'4.)-3 | \break fis'8-1\downbow(^\markup { \tiny \italic "arr." }^\markup { \sans \bold \small "Bm → E7" }\glissando gis'4.)-1 e'4\downbow | b'8-3\downbow(^\markup { \tiny \italic "arr." }^\markup { \sans \bold \small "A7 (Clímax)" }\glissando cis''4.)-3 a'4-1\downbow | g'4-2\downbow^\markup { \sans \bold \small "G → A7" } fis'8-1\downbow e'8\upbow cis'4-3\downbow | cis'8-3\downbow(^\markup { \tiny \italic "arr." }^\markup { \sans \bold \small "D" }\glissando d'4.)-3 d4\downbow^\markup { \tiny \italic "ap." } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <cis'\2>8(\glissando <d'\2>4.) <fis'\1>4 | <a'\1>8(\glissando <b'\1>4.) <g'\1>4 | <b\2>8(\glissando <cis'\2>4.) <e'\1>4 | <d\3>4 <cis'\2>8(\glissando <d'\2>4.) | <fis'\1>8(\glissando <gis'\1>4.) <e'\1>4 | <b'\1>8(\glissando <cis''\1>4.) <a'\1>4 | <g'\1>4 <fis'\1>8 <e'\1>8 <cis'\2>4 | <cis'\2>8(\glissando <d'\2>4.) <d\3>4 | \bar "|."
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
