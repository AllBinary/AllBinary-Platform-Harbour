// Generated Code Do Not Modify
// package org.allbinary.logic.util.cache
#include "hbclass.ch"

CREATE CLASS AllBinaryObjectFactoryInterface INHERIT JObject
   MESSAGE jinit_AllBinaryObjectFactoryInterface_0 METHOD jm1()
   METHOD getInstance_0()
ENDCLASS

CREATE CLASS AllBinaryObjectFactoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AllBinaryObjectFactoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryObjectFactoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryObjectFactoryInterface_jstatics
   RETURN Self

METHOD jm1() CLASS AllBinaryObjectFactoryInterface
   RETURN Self

    
METHOD getInstance_0() CLASS AllBinaryObjectFactoryInterface
   Break( JR_AbstractMethod( "getInstance" ) )
   RETURN NIL



