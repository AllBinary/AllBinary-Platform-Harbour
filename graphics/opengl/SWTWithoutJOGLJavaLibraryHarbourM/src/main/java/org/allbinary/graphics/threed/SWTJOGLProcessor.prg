// Generated Code Do Not Modify
// package org.allbinary.graphics.threed
#include "hbclass.ch"

CREATE CLASS SWTJOGLProcessor INHERIT JObject
   VAR f_glHolder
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
    ::f_glHolder := SWTJOGLProcessor_SWTJOGLProcesso_ae26eb3d71():jinit_SWTJOGLProcessor_SWTJOGLPr_7f99f9895d()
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
        RETURN ::f_glHolder:f_isCreated

    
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

    
METHOD charWidth_2(l_font, l_ch) CLASS SWTJOGLProcessor
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD charsWidth_4(l_font, l_ch, l_offset, l_length) CLASS SWTJOGLProcessor
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD stringWidth_2(l_font, l_str) CLASS SWTJOGLProcessor
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD substringWidth_4(l_font, l_str, l_offset, l_len) CLASS SWTJOGLProcessor
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )


CREATE CLASS SWTJOGLProcessor_SWTJOGLProcesso_ae26eb3d71 INHERIT GLHolder
   MESSAGE initFields_SWTJOGLProcessor_SWTJ_8e8b839245 METHOD jm1()
   MESSAGE jinit_SWTJOGLProcessor_SWTJOGLPr_7f99f9895d METHOD jm2()
   METHOD run_1_Any(l_renderer)
   MESSAGE run_1_AllBinaryRendererBase2 METHOD jm3(a1)
   METHOD run_1(a1)
ENDCLASS

CREATE CLASS SWTJOGLProcessor_SWTJOGLProcesso_ae26eb3d71_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SWTJOGLProcessor_SWTJOGLProcesso_ae26eb3d71_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SWTJOGLProcessor_SWTJOGLProcesso_ae26eb3d71_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SWTJOGLProcessor_SWTJOGLProcesso_ae26eb3d71_jstatics
   RETURN Self

METHOD jm1() CLASS SWTJOGLProcessor_SWTJOGLProcesso_ae26eb3d71
   SWTJOGLProcessor_SWTJOGLProcesso_ae26eb3d71_jcls()
   RETURN Self

        
METHOD jm2() CLASS SWTJOGLProcessor_SWTJOGLProcesso_ae26eb3d71
            ::GLHolder:jinit_GLHolder_0(  )
            ::initFields_SWTJOGLProcessor_SWTJ_8e8b839245()
   RETURN Self

        
METHOD run_1_Any(l_renderer) CLASS SWTJOGLProcessor_SWTJOGLProcesso_ae26eb3d71
        RETURN NIL


METHOD jm3(a1) CLASS SWTJOGLProcessor_SWTJOGLProcesso_ae26eb3d71
    RETURN __objSendMsg( ::GLHolder, "run_1_AllBinaryRendererBase2", a1 )

METHOD run_1(a1) CLASS SWTJOGLProcessor_SWTJOGLProcesso_ae26eb3d71
    IF JR_IsA(a1, "AllBinaryRendererBase2")
        RETURN ::run_1_AllBinaryRendererBase2(a1)
    ENDIF
    RETURN ::run_1_Any(a1)


