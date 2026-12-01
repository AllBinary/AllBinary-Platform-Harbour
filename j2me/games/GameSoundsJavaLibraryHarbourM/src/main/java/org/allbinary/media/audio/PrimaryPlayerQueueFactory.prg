// Generated Code Do Not Modify
// package org.allbinary.media.audio
#include "hbclass.ch"

CREATE CLASS PrimaryPlayerQueueFactory INHERIT JObject
   METHOD initFields_PrimaryPlayerQueueFactory()
   METHOD jinit_PrimaryPlayerQueueFactory_0()
ENDCLASS

CREATE CLASS PrimaryPlayerQueueFactory_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION PrimaryPlayerQueueFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PrimaryPlayerQueueFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PrimaryPlayerQueueFactory_jstatics
    ::f_SINGLETON := PlayerQueue():jinit_PlayerQueue_1( 4 )
   RETURN Self

METHOD initFields_PrimaryPlayerQueueFactory() CLASS PrimaryPlayerQueueFactory
   PrimaryPlayerQueueFactory_jcls()
   RETURN Self

METHOD jinit_PrimaryPlayerQueueFactory_0() CLASS PrimaryPlayerQueueFactory
   ::JObject:jinit_JObject_0()
   ::initFields_PrimaryPlayerQueueFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS PrimaryPlayerQueueFactory_jstatics
        RETURN PrimaryPlayerQueueFactory_jcls():f_SINGLETON



