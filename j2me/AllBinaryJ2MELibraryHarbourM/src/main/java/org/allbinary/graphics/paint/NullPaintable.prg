// Generated Code Do Not Modify
// package org.allbinary.graphics.paint
#include "hbclass.ch"

CREATE CLASS NullPaintable INHERIT Paintable
   METHOD initFields_NullPaintable()
   METHOD jinit_NullPaintable_0()
ENDCLASS

CREATE CLASS NullPaintable_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION NullPaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullPaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullPaintable_jstatics
    ::f_SINGLETON := NullPaintable():jinit_NullPaintable_0()
   RETURN Self

METHOD initFields_NullPaintable() CLASS NullPaintable
   NullPaintable_jcls()
   RETURN Self

    
METHOD jinit_NullPaintable_0() CLASS NullPaintable
   ::Paintable:jinit_Paintable_0()
   ::initFields_NullPaintable()
   RETURN Self

    
METHOD getInstance_0() CLASS NullPaintable_jstatics
        RETURN NullPaintable_jcls():f_SINGLETON



