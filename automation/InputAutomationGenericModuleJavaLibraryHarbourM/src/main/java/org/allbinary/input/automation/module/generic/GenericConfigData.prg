// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.generic
#include "hbclass.ch"

CREATE CLASS GenericConfigData INHERIT JObject
   METHOD initFields_GenericConfigData()
   METHOD jinit_GenericConfigData_0()
ENDCLASS

CREATE CLASS GenericConfigData_jstatics
   VAR f_RELATIVE_PATH INIT e"./"
   VAR f_CONFIG_PATH INIT e"modules/configs/"
   VAR f_MODULE_RELATIVE_PATH
   VAR f_GAME_MODULE_RELATIVE_PATH
   VAR f_MMO_GAME_MODULE_RELATIVE_PATH
   VAR f_FREE_MMO_GAME_MODULE_RELATIVE_PATH INIT e"free/"
   METHOD jclinit()
ENDCLASS

FUNCTION GenericConfigData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericConfigData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericConfigData_jstatics
    ::f_MODULE_RELATIVE_PATH := ( ( GenericConfigData_jcls():f_RELATIVE_PATH + GenericConfigData_jcls():f_CONFIG_PATH ) + e"allbinary/input/automation/module/" )
    ::f_GAME_MODULE_RELATIVE_PATH := ( GenericConfigData_jcls():f_MODULE_RELATIVE_PATH + e"game/" )
    ::f_MMO_GAME_MODULE_RELATIVE_PATH := ( GenericConfigData_jcls():f_GAME_MODULE_RELATIVE_PATH + e"mmog/" )
   RETURN Self

METHOD initFields_GenericConfigData() CLASS GenericConfigData
   GenericConfigData_jcls()
   RETURN Self

    
METHOD jinit_GenericConfigData_0() CLASS GenericConfigData
   ::JObject:jinit_JObject_0()
   ::initFields_GenericConfigData()
   RETURN Self



