var _id = async_load[? "queue_id"];

if(_id == chip.queue)
{
    var _b = async_load[? "buffer_id"];
    chip.fill(_b);
    audio_queue_sound(chip.queue, _b, 0, TONE_BYTES);
}