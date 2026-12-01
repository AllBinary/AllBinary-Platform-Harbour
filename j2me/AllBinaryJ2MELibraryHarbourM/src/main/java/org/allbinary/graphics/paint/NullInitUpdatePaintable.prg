// Generated Code Do Not Modify
// package org.allbinary.graphics.paint
#include "hbclass.ch"

CREATE CLASS NullInitUpdatePaintable INHERIT InitUpdatePaintable
   METHOD initFields_NullInitUpdatePaintable()
   METHOD jinit_NullInitUpdatePaintable_0()
ENDCLASS

CREATE CLASS NullInitUpdatePaintable_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION NullInitUpdatePaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullInitUpdatePaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullInitUpdatePaintable_jstatics
    ::f_SINGLETON := NullInitUpdatePaintable():jinit_NullInitUpdatePaintable_0()
   RETURN Self

METHOD initFields_NullInitUpdatePaintable() CLASS NullInitUpdatePaintable
   NullInitUpdatePaintable_jcls()
   RETURN Self

    
METHOD jinit_NullInitUpdatePaintable_0() CLASS NullInitUpdatePaintable
   ::InitUpdatePaintable:jinit_InitUpdatePaintable_0()
   ::initFields_NullInitUpdatePaintable()
   RETURN Self

    
METHOD getInstance_0() CLASS NullInitUpdatePaintable_jstatics
        RETURN NullInitUpdatePaintable_jcls():f_SINGLETON



