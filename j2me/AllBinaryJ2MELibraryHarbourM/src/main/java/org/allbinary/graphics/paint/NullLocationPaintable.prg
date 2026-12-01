// Generated Code Do Not Modify
// package org.allbinary.graphics.paint
#include "hbclass.ch"

CREATE CLASS NullLocationPaintable INHERIT LocationPaintable
   METHOD initFields_NullLocationPaintable()
   METHOD jinit_NullLocationPaintable_0()
ENDCLASS

CREATE CLASS NullLocationPaintable_jstatics
   VAR f_instanceC
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION NullLocationPaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullLocationPaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullLocationPaintable_jstatics
    ::f_instanceC := NullLocationPaintable():jinit_NullLocationPaintable_0()
   RETURN Self

METHOD initFields_NullLocationPaintable() CLASS NullLocationPaintable
   NullLocationPaintable_jcls()
   RETURN Self

METHOD jinit_NullLocationPaintable_0() CLASS NullLocationPaintable
   ::LocationPaintable:jinit_LocationPaintable_0()
   ::initFields_NullLocationPaintable()
   RETURN Self

    
METHOD getInstance_0() CLASS NullLocationPaintable_jstatics
        RETURN NullLocationPaintable_jcls():f_instanceC



