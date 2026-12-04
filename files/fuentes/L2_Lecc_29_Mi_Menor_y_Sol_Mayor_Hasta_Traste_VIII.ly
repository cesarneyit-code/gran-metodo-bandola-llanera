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
      instrumentName = \markup { \bold \normalsize "29" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 84
        \key e \minor
        \time 3/4
        e8-1\downbow^\markup { \sans \bold \small "Em (Pos. II→V)" } fis8-3\upbow g8-4\downbow a8\upbow b8-1\downbow d'8-4\upbow | dis'8-2\downbow^\markup { \sans \bold \small "B7 (Re# = Tr.VI en 2ª)" } e'8-3\upbow a'8-1\downbow b'8-3\upbow c''4-4\downbow^\markup { \tiny \italic "ap. aire" } | b'8-3\downbow^\markup { \sans \bold \small "Am → B7" } a'8-1\upbow g'8-2\downbow fis'8-1\upbow dis'4-4\downbow | e'4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em" } <b, e b g'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <e\3>8 <fis\3>8 <g\3>8 <a\2>8 <b\2>8 <d'\2>8 | <dis'\2>8 <e'\2>8 <a'\1>8 <b'\1>8 <c''\1>4 | <b'\1>8 <a'\1>8 <g'\1>8 <fis'\1>8 <dis'\2>4 | <e'\2>4 <b,\4 e\3 b\2 g'\1>2 | \bar "|."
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
