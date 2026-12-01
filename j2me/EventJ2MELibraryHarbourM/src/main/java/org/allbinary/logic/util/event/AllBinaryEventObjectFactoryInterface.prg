// Generated Code Do Not Modify
// package org.allbinary.logic.util.event
#include "hbclass.ch"

CREATE CLASS AllBinaryEventObjectFactoryInterface INHERIT JObject
   MESSAGE jinit_AllBinaryEventObjectFactoryInterface_0 METHOD jm1()
   METHOD getInstance_0()
ENDCLASS

CREATE CLASS AllBinaryEventObjectFactoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AllBinaryEventObjectFactoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryEventObjectFactoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryEventObjectFactoryInterface_jstatics
   RETURN Self

METHOD jm1() CLASS AllBinaryEventObjectFactoryInterface
   RETURN Self

    
METHOD getInstance_0() CLASS AllBinaryEventObjectFactoryInterface
   Break( JR_AbstractMethod( "getInstance" ) )
   RETURN NIL



