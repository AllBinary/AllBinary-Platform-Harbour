// Generated Code Do Not Modify
// package org.allbinary.data.tables
#include "hbclass.ch"

CREATE CLASS TableDataFactory INHERIT JObject
   VAR f_INTEGER_MAX_VALUE_STRING
   VAR f_ZERO_STRING
   METHOD initFields_TableDataFactory()
   METHOD jinit_TableDataFactory_0()
ENDCLASS

CREATE CLASS TableDataFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TableDataFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TableDataFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TableDataFactory_jstatics
    ::f_instance := TableDataFactory():jinit_TableDataFactory_0()
   RETURN Self

METHOD initFields_TableDataFactory() CLASS TableDataFactory
   TableDataFactory_jcls()
    ::f_INTEGER_MAX_VALUE_STRING := Integer_jcls():toString_1( Integer_jcls():f_MAX_VALUE )
    ::f_ZERO_STRING := CommonPhoneStrings_jcls():getInstance_0():f_ZERO
   RETURN Self

METHOD jinit_TableDataFactory_0() CLASS TableDataFactory
   ::JObject:jinit_JObject_0()
   ::initFields_TableDataFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS TableDataFactory_jstatics
        RETURN TableDataFactory_jcls():f_instance



