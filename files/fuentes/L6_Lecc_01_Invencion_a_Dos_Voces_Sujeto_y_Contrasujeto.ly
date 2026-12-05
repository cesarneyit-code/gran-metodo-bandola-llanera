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
      instrumentName = \markup { \bold \normalsize "1" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 72
        \key d \major
        \time 3/4
        << \new Voice { \voiceOne r8^\markup { \sans \bold \small "D (Sujeto en Tiple)" } d'8-4_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "a↑" } a'8-4_\markup { \italic \bold "c↑>" } g'8-2_\markup { \italic \bold "a↑" } fis'8-1_\markup { \italic \bold "a↑" } | \voiceOne e'2_\markup { \italic \bold "a↑>" }^\markup { \sans \bold \small "A7 (Respuesta en Bajo)" } g'4-2_\markup { \italic \bold "c↑" } | \voiceOne fis'4-1_\markup { \italic \bold "a↑>" }^\markup { \sans \bold \small "D → G" } g'8-2_\markup { \italic \bold "a↑" } a'8-4_\markup { \italic \bold "c↑" } b'4-4_\markup { \italic \bold "c↑>" } | \voiceOne a'8-4_\markup { \italic \bold "c↑" }^\markup { \sans \bold \small "A7 → D" } g'8-2_\markup { \italic \bold "a↑" } fis'8-1_\markup { \italic \bold "a↑" } e'8_\markup { \italic \bold "a↑" } d'4-4_\markup { \italic \bold "m↑>" } | \break \voiceOne r8^\markup { \sans \bold \small "Bm (Stretto)" } b8-1_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "a↑" } a'8-4_\markup { \italic \bold "c↑>" } fis'4-1_\markup { \italic \bold "a↑" } | \voiceOne g'4-2_\markup { \italic \bold "a↑>" }^\markup { \sans \bold \small "Em → A7" } fis'8-1_\markup { \italic \bold "a↑" } e'8_\markup { \italic \bold "a↑" } cis'4-3_\markup { \italic \bold "m↑" } | \voiceOne fis'8-1_\markup { \italic \bold "a↑" }^\markup { \sans \bold \small "D → G → A7" } a'8-4_\markup { \italic \bold "c↑>" } g'4-2_\markup { \italic \bold "a↑" } cis'4-3_\markup { \italic \bold "m↑>" } | \voiceOne d'4-4_\markup { \italic \bold "m↑>" }^\markup { \sans \bold \small "D" } <a fis'>2_\markup { \tiny \italic \bold "m+a↑" } | \bar "|." } \new Voice { \voiceTwo d2.\downbow | \voiceTwo r8 a,8\downbow cis8-3\upbow e8-1\downbow d8\upbow cis8-3\downbow | \voiceTwo d4\downbow_\markup { \tiny \italic "ap." } fis4-3\downbow_\markup { \tiny \italic "ap." } g4-2\downbow_\markup { \tiny \italic "ap." } | \voiceTwo a,2\downbow_\markup { \tiny \italic "ap." } d4\downbow | \voiceTwo b,4-1\downbow_\markup { \tiny \italic "ap." } d4\downbow_\markup { \tiny \italic "ap." } fis4-3\downbow_\markup { \tiny \italic "ap." } | \voiceTwo e4-1\downbow_\markup { \tiny \italic "ap." } cis4-3\downbow_\markup { \tiny \italic "ap." } a,4\downbow_\markup { \tiny \italic "ap." } | \voiceTwo d4\downbow_\markup { \tiny \italic "ap." } g4-4\downbow_\markup { \tiny \italic "ap." } a,4\downbow_\markup { \tiny \italic "ap." } | \voiceTwo d2.\downbow | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { s8 <d'\2>8 <fis'\1>8 <a'\1>8 <g'\1>8 <fis'\1>8 | <e'\1>2 <g'\1>4 | <fis'\1>4 <g'\1>8 <a'\1>8 <b'\1>4 | <a'\1>8 <g'\1>8 <fis'\1>8 <e'\1>8 <d'\2>4 | s8 <b\2>8 <fis'\1>8 <a'\1>8 <fis'\1>4 | <g'\1>4 <fis'\1>8 <e'\1>8 <cis'\2>4 | <fis'\1>8 <a'\1>8 <g'\1>4 <cis'\2>4 | <d'\2>4 <a\2 fis'\1>2 | \bar "|." } \new TabVoice { <d\3>2. | s8 <a,\4>8 <cis\4>8 <e\3>8 <d\3>8 <cis\4>8 | <d\3>4 <fis\3>4 <g\3>4 | <a,\4>2 <d\3>4 | <b,\4>4 <d\3>4 <fis\3>4 | <e\3>4 <cis\4>4 <a,\4>4 | <d\3>4 <g\3>4 <a,\4>4 | <d\3>2. | } >>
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
