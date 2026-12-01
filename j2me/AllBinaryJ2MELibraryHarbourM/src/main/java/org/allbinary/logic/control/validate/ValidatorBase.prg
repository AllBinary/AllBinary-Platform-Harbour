// Generated Code Do Not Modify
// package org.allbinary.logic.control.validate
#include "hbclass.ch"

CREATE CLASS ValidatorBase INHERIT JObject
   METHOD initFields_ValidatorBase()
   METHOD jifaces()
   METHOD jinit_ValidatorBase_0()
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toHashtable_0()
   METHOD toList_0()
ENDCLASS

CREATE CLASS ValidatorBase_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ValidatorBase_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ValidatorBase_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ValidatorBase_jstatics
    ::f_instance := ValidatorBase():jinit_ValidatorBase_0()
   RETURN Self

METHOD initFields_ValidatorBase() CLASS ValidatorBase
   ValidatorBase_jcls()
   RETURN Self

METHOD jifaces() CLASS ValidatorBase
   RETURN " ValidatorBaseInterface " + ::JObject:jifaces()

    
METHOD getInstance_0() CLASS ValidatorBase_jstatics
        RETURN ValidatorBase_jcls():f_instance

    
METHOD jinit_ValidatorBase_0() CLASS ValidatorBase
   ::JObject:jinit_JObject_0()
   ::initFields_ValidatorBase()
   RETURN Self

    
METHOD isValid_0() CLASS ValidatorBase
        RETURN BooleanFactory_jcls():getInstance_0():f_TRUE

    
METHOD validationInfo_0() CLASS ValidatorBase
        RETURN StringUtil_jcls():getInstance_0():f_EMPTY_STRING

    
METHOD toHashtable_0() CLASS ValidatorBase
        RETURN StdUtil_jcls():getInstance_0():f_NULL_TABLE

    
METHOD toList_0() CLASS ValidatorBase
        RETURN BasicArrayListUtil_jcls():getInstance_0():getImmutableInstance_0()



