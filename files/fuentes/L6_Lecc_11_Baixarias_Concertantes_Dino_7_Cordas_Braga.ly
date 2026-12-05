\version "2.24.4"
#(set-global-staff-size 16.0)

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
      instrumentName = \markup { \bold \normalsize "11" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 76
        \key d \minor
        \time 3/4
        << \new Voice { \voiceOne <c' f'>4_\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "Dm → D7/F#" } r4 <c' fis'>4_\markup { \tiny \italic \bold "m+a↑" } | \voiceOne <d' g'>4_\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "Gm" } r4 <d' bes'>4_\markup { \tiny \italic \bold "m+a↑" } | \voiceOne <cis' e'>4_\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "A7/C# → Dm" } r4 <c' f'>4_\markup { \tiny \italic \bold "m+a↑" } | \voiceOne <bes f'>4_\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "Bb → A7" } <cis' e'>2_\markup { \tiny \italic \bold "m+a↑" } | \break \voiceOne <bes g'>4_\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "C7 → F" } r4 <c' a'>4_\markup { \tiny \italic \bold "m+a↑" } | \voiceOne <b gis'>4_\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "E7 → A7" } <cis' a'>2_\markup { \tiny \italic \bold "m+a↑" } | \voiceOne a'4-4_\markup { \italic \bold "c↑>" }^\markup { \sans \bold \small "Dm → Gm → A7" } g'4-1_\markup { \italic \bold "a↑" } cis'4-3_\markup { \italic \bold "m↑>" } | \voiceOne <a f'>4_\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "Dm" } <d' a'>2_\markup { \tiny \italic \bold "m+a↑" } | \bar "|." } \new Voice { \voiceTwo d8\downbow e8-1\upbow f8-2\downbow fis4.-3\downbow | \voiceTwo g4-2\downbow d8-2\downbow c8-1\upbow g4-2\downbow | \voiceTwo cis8-3\downbow b,8-1\upbow a,8\downbow cis8-3\upbow d4\downbow | \voiceTwo bes,4-1\downbow_\markup { \tiny \italic "ap." } a,2\downbow_\markup { \tiny \italic "ap." } | \voiceTwo c8-2\downbow d8-4\upbow e8-1\downbow f4.-1\downbow | \voiceTwo b,4-1\downbow_\markup { \tiny \italic "ap." } a,2\downbow_\markup { \tiny \italic "ap." } | \voiceTwo d4\downbow_\markup { \tiny \italic "ap." } g4-3\downbow_\markup { \tiny \italic "ap." } a,4\downbow_\markup { \tiny \italic "ap." } | \voiceTwo d4\downbow d2\downbow | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { <c'\2 f'\1>4 s4 <c'\2 fis'\1>4 | <d'\2 g'\1>4 s4 <d'\2 bes'\1>4 | <cis'\2 e'\1>4 s4 <c'\2 f'\1>4 | <bes\2 f'\1>4 <cis'\2 e'\1>2 | <bes\2 g'\1>4 s4 <c'\2 a'\1>4 | <b\2 gis'\1>4 <cis'\2 a'\1>2 | <a'\1>4 <g'\1>4 <cis'\2>4 | <a\2 f'\1>4 <d'\2 a'\1>2 | \bar "|." } \new TabVoice { <d\3>8 <e\3>8 <f\3>8 <fis\3>4. | <g\3>4 <d\4>8 <c\4>8 <g\3>4 | <cis\4>8 <b,\4>8 <a,\4>8 <cis\4>8 <d\3>4 | <bes,\4>4 <a,\4>2 | <c\4>8 <d\4>8 <e\3>8 <f\3>4. | <b,\4>4 <a,\4>2 | <d\3>4 <g\3>4 <a,\4>4 | <d\3>4 <d\3>2 | } >>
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
