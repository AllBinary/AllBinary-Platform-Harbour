// Generated Code Do Not Modify
// package org.allbinary.thirdparty.store
#include "hbclass.ch"

CREATE CLASS LongArrayIdentifierInterface INHERIT JObject
   MESSAGE jinit_LongArrayIdentifierInterface_0 METHOD jm1()
   METHOD getLongArrayIdentifier_0()
ENDCLASS

CREATE CLASS LongArrayIdentifierInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LongArrayIdentifierInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LongArrayIdentifierInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LongArrayIdentifierInterface_jstatics
   RETURN Self

METHOD jm1() CLASS LongArrayIdentifierInterface
   RETURN Self

    
METHOD getLongArrayIdentifier_0() CLASS LongArrayIdentifierInterface
   Break( JR_AbstractMethod( "getLongArrayIdentifier" ) )
   RETURN NIL



