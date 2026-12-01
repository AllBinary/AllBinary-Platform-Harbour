// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS KeyFactoryInitializer INHERIT Init
   VAR f_logUtil
   METHOD initFields_KeyFactoryInitializer()
   METHOD jinit_KeyFactoryInitializer_0()
   METHOD init_0()
ENDCLASS

CREATE CLASS KeyFactoryInitializer_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION KeyFactoryInitializer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := KeyFactoryInitializer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS KeyFactoryInitializer_jstatics
   RETURN Self

METHOD initFields_KeyFactoryInitializer() CLASS KeyFactoryInitializer
   KeyFactoryInitializer_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jinit_KeyFactoryInitializer_0() CLASS KeyFactoryInitializer
   ::Init:jinit_Init_0()
   ::initFields_KeyFactoryInitializer()
   RETURN Self

    
METHOD init_0() CLASS KeyFactoryInitializer
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_INIT )
        SmallIntegerSingletonFactory_jcls():getInstance_0():initWithRange_2( 0x2D0, 6 )
    RETURN NIL



