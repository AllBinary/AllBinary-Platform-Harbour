// Generated Code Do Not Modify
// package org.allbinary.graphics.form
#include "hbclass.ch"

CREATE CLASS PaintableForm INHERIT ABCustomForm
   VAR f_canvasStrings
   VAR f_rectangle
   VAR f_x INIT 0
   VAR f_y INIT 0
   VAR f_formType
   METHOD initFields_PaintableForm()
   METHOD jinit_PaintableForm_4(l_title, l_items, l_backgroundBasicColor, l_foregroundBasicColor)
   METHOD init_2(l_rectangle, l_formType)
   METHOD getWidth_0()
ENDCLASS

CREATE CLASS PaintableForm_jstatics
   VAR f_NULL_PAINTABLE_FORM
   METHOD jclinit()
   METHOD getNullPaintableForm_0()
ENDCLASS

FUNCTION PaintableForm_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaintableForm_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaintableForm_jstatics
    ::f_NULL_PAINTABLE_FORM := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD initFields_PaintableForm() CLASS PaintableForm
   PaintableForm_jcls()
    ::f_canvasStrings := CanvasStrings_jcls():getInstance_0()
    ::f_rectangle := RectangleFactory_jcls():f_SINGLETON
    ::f_formType := FormTypeFactory_jcls():getInstance_0():f_NULL_FORM_TYPE
   RETURN Self

    
METHOD getNullPaintableForm_0() CLASS PaintableForm_jstatics
        IF ( JR_Eq( PaintableForm_jcls():f_NULL_PAINTABLE_FORM, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            PaintableForm_jcls():f_NULL_PAINTABLE_FORM := PaintableForm():jinit_PaintableForm_4( StringUtil_jcls():getInstance_0():f_EMPTY_STRING, JR_NewArray( 0, NIL ), BasicColorFactory_jcls():getInstance_0():f_BLACK, BasicColorFactory_jcls():getInstance_0():f_WHITE )
        ENDIF
        RETURN PaintableForm_jcls():f_NULL_PAINTABLE_FORM

    
METHOD jinit_PaintableForm_4(l_title, l_items, l_backgroundBasicColor, l_foregroundBasicColor) CLASS PaintableForm
        ::ABCustomForm:jinit_ABCustomForm_4( l_title, l_items, l_backgroundBasicColor, l_foregroundBasicColor )
        ::initFields_PaintableForm()
        ::setSelectedIndex_1( 0 )
   RETURN Self

    
METHOD init_2(l_rectangle, l_formType) CLASS PaintableForm
   LOCAL l_point
        Self:f_rectangle := l_rectangle
        l_point := Self:f_rectangle:getPoint_0()
        Self:f_x := l_point:getX_0()
        Self:f_y := l_point:getY_0()
        Self:f_formType := l_formType
    RETURN NIL

    
METHOD getWidth_0() CLASS PaintableForm
        RETURN Self:f_rectangle:getWidth_0()



