\version "2.24.1"
\language "english"

% force .mid extension for MIDI file output
#(ly:set-option 'midi-extension "mid")

\header {
  dedication = "For Covenant Community Church and the Glory of God"
  title = "Psalm 15 -- The Psalms of David in Metre, pg. 19-20"
  subtitle = "(tune: Amazing Grace - Key of G, No Capo)"
  instrument = "Voice"
  composer = "Traditional"
  arranger = "Transposed. Stefan Driesner - December 2026"
  meter = ""
  copyright = "Copyright 2026 - All Rights Reserved"
}

global = {
  \key g \major
  \numericTimeSignature
  \time 3/4
}

versesVoiceOne = \lyricmode {
  % Verse 1
  WITH- IN thy tab- er- na- cle, Lord
  who shall a- bide with thee?
  And in thy high and ho- ly hill
  who shall a dwell- er be?
}

versesVoiceTwo = \lyricmode {
  % Verse 2
  The man that walk- eth up- right- ly,
  and work- eth right- eous- ness,
  And as he think- eth in his heart,
  so doth he truth ex- press.
}

versesVoiceThree = \lyricmode {
  % Verse 3
  Who doth not sland- er with his tongue,
  nor to his friend doth hurt;
  Nor yet a- gainst his neigh- bor doth
  take up an ill re- port.
}

versesVoiceFour = \lyricmode {
  % Verse 4
  In whose eyes vile men are de- spis'd;
  but those that God do fear
  He hon- or- eth; and chang- eth not,
  though to his hurt he swear.
}

versesVoiceFive = \lyricmode {
  % Verse 5
  His coin puts not to us- u- ry,
  nor take re- ward will he
  A- gainst the guilt- less. Who doth thus
  shall ne- ver mo- ved be.
  A- men
}

SAVoice = \relative c {
  \global
  \dynamicUp
  % Music follows here.
  {
    r2
    \repeat volta 2
    {
      <b  d  >4 |
      % Verse 1
      <b   g'  >2  <d   b'  >8( <d   g   >8) | <d   b'  >2 <c   a'  >4  | <b   g'  >2 <c   e   >4 | <b   d   >2   <b   d   >4 |
      <b   g'  >2  <d   b'  >8( <d   g   >8) | <d   b'  >2 <d   a'  >4  | <d   d'  >2.(           | <d   d'  >2 ) <d   b'  >4 |
      <d   d'  >4.(<d   b'  >8) <d   d'  >8(<d   b'  >8) | <d   g   >2 <d>4  | <c e>4.(<e  g>8) <e g>8(<c e>8) |
      <b   d   >2  <d>4 | <b   g' >2 <d   b'  >8(<d   g   >8)  | <d   b'  >2 <c   a'  >4 | <b g'>2.( <b g'>2 )
    }
  }
  r4 <e  g  >2. <d  g  >2.
  \bar "|."
}

TBVoice = \relative {
  \global
  \dynamicUp
  % Music follows here.
  {
    r2
    \repeat volta 2
    {
      <g   g'  >4 |
      % Verse 1
      <g   d'  >2 <g   g'  >8( <b  g'>8)  | <d   g   >2 <d   fs  >4 | <e   g   >2 <c   g'  >4 | <g   g'  >2 <g   g'  >4 |
      <g   d'  >2 <g   g'  >8( <b  g'>8)  | <d   g   >2 <c   fs  >4 | <b   g'  >2.( | <b   g'  >2 ) <g   g'  >4 |
      <g'  b   >4.(<g>8) <g   b   >8(<g>8) |  \relative c' <b   g'  >2  \relative c' <b   g'  >4 |  \relative c' <c   g'  >2  \relative c' <c   g'  >4 |
       \relative c' <g   g'  >2 \relative c' <b   g'  >4 | \relative c' <e   g   >2 \relative c' <d   g   >8( \relative c' <d   b'  >8)  | \relative c' <d   g   >2 \relative c' <d   fs  >4  | \relative c' <g g'>2.( \relative c' <g g'>2 )
    }
  }
  r4 <c,  c'  >2. <g  b' >2.
  \bar "|."
}

Chords = \new ChordNames {
  \chordmode {
    r2 <g>4 <g>2. <g>2. <c>2. <g>2.
    <g>2. <g>2. <g>2. <g>2.
    <g>2. <g>2. <c>2. <g>2.
    e2.:m <g>2 <d>4 <g>2. <g>2
    r4 <c>2. <g>2.
  }
}

SAVoicePart = \new Staff \with {
  instrumentName = "SA"
  midiInstrument = "Voice Oohs"
} { \clef "treble_8" \SAVoice }
\addlyrics { \versesVoiceOne }
\addlyrics { \versesVoiceTwo }
\addlyrics { \versesVoiceThree }
\addlyrics { \versesVoiceFour }
\addlyrics { \versesVoiceFive }

TBVoicePart = \new Staff \with {
  instrumentName = "TB"
  midiInstrument = "Voice Oohs"
} { \clef "bass^8" \TBVoice }

\score {
  <<
    \Chords
    \SAVoicePart
    \TBVoicePart
  >>
  \layout { }
  \midi {
    \context {
      \Score
      tempoWholesPerMinute = #(ly:make-moment 100 4)
    }
  }
}
