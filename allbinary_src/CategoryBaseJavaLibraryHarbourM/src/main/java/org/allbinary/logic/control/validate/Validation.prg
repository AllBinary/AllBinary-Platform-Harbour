// Generated Code Do Not Modify
// package org.allbinary.logic.control.validate
#include "hbclass.ch"

CREATE CLASS Validation INHERIT JObject
   VAR f_commonStrings
   METHOD initFields_Validation()
   METHOD jifaces()
   METHOD jinit_Validation_0()
   METHOD isValid_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD toValidationInfoDoc_0()
   METHOD validationInfo_0()
ENDCLASS

CREATE CLASS Validation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Validation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Validation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Validation_jstatics
   RETURN Self

METHOD initFields_Validation() CLASS Validation
   Validation_jcls()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS Validation
   RETURN " ValidationInterface " + ::JObject:jifaces()

METHOD jinit_Validation_0() CLASS Validation
   ::JObject:jinit_JObject_0()
   ::initFields_Validation()
   RETURN Self

    
METHOD isValid_0() CLASS Validation
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD toValidationInfoNode_1(l_document) CLASS Validation
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD toValidationInfoDoc_0() CLASS Validation
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD validationInfo_0() CLASS Validation
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )



