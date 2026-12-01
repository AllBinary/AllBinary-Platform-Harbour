// Generated Code Do Not Modify
// package org.allbinary.logic.control.validate
#include "hbclass.ch"

CREATE CLASS GenericValidator INHERIT ValidatorBase
   METHOD initFields_GenericValidator()
   METHOD jinit_GenericValidator_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
ENDCLASS

CREATE CLASS GenericValidator_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GenericValidator_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericValidator_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericValidator_jstatics
   RETURN Self

METHOD initFields_GenericValidator() CLASS GenericValidator
   GenericValidator_jcls()
   RETURN Self

    
METHOD jinit_GenericValidator_0() CLASS GenericValidator
   ::ValidatorBase:jinit_ValidatorBase_0()
   ::initFields_GenericValidator()
   RETURN Self

    
METHOD toValidationInfoDoc_0() CLASS GenericValidator
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS GenericValidator
        RETURN NIL



