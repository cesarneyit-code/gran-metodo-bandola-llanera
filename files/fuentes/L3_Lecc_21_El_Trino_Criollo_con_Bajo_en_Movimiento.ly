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
      instrumentName = \markup { \bold \normalsize "21" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 68
        \key d \major
        \time 3/4
        << \new Voice { \voiceOne fis'2-1\trill^\markup { \sans \bold \small "D" } e'4_\markup { \italic \bold "a↑" } | \voiceOne g'2-2\trill^\markup { \sans \bold \small "G → A7" } fis'4-1_\markup { \italic \bold "a↑" } | \voiceOne a'2-4\trill^\markup { \sans \bold \small "D/F# → Bm" } fis'4-1_\markup { \italic \bold "a↑" } | \voiceOne gis'4-3_\markup { \italic \bold "c↑>" }^\markup { \sans \bold \small "E7 → A7" } fis'4-1\trill e'4_\markup { \italic \bold "a↑" } | \break \voiceOne r8^\markup { \sans \bold \small "D → D7" } fis'8-1_\markup { \italic \bold "a↑" } a'4-4\trill fis'4-1_\markup { \italic \bold "a↑" } | \voiceOne b'2-4\trill^\markup { \sans \bold \small "G" } g'4-1_\markup { \italic \bold "a↑" } | \voiceOne e'4_\markup { \italic \bold "a↑" }^\markup { \sans \bold \small "A7" } cis'4-3\trill a4_\markup { \italic \bold "m↑" } | \voiceOne d'4-4_\markup { \italic \bold "m↑>" }^\markup { \sans \bold \small "D" } <a fis'>2_\markup { \tiny \italic \bold "P+a↑" } | \bar "|." } \new Voice { \voiceTwo d4\downbow^\markup { \tiny \italic "ap." } fis4-3\downbow^\markup { \tiny \italic "ap." } a,4\downbow^\markup { \tiny \italic "ap." } | \voiceTwo g4-4\downbow^\markup { \tiny \italic "ap." } e4-1\downbow^\markup { \tiny \italic "ap." } a,4\downbow^\markup { \tiny \italic "ap." } | \voiceTwo fis4-3\downbow^\markup { \tiny \italic "ap." } b,2-1\downbow^\markup { \tiny \italic "ap." } | \voiceTwo e4-1\downbow^\markup { \tiny \italic "ap." } cis4-3\downbow^\markup { \tiny \italic "ap." } a,4\downbow^\markup { \tiny \italic "ap." } | \voiceTwo d2\downbow^\markup { \tiny \italic "ap." } fis4-3\downbow^\markup { \tiny \italic "ap." } | \voiceTwo d4-2\downbow^\markup { \tiny \italic "ap." } g2-2\downbow^\markup { \tiny \italic "ap." } | \voiceTwo a,2\downbow^\markup { \tiny \italic "ap." } cis4-3\downbow^\markup { \tiny \italic "ap." } | \voiceTwo d2.\downbow^\markup { \tiny \italic "ap." } | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { <fis'\1>2 <e'\1>4 | <g'\1>2 <fis'\1>4 | <a'\1>2 <fis'\1>4 | <gis'\1>4 <fis'\1>4 <e'\1>4 | s8 <fis'\1>8 <a'\1>4 <fis'\1>4 | <b'\1>2 <g'\1>4 | <e'\1>4 <cis'\2>4 <a\2>4 | <d'\2>4 <a\2 fis'\1>2 | \bar "|." } \new TabVoice { <d\3>4 <fis\3>4 <a,\4>4 | <g\3>4 <e\3>4 <a,\4>4 | <fis\3>4 <b,\4>2 | <e\3>4 <cis\4>4 <a,\4>4 | <d\3>2 <fis\3>4 | <d\4>4 <g\3>2 | <a,\4>2 <cis\4>4 | <d\3>2. | } >>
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
