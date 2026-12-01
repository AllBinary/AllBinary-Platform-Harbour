// Generated Code Do Not Modify
// package org.allbinary.media.audio
#include "hbclass.ch"

CREATE CLASS NullClip INHERIT JObject
   METHOD initFields_NullClip()
   METHOD jifaces()
   METHOD jinit_NullClip_0()
   METHOD open_4(l_format, l_data, l_offset, l_bufferSize)
   METHOD open_1(l_stream)
   METHOD getFrameLength_0()
   METHOD getMicrosecondLength_0()
   METHOD setFramePosition_1(l_frames)
   METHOD setMicrosecondPosition_1(l_microseconds)
   METHOD setLoopPoints_2(l_start, l_end)
   METHOD loop_1(l_count)
   METHOD drain_0()
   METHOD flush_0()
   METHOD start_0()
   METHOD stop_0()
   METHOD isRunning_0()
   METHOD isActive_0()
   METHOD getFormat_0()
   METHOD getBufferSize_0()
   METHOD available_0()
   METHOD getFramePosition_0()
   METHOD getLongFramePosition_0()
   METHOD getMicrosecondPosition_0()
   METHOD getLevel_0()
   METHOD getLineInfo_0()
   METHOD open_0()
   METHOD close_0()
   METHOD isOpen_0()
   METHOD getControls_0()
   METHOD isControlSupported_1(l_control)
   METHOD getControl_1(l_control)
   METHOD addLineListener_1(l_listener)
   METHOD removeLineListener_1(l_listener)
ENDCLASS

CREATE CLASS NullClip_jstatics
   VAR f_NULL_CONTROL
   METHOD jclinit()
ENDCLASS

FUNCTION NullClip_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullClip_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullClip_jstatics
    ::f_NULL_CONTROL := NullJ2SEControl():jinit_NullJ2SEControl_1( BooleanControl_jcls():f_Type:f_MUTE )
   RETURN Self

METHOD initFields_NullClip() CLASS NullClip
   NullClip_jcls()
   RETURN Self

METHOD jifaces() CLASS NullClip
   RETURN " Clip " + ::JObject:jifaces()

METHOD jinit_NullClip_0() CLASS NullClip
   ::JObject:jinit_JObject_0()
   ::initFields_NullClip()
   RETURN Self

    
METHOD open_4(l_format, l_data, l_offset, l_bufferSize) CLASS NullClip
    RETURN NIL

    
METHOD open_1(l_stream) CLASS NullClip
    RETURN NIL

    
METHOD getFrameLength_0() CLASS NullClip
        RETURN 0

    
METHOD getMicrosecondLength_0() CLASS NullClip
        RETURN 0

    
METHOD setFramePosition_1(l_frames) CLASS NullClip
    RETURN NIL

    
METHOD setMicrosecondPosition_1(l_microseconds) CLASS NullClip
    RETURN NIL

    
METHOD setLoopPoints_2(l_start, l_end) CLASS NullClip
    RETURN NIL

    
METHOD loop_1(l_count) CLASS NullClip
    RETURN NIL

    
METHOD drain_0() CLASS NullClip
    RETURN NIL

    
METHOD flush_0() CLASS NullClip
    RETURN NIL

    
METHOD start_0() CLASS NullClip
    RETURN NIL

    
METHOD stop_0() CLASS NullClip
    RETURN NIL

    
METHOD isRunning_0() CLASS NullClip
        RETURN .F.

    
METHOD isActive_0() CLASS NullClip
        RETURN .F.

    
METHOD getFormat_0() CLASS NullClip
        RETURN NullAudioFormat_jcls():f_NULL_AUDIO_FORMAT

    
METHOD getBufferSize_0() CLASS NullClip
        RETURN 0

    
METHOD available_0() CLASS NullClip
        RETURN 0

    
METHOD getFramePosition_0() CLASS NullClip
        RETURN 0

    
METHOD getLongFramePosition_0() CLASS NullClip
        RETURN 0

    
METHOD getMicrosecondPosition_0() CLASS NullClip
        RETURN 0

    
METHOD getLevel_0() CLASS NullClip
        RETURN JR_F32( 0.0 )

    
METHOD getLineInfo_0() CLASS NullClip
        RETURN Info():jinit_Info_2( JR_GetClass( Self ), NullAudioFormat_jcls():f_NULL_AUDIO_FORMAT )

    
METHOD open_0() CLASS NullClip
    RETURN NIL

    
METHOD close_0() CLASS NullClip
    RETURN NIL

    
METHOD isOpen_0() CLASS NullClip
        RETURN .F.

    
METHOD getControls_0() CLASS NullClip
        RETURN JR_NewArray( 0, NIL )

    
METHOD isControlSupported_1(l_control) CLASS NullClip
        RETURN .F.

    
METHOD getControl_1(l_control) CLASS NullClip
        RETURN NullClip_jcls():f_NULL_CONTROL

    
METHOD addLineListener_1(l_listener) CLASS NullClip
    RETURN NIL

    
METHOD removeLineListener_1(l_listener) CLASS NullClip
    RETURN NIL



