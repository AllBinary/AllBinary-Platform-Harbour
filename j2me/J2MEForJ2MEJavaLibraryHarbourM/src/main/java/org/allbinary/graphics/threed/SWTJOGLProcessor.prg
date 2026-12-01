// Generated Code Do Not Modify
// package org.allbinary.graphics.threed
#include "hbclass.ch"

CREATE CLASS SWTJOGLProcessor INHERIT JObject
   METHOD initFields_SWTJOGLProcessor()
   METHOD jifaces()
   METHOD jinit_SWTJOGLProcessor_0()
   METHOD init_2(l_display, l_comp)
   METHOD isHolderCreated_0()
   METHOD setRenderer_1(l_renderer)
   METHOD isJOGL_0()
   METHOD createSurface_0()
   METHOD onSurfaceCreated_0()
   METHOD onSurfaceChangedForEvent_1(l_event)
   METHOD onSurfaceChanged_0()
   METHOD onSurfaceChangedWH_2(l_width, l_height)
   METHOD addListener_0()
   METHOD addListeners_1(l_midlet)
   METHOD run_0()
   METHOD clear_0()
   METHOD setCustom_3(l_width, l_height, l_ratio)
   METHOD setRatioProcessor_1(l_ratioProcessor)
   METHOD isPortraitRatioProcessor_0()
   METHOD charWidth_2(l_font, l_ch)
   METHOD charsWidth_4(l_font, l_ch, l_offset, l_length)
   METHOD stringWidth_2(l_font, l_str)
   METHOD substringWidth_4(l_font, l_str, l_offset, l_len)
ENDCLASS

CREATE CLASS SWTJOGLProcessor_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION SWTJOGLProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SWTJOGLProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SWTJOGLProcessor_jstatics
    ::f_instance := SWTJOGLProcessor():jinit_SWTJOGLProcessor_0()
   RETURN Self

METHOD initFields_SWTJOGLProcessor() CLASS SWTJOGLProcessor
   SWTJOGLProcessor_jcls()
   RETURN Self

METHOD jifaces() CLASS SWTJOGLProcessor
   RETURN " Runnable " + ::JObject:jifaces()

METHOD jinit_SWTJOGLProcessor_0() CLASS SWTJOGLProcessor
   ::JObject:jinit_JObject_0()
   ::initFields_SWTJOGLProcessor()
   RETURN Self

    
METHOD getInstance_0() CLASS SWTJOGLProcessor_jstatics
        RETURN SWTJOGLProcessor_jcls():f_instance

    
METHOD init_2(l_display, l_comp) CLASS SWTJOGLProcessor
    RETURN NIL

    
METHOD isHolderCreated_0() CLASS SWTJOGLProcessor
        RETURN .T.

    
METHOD setRenderer_1(l_renderer) CLASS SWTJOGLProcessor
    RETURN NIL

    
METHOD isJOGL_0() CLASS SWTJOGLProcessor
        RETURN .F.

    
METHOD createSurface_0() CLASS SWTJOGLProcessor
    RETURN NIL

    
METHOD onSurfaceCreated_0() CLASS SWTJOGLProcessor
    RETURN NIL

    
METHOD onSurfaceChangedForEvent_1(l_event) CLASS SWTJOGLProcessor
    RETURN NIL

    
METHOD onSurfaceChanged_0() CLASS SWTJOGLProcessor
    RETURN NIL

    
METHOD onSurfaceChangedWH_2(l_width, l_height) CLASS SWTJOGLProcessor
    RETURN NIL

    
METHOD addListener_0() CLASS SWTJOGLProcessor
    RETURN NIL

    
METHOD addListeners_1(l_midlet) CLASS SWTJOGLProcessor
    RETURN NIL

    
METHOD run_0() CLASS SWTJOGLProcessor
    RETURN NIL

    
METHOD clear_0() CLASS SWTJOGLProcessor
    RETURN NIL

    
METHOD setCustom_3(l_width, l_height, l_ratio) CLASS SWTJOGLProcessor
    RETURN NIL

    
METHOD setRatioProcessor_1(l_ratioProcessor) CLASS SWTJOGLProcessor
    RETURN NIL

    
METHOD isPortraitRatioProcessor_0() CLASS SWTJOGLProcessor
        RETURN .T.

    
METHOD charWidth_2(l_font, l_ch) CLASS SWTJOGLProcessor
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD charsWidth_4(l_font, l_ch, l_offset, l_length) CLASS SWTJOGLProcessor
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD stringWidth_2(l_font, l_str) CLASS SWTJOGLProcessor
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD substringWidth_4(l_font, l_str, l_offset, l_len) CLASS SWTJOGLProcessor
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )



