// Generated Code Do Not Modify
// package org.allbinary.graphics.displayable
#include "hbclass.ch"

CREATE CLASS CanvasStrings INHERIT JObject
   VAR f_CONSTRUCTOR
   VAR f_PAUSE
   VAR f_UN_PAUSE
   VAR f_SET_FULL_SCREEN_MODE
   VAR f_SIZE_CHANGED
   VAR f_SCALED_IMAGES
   VAR f_PAINT
   VAR f_ON_DISPLAY_CHANGE_EVENT
   VAR f_UPDATE_MEASUREMENT
   VAR f_FD_WIDTH
   VAR f_FD_HEIGHT
   VAR f_EMPTY_CHILD_NAME_LIST
   VAR f_ABOUT
   VAR f_OPTIONS
   VAR f_FONT_ATLAS
   VAR f_OBJ_MODEL
   VAR f_MD2_MODEL
   VAR f__PNG
   METHOD initFields_CanvasStrings()
   METHOD jinit_CanvasStrings_0()
ENDCLASS

CREATE CLASS CanvasStrings_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION CanvasStrings_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CanvasStrings_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CanvasStrings_jstatics
    ::f_instance := CanvasStrings():jinit_CanvasStrings_0()
   RETURN Self

METHOD initFields_CanvasStrings() CLASS CanvasStrings
   CanvasStrings_jcls()
    ::f_CONSTRUCTOR := e"MyCanvas::MyCanvas"
    ::f_PAUSE := e"MyCanvas::pause"
    ::f_UN_PAUSE := e"MyCanvas::unPause"
    ::f_SET_FULL_SCREEN_MODE := e"setFullScreenMode"
    ::f_SIZE_CHANGED := e"sizeChanged"
    ::f_SCALED_IMAGES := e"scaledImages"
    ::f_PAINT := e"paint"
    ::f_ON_DISPLAY_CHANGE_EVENT := e"onDisplayChangeEvent"
    ::f_UPDATE_MEASUREMENT := e"updateMeasurement"
    ::f_FD_WIDTH := e" font/display width: "
    ::f_FD_HEIGHT := e" font/display height: "
    ::f_EMPTY_CHILD_NAME_LIST := BasicArrayListUtil_jcls():getInstance_0():getImmutableInstance_0()
    ::f_ABOUT := e"About"
    ::f_OPTIONS := e"Options"
    ::f_FONT_ATLAS := e"/font.png"
    ::f_OBJ_MODEL := e"_obj"
    ::f_MD2_MODEL := e"_md2"
    ::f__PNG := e".png"
   RETURN Self

METHOD jinit_CanvasStrings_0() CLASS CanvasStrings
   ::JObject:jinit_JObject_0()
   ::initFields_CanvasStrings()
   RETURN Self

    
METHOD getInstance_0() CLASS CanvasStrings_jstatics
        RETURN CanvasStrings_jcls():f_instance



