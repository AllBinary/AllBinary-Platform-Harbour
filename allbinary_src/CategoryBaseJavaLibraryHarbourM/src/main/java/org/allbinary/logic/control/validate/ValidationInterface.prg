// Generated Code Do Not Modify
// package org.allbinary.logic.control.validate
#include "hbclass.ch"

CREATE CLASS ValidationInterface INHERIT JObject
   METHOD jinit_ValidationInterface_0()
   METHOD isValid_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD toValidationInfoDoc_0()
   METHOD validationInfo_0()
ENDCLASS

CREATE CLASS ValidationInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ValidationInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ValidationInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ValidationInterface_jstatics
   RETURN Self

METHOD jinit_ValidationInterface_0() CLASS ValidationInterface
   RETURN Self

    
METHOD isValid_0() CLASS ValidationInterface
   Break( JR_AbstractMethod( "isValid" ) )
   RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS ValidationInterface
   Break( JR_AbstractMethod( "toValidationInfoNode" ) )
   RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS ValidationInterface
   Break( JR_AbstractMethod( "toValidationInfoDoc" ) )
   RETURN NIL

    
METHOD validationInfo_0() CLASS ValidationInterface
   Break( JR_AbstractMethod( "validationInfo" ) )
   RETURN NIL



