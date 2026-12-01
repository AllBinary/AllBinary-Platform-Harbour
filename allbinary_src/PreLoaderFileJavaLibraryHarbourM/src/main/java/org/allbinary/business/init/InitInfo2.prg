// Generated Code Do Not Modify
// package org.allbinary.business.init
#include "hbclass.ch"

CREATE CLASS InitInfo2 INHERIT JObject
   VAR f_directory
   METHOD initFields_InitInfo2()
   METHOD jinit_InitInfo2_0()
   METHOD isTestHtmlPathValid_1(l_value)
   METHOD isMainPathValid_1(l_value)
ENDCLASS

CREATE CLASS InitInfo2_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION InitInfo2_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InitInfo2_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InitInfo2_jstatics
    ::f_instance := InitInfo2():jinit_InitInfo2_0()
   RETURN Self

METHOD initFields_InitInfo2() CLASS InitInfo2
   InitInfo2_jcls()
    ::f_directory := JDirectory_jcls():getInstance_0()
   RETURN Self

METHOD jinit_InitInfo2_0() CLASS InitInfo2
   ::JObject:jinit_JObject_0()
   ::initFields_InitInfo2()
   RETURN Self

    
METHOD getInstance_0() CLASS InitInfo2_jstatics
        RETURN InitInfo2_jcls():f_instance

    
METHOD isTestHtmlPathValid_1(l_value) CLASS InitInfo2
        RETURN Self:f_directory:create_1( l_value )

    
METHOD isMainPathValid_1(l_value) CLASS InitInfo2
        RETURN Self:f_directory:create_1( l_value )



