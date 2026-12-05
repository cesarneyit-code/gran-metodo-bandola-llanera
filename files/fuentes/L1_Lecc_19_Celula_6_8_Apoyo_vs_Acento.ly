\version "2.24.4"
#(set-global-staff-size 15.8)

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
      instrumentName = \markup { \bold \normalsize "19" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 56
        \key d \major
        \time 6/8
        d8\downbow->^\markup { \sans \bold \small "3+3 en un orden" } d8\upbow d8\downbow a8\downbow-> a8\upbow a8\downbow | a,8\downbow->^\markup { \sans \bold \small "Vecina (>) vs Bordón (ap.)" } d8\upbow d8\downbow a,4.\downbow^\markup { \tiny \italic "ap." } | d8\downbow->^\markup { \sans \bold \small "Cruce libre (3ª–2ª–1ª)" } a8\upbow e'8\downbow a8\downbow-> d8\upbow a,8\downbow | e8-1\downbow->^\markup { \sans \bold \small "Reposo en V" } a8\upbow cis'8-3\downbow a,4.\downbow^\markup { \tiny \italic "ap." } | \break d8\downbow->^\markup { \sans \bold \small "D (Seis)" } a8\upbow fis'8-1\downbow a'8-4\downbow-> fis'8-1\upbow a8\downbow | b,8-1\downbow->^\markup { \sans \bold \small "G/B" } d8\upbow b8-2\downbow d'8-4\downbow-> b8-2\upbow d8\downbow | a,8\downbow->^\markup { \sans \bold \small "A7" } e8-1\upbow cis'8-3\downbow a8\downbow-> e8-1\upbow cis8-3\downbow^\markup { \tiny \italic "ap." } | d4.\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D (cierre ap.)" } d'4.-4\downbow^\markup { \tiny \italic "ap." } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\3>8 <d\3>8 <d\3>8 <a\2>8 <a\2>8 <a\2>8 | <a,\4>8 <d\3>8 <d\3>8 <a,\4>4. | <d\3>8 <a\2>8 <e'\1>8 <a\2>8 <d\3>8 <a,\4>8 | <e\3>8 <a\2>8 <cis'\2>8 <a,\4>4. | <d\3>8 <a\2>8 <fis'\1>8 <a'\1>8 <fis'\1>8 <a\2>8 | <b,\4>8 <d\3>8 <b\2>8 <d'\2>8 <b\2>8 <d\3>8 | <a,\4>8 <e\3>8 <cis'\2>8 <a\2>8 <e\3>8 <cis\4>8 | <d\3>4. <d'\2>4. | \bar "|."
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
