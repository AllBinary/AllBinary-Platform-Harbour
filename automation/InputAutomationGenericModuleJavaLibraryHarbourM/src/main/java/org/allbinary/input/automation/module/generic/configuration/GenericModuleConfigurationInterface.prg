// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.generic.configuration
#include "hbclass.ch"

CREATE CLASS GenericModuleConfigurationInterface INHERIT JObject
   MESSAGE jinit_GenericModuleConfigurationInterface_0 METHOD jm1()
   METHOD getSelectedGenericProfile_0()
   METHOD setSelectedGenericProfile_1(l_selectedGenericProfile)
ENDCLASS

CREATE CLASS GenericModuleConfigurationInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GenericModuleConfigurationInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericModuleConfigurationInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericModuleConfigurationInterface_jstatics
   RETURN Self

METHOD jm1() CLASS GenericModuleConfigurationInterface
   RETURN Self

    
METHOD getSelectedGenericProfile_0() CLASS GenericModuleConfigurationInterface
   Break( JR_AbstractMethod( "getSelectedGenericProfile" ) )
   RETURN NIL

    
METHOD setSelectedGenericProfile_1(l_selectedGenericProfile) CLASS GenericModuleConfigurationInterface
   Break( JR_AbstractMethod( "setSelectedGenericProfile" ) )
   RETURN NIL



