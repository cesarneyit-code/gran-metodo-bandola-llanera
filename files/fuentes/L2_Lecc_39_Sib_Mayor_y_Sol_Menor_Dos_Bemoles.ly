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
      instrumentName = \markup { \bold \normalsize "39" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 82
        \key bes \major
        \time 3/4
        bes,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bb (Pos. I→III)" } d8\downbow f8-3\upbow bes4-1\downbow | g4-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Eb (Pos. III: Mib=Tr.6 en 2ª)" } ees'4-4\downbow g'4-1\downbow | f4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "F7 (CIII)" } c'8-1\downbow a'8-3\upbow f'4^\markup { \tiny \bold "-1" }\downbow | bes4-1\downbow^\markup { \sans \bold \small "Bb" } <bes, d bes f'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \break d4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Gm (CV)" } <g d' bes'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } a'4-1\downbow | c4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Cm (Pos. III)" } ees'8-4\downbow d'8-3\upbow c'4-1\downbow | fis4-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D7 (Fa# sensible)" } c'8-1\downbow a'8-4\upbow fis'4^\markup { \tiny \bold "-1" }\downbow | g4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Gm → Bb" } <bes, d bes f'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <bes,\4>4 <d\3>8 <f\3>8 <bes\2>4 | <g\3>4 <ees'\2>4 <g'\1>4 | <f\3>4 <c'\2>8 <a'\1>8 <f'\1>4 | <bes\2>4 <bes,\4 d\3 bes\2 f'\1>2 | <d\4>4 <g\3 d'\2 bes'\1>4 <a'\1>4 | <c\4>4 <ees'\2>8 <d'\2>8 <c'\2>4 | <fis\3>4 <c'\2>8 <a'\1>8 <fis'\1>4 | <g\3>4 <bes,\4 d\3 bes\2 f'\1>2 | \bar "|."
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
