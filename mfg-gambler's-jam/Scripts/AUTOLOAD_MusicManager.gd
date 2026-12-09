extends Node

var Music: AudioStreamPlayer
var FadeInDuration: float
var FadeOutDuration: float



func music_fade_in(_Music: AudioStreamPlayer, _FadeInDuration: float):
	print(_Music)
	Music = _Music
	FadeInDuration = _FadeInDuration
	Music.play()
	var tween:= create_tween()
	tween.tween_property(Music, "volume_db", 0.0, FadeInDuration)
	
	
	
func music_fade_out(_Music: AudioStreamPlayer, _FadeOutDuration: float):
	Music = _Music
	FadeOutDuration = _FadeOutDuration
	Music.play()
	var tween:= create_tween()
	tween.tween_property(Music, "volume_db", -50.0, FadeOutDuration)
	await tween.finished
