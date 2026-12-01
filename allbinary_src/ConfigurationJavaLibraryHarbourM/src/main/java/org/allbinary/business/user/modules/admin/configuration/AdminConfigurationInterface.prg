// Generated Code Do Not Modify
// package org.allbinary.business.user.modules.admin.configuration
#include "hbclass.ch"

CREATE CLASS AdminConfigurationInterface INHERIT JObject
   METHOD jinit_AdminConfigurationInterface_0()
   METHOD write_0()
   METHOD getContextConfigurationInterface_0()
   METHOD setContextConfigurationInterface_1(l_contextConfigurationInterface)
ENDCLASS

CREATE CLASS AdminConfigurationInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdminConfigurationInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdminConfigurationInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdminConfigurationInterface_jstatics
   RETURN Self

METHOD jinit_AdminConfigurationInterface_0() CLASS AdminConfigurationInterface
   RETURN Self

    
METHOD write_0() CLASS AdminConfigurationInterface
   Break( JR_AbstractMethod( "write" ) )
   RETURN NIL

    
METHOD getContextConfigurationInterface_0() CLASS AdminConfigurationInterface
   Break( JR_AbstractMethod( "getContextConfigurationInterface" ) )
   RETURN NIL

    
METHOD setContextConfigurationInterface_1(l_contextConfigurationInterface) CLASS AdminConfigurationInterface
   Break( JR_AbstractMethod( "setContextConfigurationInterface" ) )
   RETURN NIL



