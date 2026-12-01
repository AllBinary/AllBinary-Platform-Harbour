// Generated Code Do Not Modify
// package org.allbinary.logic.communication.log
#include "hbclass.ch"

CREATE CLASS TestRemoteLogUtil INHERIT JObject
   METHOD initFields_TestRemoteLogUtil()
   METHOD jinit_TestRemoteLogUtil_0()
ENDCLASS

CREATE CLASS TestRemoteLogUtil_jstatics
   VAR f_PATH INIT e"G:\\mnt\\bc\\mydev\\work\\allbinary_src\\licensing\\data\\"
   METHOD jclinit()
   METHOD main_1(l_args)
ENDCLASS

FUNCTION TestRemoteLogUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TestRemoteLogUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TestRemoteLogUtil_jstatics
   RETURN Self

METHOD initFields_TestRemoteLogUtil() CLASS TestRemoteLogUtil
   TestRemoteLogUtil_jcls()
   RETURN Self

    
METHOD jinit_TestRemoteLogUtil_0() CLASS TestRemoteLogUtil
   LOCAL l_logUtil, l_commonStrings
   ::JObject:jinit_JObject_0()
   ::initFields_TestRemoteLogUtil()
        Globals_jcls():getInstance_0():init_2( JR_GetClass( Self ):getClassLoader_0(), TestRemoteLogUtil_jcls():f_PATH )
        l_logUtil := LogUtil_jcls():getInstance_0()
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        l_logUtil:put_4( l_commonStrings:f_EXCEPTION, e"Test", e"TestClass", Exception():jinit_Exception_1( e"Pretend Exception" ) )
   RETURN Self

    
METHOD main_1(l_args) CLASS TestRemoteLogUtil_jstatics
        TestRemoteLogUtil():jinit_TestRemoteLogUtil_0()
    RETURN NIL



