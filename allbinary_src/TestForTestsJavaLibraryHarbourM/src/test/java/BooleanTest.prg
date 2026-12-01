// Generated Code Do Not Modify
#include "hbclass.ch"

CREATE CLASS BooleanTest INHERIT JObject
   METHOD initFields_BooleanTest()
   METHOD jinit_BooleanTest_0()
ENDCLASS

CREATE CLASS BooleanTest_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BooleanTest_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BooleanTest_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BooleanTest_jstatics
   RETURN Self

METHOD initFields_BooleanTest() CLASS BooleanTest
   BooleanTest_jcls()
   RETURN Self

METHOD jinit_BooleanTest_0() CLASS BooleanTest
   ::JObject:jinit_JObject_0()
   ::initFields_BooleanTest()
   RETURN Self



