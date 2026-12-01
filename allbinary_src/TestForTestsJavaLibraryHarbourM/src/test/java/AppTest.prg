// Generated Code Do Not Modify
#include "hbclass.ch"

CREATE CLASS AppTest INHERIT JObject
   METHOD initFields_AppTest()
   METHOD jinit_AppTest_0()
   METHOD testAddition_0()
   METHOD testStringEquality_0()
   METHOD testBooleanAssertions_0()
ENDCLASS

CREATE CLASS AppTest_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AppTest_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AppTest_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AppTest_jstatics
   RETURN Self

METHOD initFields_AppTest() CLASS AppTest
   AppTest_jcls()
   RETURN Self

METHOD jinit_AppTest_0() CLASS AppTest
   ::JObject:jinit_JObject_0()
   ::initFields_AppTest()
   RETURN Self

    
METHOD testAddition_0() CLASS AppTest
        Assertions_jcls():assertEquals_2( 2, JR_I32( 1 + 1 ) )
    RETURN NIL

    
METHOD testStringEquality_0() CLASS AppTest
   LOCAL l_expected, l_actual
        l_expected := e"Hello World!"
        l_actual := e"Hello World!"
        Assertions_jcls():assertEquals_2( l_expected, l_actual )
    RETURN NIL

    
METHOD testBooleanAssertions_0() CLASS AppTest
        Assertions_jcls():assertTrue_1( .T. )
        Assertions_jcls():assertFalse_1( .F. )
    RETURN NIL



