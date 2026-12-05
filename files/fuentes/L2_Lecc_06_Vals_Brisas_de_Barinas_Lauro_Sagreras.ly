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
      instrumentName = \markup { \bold \normalsize "6" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 84
        \key d \major
        \time 3/4
        << \new Voice { \voiceOne r4^\markup { \sans \bold \small "D" } fis'8-1\downbow a'8^\markup { \tiny \bold "-1" }\upbow cis''4-3\downbow-> | \voiceOne b'4.-1\downbow^\markup { \sans \bold \small "Bm" } a'8^\markup { \tiny \bold "-1" }\upbow e'4-3\downbow^\markup { \circle \tiny \bold "2" } | \voiceOne r4^\markup { \sans \bold \small "Em (Pos. III)" } g'8-1\downbow a'8-3\upbow b'4-4\downbow | \voiceOne a'4-2\downbow(^\markup { \tiny \bold "P.O." }^\markup { \sans \bold \small "A7" } g'4)-1 cis'4-2\downbow | \break \voiceOne d'4-2\downbow^\markup { \circle \tiny \bold "2" }^\markup { \sans \bold \small "D/F#" } <e' cis''>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } <d' b'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } | \voiceOne <b g'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" }^\markup { \sans \bold \small "G" } g'8-2\downbow(^\markup { \tiny \bold "H" } a'8)-4 g'4-2\downbow | \voiceOne cis'8-3\downbow^\markup { \sans \bold \small "A7" } b8-1\upbow a4\downbow e'4_\markup { \italic \bold "a↑" } | \voiceOne <a fis'>2._\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "D" } | \bar "|." } \new Voice { \voiceTwo d2.\downbow^\markup { \tiny \italic "ap." } | \voiceTwo b,2.-1\downbow^\markup { \tiny \italic "ap." } | \voiceTwo e2.-1\downbow^\markup { \tiny \italic "ap." } | \voiceTwo a,2.\downbow^\markup { \tiny \italic "ap." } | \voiceTwo fis2.-1\downbow^\markup { \tiny \italic "ap." } | \voiceTwo g2.-3\downbow^\markup { \tiny \italic "ap." } | \voiceTwo a,2.\downbow^\markup { \tiny \italic "ap." } | \voiceTwo d2.\downbow^\markup { \tiny \italic "ap." } | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { s4 <fis'\1>8 <a'\1>8 <cis''\1>4 | <b'\1>4. <a'\1>8 <e'\2>4 | s4 <g'\1>8 <a'\1>8 <b'\1>4 | <a'\1>4( <g'\1>4) <cis'\2>4 | <d'\2>4 <e'\2 cis''\1>4 <d'\2 b'\1>4 | <b\2 g'\1>4 <g'\1>8( <a'\1>8) <g'\1>4 | <cis'\2>8 <b\2>8 <a\2>4 <e'\1>4 | <a\2 fis'\1>2. | \bar "|." } \new TabVoice { <d\3>2. | <b,\4>2. | <e\3>2. | <a,\4>2. | <fis\3>2. | <g\3>2. | <a,\4>2. | <d\3>2. | } >>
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
