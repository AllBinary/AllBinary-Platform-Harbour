// Generated Code Do Not Modify
// package org.allbinary.graphics.canvas.transition.progress
#include "hbclass.ch"

CREATE CLASS ProgressCanvasFactory INHERIT JObject
   METHOD initFields_ProgressCanvasFactory()
   METHOD jinit_ProgressCanvasFactory_0()
ENDCLASS

CREATE CLASS ProgressCanvasFactory_jstatics
   VAR f_PROGRESS_FORM_SCREEN
   METHOD jclinit()
   METHOD getInstance_0()
   METHOD getLazyInstance_0()
ENDCLASS

FUNCTION ProgressCanvasFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ProgressCanvasFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ProgressCanvasFactory_jstatics
    ::f_PROGRESS_FORM_SCREEN := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD initFields_ProgressCanvasFactory() CLASS ProgressCanvasFactory
   ProgressCanvasFactory_jcls()
   RETURN Self

METHOD jinit_ProgressCanvasFactory_0() CLASS ProgressCanvasFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ProgressCanvasFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS ProgressCanvasFactory_jstatics
        IF ( JR_Eq( ProgressCanvasFactory_jcls():f_PROGRESS_FORM_SCREEN, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            ProgressCanvasFactory_jcls():f_PROGRESS_FORM_SCREEN := AndroidBasicTitleProgressBar():jinit_AndroidBasicTitleProgressBar_3( StringUtil_jcls():getInstance_0():f_EMPTY_STRING, BasicColorFactory_jcls():getInstance_0():f_BLACK, BasicColorFactory_jcls():getInstance_0():f_WHITE )
        ENDIF
        RETURN ProgressCanvasFactory_jcls():f_PROGRESS_FORM_SCREEN

    
METHOD getLazyInstance_0() CLASS ProgressCanvasFactory_jstatics
        RETURN NullPaintable_jcls():getInstance_0()



