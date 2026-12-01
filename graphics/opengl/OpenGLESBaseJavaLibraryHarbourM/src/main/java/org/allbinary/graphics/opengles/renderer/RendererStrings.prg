// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles.renderer
#include "hbclass.ch"

CREATE CLASS RendererStrings INHERIT JObject
   VAR f_ON_SURFACE_CREATED
   VAR f_ON_SURFACE_CHANGED
   VAR f_ON_DRAW_FRAME
   VAR f_ON_DRAW_FRAME_THREED
   VAR f_ON_DRAW_FRAME_2D
   METHOD initFields_RendererStrings()
   METHOD jinit_RendererStrings_0()
ENDCLASS

CREATE CLASS RendererStrings_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION RendererStrings_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RendererStrings_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RendererStrings_jstatics
    ::f_instance := RendererStrings():jinit_RendererStrings_0()
   RETURN Self

METHOD initFields_RendererStrings() CLASS RendererStrings
   RendererStrings_jcls()
    ::f_ON_SURFACE_CREATED := e"onSurfaceCreated"
    ::f_ON_SURFACE_CHANGED := e"onSurfaceChanged"
    ::f_ON_DRAW_FRAME := e"onDrawFrame"
    ::f_ON_DRAW_FRAME_THREED := e"onDrawFrameThreed"
    ::f_ON_DRAW_FRAME_2D := e"onDrawFrame2d"
   RETURN Self

METHOD jinit_RendererStrings_0() CLASS RendererStrings
   ::JObject:jinit_JObject_0()
   ::initFields_RendererStrings()
   RETURN Self

    
METHOD getInstance_0() CLASS RendererStrings_jstatics
        RETURN RendererStrings_jcls():f_instance



