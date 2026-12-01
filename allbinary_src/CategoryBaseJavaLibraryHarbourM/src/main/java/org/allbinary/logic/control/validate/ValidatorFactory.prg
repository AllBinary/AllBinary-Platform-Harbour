// Generated Code Do Not Modify
// package org.allbinary.logic.control.validate
#include "hbclass.ch"

CREATE CLASS ValidatorFactory INHERIT JObject
   METHOD initFields_ValidatorFactory()
   METHOD jinit_ValidatorFactory_0()
ENDCLASS

CREATE CLASS ValidatorFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ValidatorFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ValidatorFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ValidatorFactory_jstatics
   RETURN Self

METHOD initFields_ValidatorFactory() CLASS ValidatorFactory
   ValidatorFactory_jcls()
   RETURN Self

    
METHOD jinit_ValidatorFactory_0() CLASS ValidatorFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ValidatorFactory()
   RETURN Self



