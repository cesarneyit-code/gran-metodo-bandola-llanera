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
      instrumentName = \markup { \bold \normalsize "E.9" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 86
        \key d \minor
        \time 3/4
        d8\downbow^\markup { \sans \bold \small "Dm melódica (Si♮ y Do# al subir)" } e8-1\upbow f8-2\downbow g8-4\upbow a8\downbow b8-1\upbow | cis'8-3\downbow^\markup { \sans \bold \small "Pos. V" } d'8-4\upbow e'8\downbow f'8-1\upbow a'8^\markup { \tiny \bold "-1" }\downbow b'8-3\upbow | c''8-4\downbow^\markup { \sans \bold \small "Descenso natural (Sib y Do♮)" } bes'8-2\upbow a'8-1\downbow g'8^\markup { \tiny \bold "-1" }\upbow f'8-1\downbow e'8\upbow | d'8-4\downbow c'8-3\upbow bes8-1\downbow a8\upbow d4\downbow^\markup { \tiny \italic "ap." } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>8 <e\3>8 <f\3>8 <g\3>8 <a\2>8 <b\2>8 | <cis'\2>8 <d'\2>8 <e'\1>8 <f'\1>8 <a'\1>8 <b'\1>8 | <c''\1>8 <bes'\1>8 <a'\1>8 <g'\1>8 <f'\1>8 <e'\1>8 | <d'\2>8 <c'\2>8 <bes\2>8 <a\2>8 <d\3>4 | \bar "|."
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
