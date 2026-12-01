// Generated Code Do Not Modify
// package org.allbinary.logic.control.validate
#include "hbclass.ch"

CREATE CLASS ValidatorBaseInterface INHERIT JObject
   METHOD jinit_ValidatorBaseInterface_0()
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toHashtable_0()
   METHOD toList_0()
ENDCLASS

CREATE CLASS ValidatorBaseInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ValidatorBaseInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ValidatorBaseInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ValidatorBaseInterface_jstatics
   RETURN Self

METHOD jinit_ValidatorBaseInterface_0() CLASS ValidatorBaseInterface
   RETURN Self

    
METHOD isValid_0() CLASS ValidatorBaseInterface
   Break( JR_AbstractMethod( "isValid" ) )
   RETURN NIL

    
METHOD validationInfo_0() CLASS ValidatorBaseInterface
   Break( JR_AbstractMethod( "validationInfo" ) )
   RETURN NIL

    
METHOD toHashtable_0() CLASS ValidatorBaseInterface
   Break( JR_AbstractMethod( "toHashtable" ) )
   RETURN NIL

    
METHOD toList_0() CLASS ValidatorBaseInterface
   Break( JR_AbstractMethod( "toList" ) )
   RETURN NIL



