// Generated Code Do Not Modify
// package org.allbinary.media.audio
#include "hbclass.ch"

CREATE CLASS SecondaryPlayerQueueFactory INHERIT JObject
   MESSAGE initFields_SecondaryPlayerQueueFactory METHOD jm1()
   METHOD jinit_SecondaryPlayerQueueFactory_0()
ENDCLASS

CREATE CLASS SecondaryPlayerQueueFactory_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION SecondaryPlayerQueueFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SecondaryPlayerQueueFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SecondaryPlayerQueueFactory_jstatics
    ::f_SINGLETON := PlayerQueue():jinit_PlayerQueue_1( 4 )
   RETURN Self

METHOD jm1() CLASS SecondaryPlayerQueueFactory
   SecondaryPlayerQueueFactory_jcls()
   RETURN Self

METHOD jinit_SecondaryPlayerQueueFactory_0() CLASS SecondaryPlayerQueueFactory
   ::JObject:jinit_JObject_0()
   ::initFields_SecondaryPlayerQueueFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS SecondaryPlayerQueueFactory_jstatics
        RETURN SecondaryPlayerQueueFactory_jcls():f_SINGLETON



