///I'm learning, so bear with me, this may be some monstrous code


///setup some audio constants
#macro TONE_RATE 22050
#macro TONE_SAMPLES 512
#macro TONE_BYTES TONE_SAMPLES * 2
#macro TONE_BUFF_COUNT 8
enum WAVEFORMS
{
    square, 
    sawtooth, 
    triangle, 
    noise,
}

function SOUND_CHIP() constructor
{
    queue = audio_create_play_queue(buffer_s16, TONE_RATE, audio_mono);
    buffers = [];
    voices = [{frequency:440, volume:0.0, waveform:WAVEFORMS.square, phase:0, id:"AUDIO1"}, {frequency:440, volume:0.0, waveform:WAVEFORMS.sawtooth, phase:0, id:"AUDIO2"}, {frequency:440, volume:0.0, waveform:WAVEFORMS.triangle, phase:0, id:"AUDIO3"}, {frequency:440, volume:0.0, waveform:WAVEFORMS.noise, phase:0, id:"AUDIO4"},
    {frequency:440, volume:0.0, waveform:WAVEFORMS.square, phase:0, id:"AUDIO5"}, {frequency:440, volume:0.0, waveform:WAVEFORMS.sawtooth, phase:0, id:"AUDIO6"}, {frequency:440, volume:0.0, waveform:WAVEFORMS.triangle, phase:0, id:"AUDIO7"}, {frequency:440, volume:0.0, waveform:WAVEFORMS.noise, phase:0, id:"AUDIO8"},
    {frequency:440, volume:0.0, waveform:WAVEFORMS.square, phase:0, id:"AUDIO9"}, {frequency:440, volume:0.0, waveform:WAVEFORMS.sawtooth, phase:0, id:"AUDIO10"}, {frequency:440, volume:0.0, waveform:WAVEFORMS.triangle, phase:0, id:"AUDIO11"}, {frequency:440, volume:0.0, waveform:WAVEFORMS.noise, phase:0, id:"AUDIO12"},
    {frequency:440, volume:0.0, waveform:WAVEFORMS.square, phase:0, id:"AUDIO13"}, {frequency:440, volume:0.0, waveform:WAVEFORMS.sawtooth, phase:0, id:"AUDIO14"}, {frequency:440, volume:0.0, waveform:WAVEFORMS.triangle, phase:0, id:"AUDIO15"}, {frequency:440, volume:0.0, waveform:WAVEFORMS.noise, phase:0, id:"AUDIO16"},];
    fill = function(_buff)
    {
        buffer_seek(_buff, buffer_seek_start, 0);
        repeat(TONE_SAMPLES)
        {
            var _mix = 0;
             
            var _voices = array_length(self.voices);
            for(var _i = 0; _i < _voices; _i ++)
            {
                if(voices[_i].volume > 0.0)
                {
                    voices[_i].phase += voices[_i].frequency / TONE_RATE;
                    voices[_i].phase -= floor(voices[_i].phase);

                    _mix += waveform_sample(voices[_i].waveform, voices[_i].phase) * voices[_i].volume;
                    
                    if (voices[_i].phase >= 1)
                    {
                        voices[_i].phase -= 1;
                    }
                }
            }
            
            _mix = clamp (_mix/array_length(voices), -1, 1);
            buffer_write(_buff, buffer_s16, round(_mix * 32767));
        }
    }
    
    
    for(var _i = 0; _i < TONE_BUFF_COUNT; _i++)
    {
        var _b = buffer_create(TONE_BYTES, buffer_fixed, 2);
        self.fill(_b);
        audio_queue_sound(self.queue, _b, 0, TONE_BYTES);
        array_push(self.buffers, _b);
    }
    sound = audio_play_sound(self.queue, 0, true);
    
    chip_destroy = function()
    {
        if (queue < 0) return;
    
        audio_stop_sound(sound);
        audio_free_play_queue(queue);
        queue = -1;
        sound = -1;
    
        try
        {
            for (var i = 0; i < array_length(buffers); ++i)
            {
                if (buffer_exists(buffers[i]))
                {
                    buffer_delete(buffers[i]);
                }
            }
        
            buffers = [];
        }
        catch(_err)
        {
            notify($"MILDRED FAILED TO DEINITIALIZE!");
        }
    }

    
    
}


function waveform_sample(_waveform, _phase)
{
    switch (_waveform)
    {
        case WAVEFORMS.square:
            return (_phase < 0.5) ? 1 : -1;

        case WAVEFORMS.sawtooth:
            return (2 * _phase) - 1;

        case WAVEFORMS.triangle:
            return 1 - (4 * abs(_phase - 0.5));

        case WAVEFORMS.noise:
            return random_range(-1, 1);
    }

    return 0;
}
