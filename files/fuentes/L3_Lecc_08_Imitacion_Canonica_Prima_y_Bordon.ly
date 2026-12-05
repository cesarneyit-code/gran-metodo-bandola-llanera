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
      instrumentName = \markup { \bold \normalsize "8" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 76
        \key d \major
        \time 3/4
        << \new Voice { \voiceOne fis'8-1\downbow^\markup { \sans \bold \small "D (Pregunta Tiple)" } g'8-2\upbow a'4-4\downbow-> fis'4-1_\markup { \italic \bold "a↑" } | \voiceOne a'2-4_\markup { \italic \bold "c↑" }^\markup { \sans \bold \small "D (Respuesta Bordón)" } fis'4-1_\markup { \italic \bold "a↑" } | \voiceOne g'8-2\downbow^\markup { \sans \bold \small "G (Pregunta)" } a'8-4\upbow b'4-4\downbow-> g'4-1_\markup { \italic \bold "a↑" } | \voiceOne g'2-2_\markup { \italic \bold "a↑" }^\markup { \sans \bold \small "A7 (Respuesta)" } e'4_\markup { \italic \bold "a↑" } | \break \voiceOne fis'4-1_\markup { \italic \bold "a↑" }^\markup { \sans \bold \small "Bm (Imitación estrecha)" } a'4-4_\markup { \italic \bold "c↑>" } fis'4-1_\markup { \italic \bold "a↑" } | \voiceOne g'4-2_\markup { \italic \bold "a↑>" }^\markup { \sans \bold \small "Em → A7" } e'4_\markup { \italic \bold "a↑" } cis'4-3_\markup { \italic \bold "m↑" } | \voiceOne fis'8-1\downbow^\markup { \sans \bold \small "D → G → A7" } a'8-4\upbow g'4-2_\markup { \italic \bold "a↑" } cis'4-3_\markup { \italic \bold "m↑>" } | \voiceOne d'4-4_\markup { \italic \bold "m↑>" }^\markup { \sans \bold \small "D" } <a fis'>2_\markup { \tiny \italic \bold "P+a↑" } | \bar "|." } \new Voice { \voiceTwo d2.\downbow^\markup { \tiny \italic "ap." } | \voiceTwo fis8-3\downbow g8-4\upbow a4\downbow^\markup { \tiny \italic "ap." } fis4-3\downbow^\markup { \tiny \italic "ap." } | \voiceTwo g2.-3\downbow^\markup { \tiny \italic "ap." } | \voiceTwo a,8\downbow b,8-1\upbow cis4-3\downbow^\markup { \tiny \italic "ap." } a,4\downbow^\markup { \tiny \italic "ap." } | \voiceTwo b,4-1\downbow^\markup { \tiny \italic "ap." } d4\downbow^\markup { \tiny \italic "ap." } fis4-3\downbow^\markup { \tiny \italic "ap." } | \voiceTwo e4-1\downbow^\markup { \tiny \italic "ap." } cis4-3\downbow^\markup { \tiny \italic "ap." } a,4\downbow^\markup { \tiny \italic "ap." } | \voiceTwo d4\downbow^\markup { \tiny \italic "ap." } g4-4\downbow^\markup { \tiny \italic "ap." } a,4\downbow^\markup { \tiny \italic "ap." } | \voiceTwo d4\downbow^\markup { \tiny \italic "ap." } d2\downbow^\markup { \tiny \italic "ap." } | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { <fis'\1>8 <g'\1>8 <a'\1>4 <fis'\1>4 | <a'\1>2 <fis'\1>4 | <g'\1>8 <a'\1>8 <b'\1>4 <g'\1>4 | <g'\1>2 <e'\1>4 | <fis'\1>4 <a'\1>4 <fis'\1>4 | <g'\1>4 <e'\1>4 <cis'\2>4 | <fis'\1>8 <a'\1>8 <g'\1>4 <cis'\2>4 | <d'\2>4 <a\2 fis'\1>2 | \bar "|." } \new TabVoice { <d\3>2. | <fis\3>8 <g\3>8 <a\2>4 <fis\3>4 | <g\3>2. | <a,\4>8 <b,\4>8 <cis\4>4 <a,\4>4 | <b,\4>4 <d\3>4 <fis\3>4 | <e\3>4 <cis\4>4 <a,\4>4 | <d\3>4 <g\3>4 <a,\4>4 | <d\3>4 <d\3>2 | } >>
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
