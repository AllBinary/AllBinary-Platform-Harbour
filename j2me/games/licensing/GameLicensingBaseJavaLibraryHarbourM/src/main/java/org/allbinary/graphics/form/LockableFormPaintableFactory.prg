// Generated Code Do Not Modify
// package org.allbinary.graphics.form
#include "hbclass.ch"

CREATE CLASS LockableFormPaintableFactory INHERIT ItemPaintableFactory
   VAR f_lockedIndex INIT 0
   MESSAGE initFields_LockableFormPaintableFactory METHOD jm1()
   MESSAGE jinit_LockableFormPaintableFactory_1 METHOD jm2(l_lockedIndex)
   METHOD getInstanceItemPaintable_1(l_paintableForm)
ENDCLASS

CREATE CLASS LockableFormPaintableFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LockableFormPaintableFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LockableFormPaintableFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LockableFormPaintableFactory_jstatics
   RETURN Self

METHOD jm1() CLASS LockableFormPaintableFactory
   LockableFormPaintableFactory_jcls()
   RETURN Self

    
METHOD jm2(l_lockedIndex) CLASS LockableFormPaintableFactory
   ::ItemPaintableFactory:jinit_ItemPaintableFactory_0()
   ::initFields_LockableFormPaintableFactory()
        Self:f_lockedIndex := l_lockedIndex
   RETURN Self

    
METHOD getInstanceItemPaintable_1(l_paintableForm) CLASS LockableFormPaintableFactory
        RETURN LockablePaintable():jinit_LockablePaintable_1( Self:f_lockedIndex )



