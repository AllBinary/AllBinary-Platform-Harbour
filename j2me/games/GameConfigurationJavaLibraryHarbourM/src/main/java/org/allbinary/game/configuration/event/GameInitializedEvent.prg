// Generated Code Do Not Modify
// package org.allbinary.game.configuration.event
#include "hbclass.ch"

CREATE CLASS GameInitializedEvent INHERIT AllBinaryEventObject
   VAR f_resourceLoadingLevel
   VAR f_level INIT 0
   METHOD initFields_GameInitializedEvent()
   METHOD jinit_GameInitializedEvent_1(l_anyType)
   METHOD setLevel_1(l_level)
   METHOD getLevel_0()
   METHOD setResourceLoadingLevel_1(l_resourceLoadingLevel)
   METHOD getResourceLoadingLevel_0()
ENDCLASS

CREATE CLASS GameInitializedEvent_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameInitializedEvent_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameInitializedEvent_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameInitializedEvent_jstatics
   RETURN Self

METHOD initFields_GameInitializedEvent() CLASS GameInitializedEvent
   GameInitializedEvent_jcls()
    ::f_resourceLoadingLevel := ResourceLoadingLevelFactory_jcls():getInstance_0():f_LEVEL
   RETURN Self

    
METHOD jinit_GameInitializedEvent_1(l_anyType) CLASS GameInitializedEvent
        ::AllBinaryEventObject:jinit_AllBinaryEventObject_1( l_anyType )
        ::initFields_GameInitializedEvent()
   RETURN Self

    
METHOD setLevel_1(l_level) CLASS GameInitializedEvent
        Self:f_level := l_level
        Self:f_resourceLoadingLevel := ResourceLoadingLevelFactory_jcls():getInstance_0():f_LEVEL
    RETURN NIL

    
METHOD getLevel_0() CLASS GameInitializedEvent
        RETURN Self:f_level

    
METHOD setResourceLoadingLevel_1(l_resourceLoadingLevel) CLASS GameInitializedEvent
        Self:f_resourceLoadingLevel := l_resourceLoadingLevel
        Self:f_level := Self:f_resourceLoadingLevel:getLevel_0()
    RETURN NIL

    
METHOD getResourceLoadingLevel_0() CLASS GameInitializedEvent
        RETURN Self:f_resourceLoadingLevel



