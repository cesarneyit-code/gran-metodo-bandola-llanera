\version "2.24.4"
#(set-global-staff-size 17.8)

\paper {
  paper-width = 175\mm
  left-margin = 0\mm
  right-margin = 8\mm
  indent = 11\mm
  short-indent = 4\mm
  tagline = ##f
}

bandolaTuning = \stringTuning <a, d a e'>

\score {
  <<
    \new StaffGroup \with {
      instrumentName = \markup { \bold \normalsize "E.4" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 88
        \key d \minor
        \time 3/4
        d8\downbow^\markup { \sans \bold \small "Dm armónica (supinación 1–4)" } e8-2\upbow f8-3\downbow g8-4\upbow a8\downbow bes8-1\upbow | cis'8-4\downbow d'8-4\upbow e'8\downbow f'8-1\upbow g'8-3\downbow a'8-4\upbow | d'4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Descenso andaluz (Dm-C-Bb-A7)" } c'4-3\downbow bes4-1\downbow | a8\downbow cis'8-4\upbow d'2-4\downbow^\markup { \tiny \italic "ap." } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>8 <e\3>8 <f\3>8 <g\3>8 <a\2>8 <bes\2>8 | <cis'\2>8 <d'\2>8 <e'\1>8 <f'\1>8 <g'\1>8 <a'\1>8 | <d'\2>4 <c'\2>4 <bes\2>4 | <a\2>8 <cis'\2>8 <d'\2>2 | \bar "|."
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
