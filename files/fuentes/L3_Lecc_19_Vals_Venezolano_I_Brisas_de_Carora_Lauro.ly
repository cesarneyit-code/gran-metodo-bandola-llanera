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
      instrumentName = \markup { \bold \normalsize "19" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 78
        \key a \major
        \time 3/4
        << \new Voice { \mark \markup { \box \bold \small "Grazioso" } \voiceOne r8^\markup { \sans \bold \small "A" } a8_\markup { \italic \bold "m↑" } cis'8-3_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "a↑" } a'4-4_\markup { \italic \bold "c↑>" } | \voiceOne gis'4-3_\markup { \italic \bold "c↑>" }^\markup { \sans \bold \small "C#7 → F#m" } f'4-1_\markup { \italic \bold "a↑" } fis'4-1_\markup { \italic \bold "a↑>" } | \voiceOne r8^\markup { \sans \bold \small "Bm7" } b8-1_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "a↑" } a'8-4_\markup { \italic \bold "c↑" } b'4-4_\markup { \italic \bold "c↑>" } | \voiceOne a'4-2_\markup { \italic \bold "a↑>" }^\markup { \sans \bold \small "E7 (Hemiola)" } gis'4-1_\markup { \italic \bold "a↑>" } e'4_\markup { \italic \bold "a↑>" } | \break \voiceOne r8^\markup { \sans \bold \small "A → A7" } cis'8-3_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "a↑" } g'8-2_\markup { \italic \bold "a↑" } a'4-4_\markup { \italic \bold "c↑>" } | \voiceOne b'4-4_\markup { \italic \bold "c↑>" }^\markup { \sans \bold \small "D → Dm6" } a'4-2_\markup { \italic \bold "a↑" } f'4-1_\markup { \italic \bold "a↑>" } | \voiceOne e'4_\markup { \italic \bold "a↑>" }^\markup { \sans \bold \small "A/E → E7" } cis'8-3_\markup { \italic \bold "m↑" } gis'8-3_\markup { \italic \bold "c↑" } fis'4-1_\markup { \italic \bold "a↑" } | \voiceOne a'4-4_\markup { \italic \bold "c↑>" }^\markup { \sans \bold \small "A" } <e cis' a'>2_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \bar "|." } \new Voice { \voiceTwo a,2.\downbow^\markup { \tiny \italic "ap." } | \voiceTwo cis4-3\downbow^\markup { \tiny \italic "ap." } f4-2\downbow^\markup { \tiny \italic "ap." } fis4-3\downbow^\markup { \tiny \italic "ap." } | \voiceTwo b,2.-1\downbow^\markup { \tiny \italic "ap." } | \voiceTwo e4-1\downbow^\markup { \tiny \italic "ap." } cis4-3\downbow^\markup { \tiny \italic "ap." } b,4-1\downbow^\markup { \tiny \italic "ap." } | \voiceTwo a,2\downbow^\markup { \tiny \italic "ap." } g4-4\downbow^\markup { \tiny \italic "ap." } | \voiceTwo fis4-2\downbow^\markup { \tiny \italic "ap." } d4\downbow^\markup { \tiny \italic "ap." } f4-2\downbow^\markup { \tiny \italic "ap." } | \voiceTwo e2-1\downbow^\markup { \tiny \italic "ap." } b,4-1\downbow^\markup { \tiny \italic "ap." } | \voiceTwo a,2.\downbow^\markup { \tiny \italic "ap." } | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { s8 <a\2>8 <cis'\2>8 <e'\1>8 <a'\1>4 | <gis'\1>4 <f'\1>4 <fis'\1>4 | s8 <b\2>8 <fis'\1>8 <a'\1>8 <b'\1>4 | <a'\1>4 <gis'\1>4 <e'\1>4 | s8 <cis'\2>8 <e'\1>8 <g'\1>8 <a'\1>4 | <b'\1>4 <a'\1>4 <f'\1>4 | <e'\1>4 <cis'\2>8 <gis'\1>8 <fis'\1>4 | <a'\1>4 <e\3 cis'\2 a'\1>2 | \bar "|." } \new TabVoice { <a,\4>2. | <cis\4>4 <f\3>4 <fis\3>4 | <b,\4>2. | <e\3>4 <cis\4>4 <b,\4>4 | <a,\4>2 <g\3>4 | <fis\3>4 <d\3>4 <f\3>4 | <e\3>2 <b,\4>4 | <a,\4>2. | } >>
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
