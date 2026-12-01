// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS PreGameLockableFormPaintableFactory INHERIT ItemPaintableFactory
   VAR f_lockedIndex INIT 0
   MESSAGE initFields_PreGameLockableFormPa_9d2878aa3f METHOD jm1()
   MESSAGE jinit_PreGameLockableFormPaintableFactory_1 METHOD jm2(l_lockedIndex)
   METHOD getInstanceItemPaintable_1(l_paintableForm)
ENDCLASS

CREATE CLASS PreGameLockableFormPaintableFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PreGameLockableFormPaintableFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PreGameLockableFormPaintableFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PreGameLockableFormPaintableFactory_jstatics
   RETURN Self

METHOD jm1() CLASS PreGameLockableFormPaintableFactory
   PreGameLockableFormPaintableFactory_jcls()
   RETURN Self

    
METHOD jm2(l_lockedIndex) CLASS PreGameLockableFormPaintableFactory
   ::ItemPaintableFactory:jinit_ItemPaintableFactory_0()
   ::initFields_PreGameLockableFormPa_9d2878aa3f()
        Self:f_lockedIndex := l_lockedIndex
   RETURN Self

    
METHOD getInstanceItemPaintable_1(l_paintableForm) CLASS PreGameLockableFormPaintableFactory
        RETURN PreGameLockablePaintable():jinit_PreGameLockablePaintable_2( l_paintableForm, Self:f_lockedIndex )



