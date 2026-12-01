// Generated Code Do Not Modify
// package org.allbinary
#include "hbclass.ch"

CREATE CLASS PostGameCommandFactory INHERIT JObject
   METHOD initFields_PostGameCommandFactory()
   METHOD jinit_PostGameCommandFactory_0()
   METHOD addCommands_1(l_canvas)
ENDCLASS

CREATE CLASS PostGameCommandFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION PostGameCommandFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PostGameCommandFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PostGameCommandFactory_jstatics
    ::f_instance := PostGameCommandFactory():jinit_PostGameCommandFactory_0()
   RETURN Self

METHOD initFields_PostGameCommandFactory() CLASS PostGameCommandFactory
   PostGameCommandFactory_jcls()
   RETURN Self

METHOD jinit_PostGameCommandFactory_0() CLASS PostGameCommandFactory
   ::JObject:jinit_JObject_0()
   ::initFields_PostGameCommandFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS PostGameCommandFactory_jstatics
        RETURN PostGameCommandFactory_jcls():f_instance

    
METHOD addCommands_1(l_canvas) CLASS PostGameCommandFactory
   LOCAL l_operatingSystemInterface, l_gameCommandsFactory
        l_operatingSystemInterface := OperatingSystemFactory_jcls():getInstance_0():getOperatingSystemInstance_0()
        l_gameCommandsFactory := GameCommandsFactory_jcls():getInstance_0()
        IF ( ! l_operatingSystemInterface:isOverScan_0() )
            l_canvas:addCommand_1( l_gameCommandsFactory:f_TOGGLE_KEYBOARD )
        ENDIF
        MultiPlayerGameFeatureFactory_jcls():getInstance_0():addCommands_1( l_canvas )
    RETURN NIL



