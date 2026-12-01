// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS BasicTouchButtonCellPositionFactory INHERIT JObject
   MESSAGE initFields_BasicTouchButtonCellP_237ee13c4b METHOD jm1()
   MESSAGE jinit_BasicTouchButtonCellPositionFactory_0 METHOD jm2()
ENDCLASS

CREATE CLASS BasicTouchButtonCellPositionFactory_jstatics
   METHOD jclinit()
   METHOD init_0()
ENDCLASS

FUNCTION BasicTouchButtonCellPositionFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicTouchButtonCellPositionFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicTouchButtonCellPositionFactory_jstatics
   RETURN Self

METHOD jm1() CLASS BasicTouchButtonCellPositionFactory
   BasicTouchButtonCellPositionFactory_jcls()
   RETURN Self

    
METHOD jm2() CLASS BasicTouchButtonCellPositionFactory
   ::JObject:jinit_JObject_0()
   ::initFields_BasicTouchButtonCellP_237ee13c4b()
   RETURN Self

    
METHOD init_0() CLASS BasicTouchButtonCellPositionFactory_jstatics
    RETURN NIL



