// Generated Code Do Not Modify
// package org.allbinary.graphics.form
#include "hbclass.ch"

CREATE CLASS FormPaintable INHERIT Paintable
   VAR f_form
   METHOD initFields_FormPaintable()
   METHOD jinit_FormPaintable_1(l_form)
   METHOD paint_1(l_graphics)
   METHOD getForm_0()
ENDCLASS

CREATE CLASS FormPaintable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION FormPaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FormPaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FormPaintable_jstatics
   RETURN Self

METHOD initFields_FormPaintable() CLASS FormPaintable
   FormPaintable_jcls()
   RETURN Self

    
METHOD jinit_FormPaintable_1(l_form) CLASS FormPaintable
   ::Paintable:jinit_Paintable_0()
   ::initFields_FormPaintable()
        Self:f_form := l_form
   RETURN Self

    
METHOD paint_1(l_graphics) CLASS FormPaintable
        Self:f_form:paint_1( l_graphics )
    RETURN NIL

    
METHOD getForm_0() CLASS FormPaintable
        RETURN Self:f_form



