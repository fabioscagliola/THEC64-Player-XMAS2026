# THEC64 Player XMAS2026

A polyphonic music player for the Commodore 64 featuring *Let It Snow! Let It Snow! Let It Snow!* by Jule Styne and Sammy Cahn.

## Overview

Since 2019 I've been wishing happy winter holidays to my family and friends by subjecting them to videos of my Commodore 64 playing winter holiday songs. This year's instrument of torture is *Let It Snow! Let It Snow! Let It Snow!*

## Development

I concluded [last year's README](https://github.com/fabioscagliola/THEC64-Player-XMAS2025) with the following observation on the prospect of rewriting the player in assembly.

> Maybe next year, if I'm feeling particularly masochistic.

This year I wanted to add a piano keyboard with the keys changing color as the notes were played. How hard could that be? Well, apparently, quite hard. Especially in BASIC.

So I asked AI to give me a hand. And, after a fair amount of experimentation, optimization, and philosophical discussions about who was actually writing my program, we managed to keep my [music player](XMAS2026.bas) entirely in BASIC, while AI wrote the [keyboard visualizer](KEYBOARD.asm) in 6502 assembly language.

The player now precomputes the frequencies of five octaves before playing the song and, while the Commodore 64 is playing one row of the score, it prepares the following one.

I'm still using Visual Studio Code on my Mac with the excellent [VS64](https://github.com/rolandshacks/vs64) extension and [VICE](https://vice-emu.sourceforge.io/) for emulation.

## Video

You can watch the video on my YouTube channel.

[![Let It Snow! on the Commodore 64 – polyphonic music player in BASIC](XMAS2026.png)](https://youtu.be/zlgdTFdR714)

