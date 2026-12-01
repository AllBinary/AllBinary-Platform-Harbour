// Generated Code Do Not Modify
// package org.allbinary.game
#include "hbclass.ch"

CREATE CLASS BasicGameInfoFactory INHERIT JObject
   VAR f_currentReleaseIndex INIT 0
   VAR f_currentDestroyIndex INIT 0
   VAR f_total INIT 0
   METHOD initFields_BasicGameInfoFactory()
   METHOD jinit_BasicGameInfoFactory_0()
   METHOD init_1(l_total)
   METHOD isPeaked_0()
   METHOD howManyLeft_0()
ENDCLASS

CREATE CLASS BasicGameInfoFactory_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION BasicGameInfoFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicGameInfoFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicGameInfoFactory_jstatics
    ::f_SINGLETON := BasicGameInfoFactory():jinit_BasicGameInfoFactory_0()
   RETURN Self

METHOD initFields_BasicGameInfoFactory() CLASS BasicGameInfoFactory
   BasicGameInfoFactory_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS BasicGameInfoFactory_jstatics
        RETURN BasicGameInfoFactory_jcls():f_SINGLETON

    
METHOD jinit_BasicGameInfoFactory_0() CLASS BasicGameInfoFactory
   ::JObject:jinit_JObject_0()
   ::initFields_BasicGameInfoFactory()
   RETURN Self

    
METHOD init_1(l_total) CLASS BasicGameInfoFactory
        Self:f_currentReleaseIndex := 0
        Self:f_currentDestroyIndex := 0
        Self:f_total := l_total
    RETURN NIL

    
METHOD isPeaked_0() CLASS BasicGameInfoFactory
        IF ( Self:f_currentDestroyIndex >= Self:f_total )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD howManyLeft_0() CLASS BasicGameInfoFactory
        RETURN JR_I32( Self:f_total - Self:f_currentDestroyIndex )



