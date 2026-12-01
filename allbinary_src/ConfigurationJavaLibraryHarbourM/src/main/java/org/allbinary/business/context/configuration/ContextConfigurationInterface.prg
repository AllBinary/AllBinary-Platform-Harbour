// Generated Code Do Not Modify
// package org.allbinary.business.context.configuration
#include "hbclass.ch"

CREATE CLASS ContextConfigurationInterface INHERIT JObject
   MESSAGE jinit_ContextConfigurationInterface_0 METHOD jm1()
   MESSAGE getEmailServerConfigurationInterface_0 METHOD jm2()
   MESSAGE setEmailServerConfigurationInterface_1 METHOD jm3(l_emailServerConfigurationInterface)
ENDCLASS

CREATE CLASS ContextConfigurationInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ContextConfigurationInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ContextConfigurationInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ContextConfigurationInterface_jstatics
   RETURN Self

METHOD jm1() CLASS ContextConfigurationInterface
   RETURN Self

    
METHOD jm2() CLASS ContextConfigurationInterface
   Break( JR_AbstractMethod( "getEmailServerConfigurationInterface" ) )
   RETURN NIL

    
METHOD jm3(l_emailServerConfigurationInterface) CLASS ContextConfigurationInterface
   Break( JR_AbstractMethod( "setEmailServerConfigurationInterface" ) )
   RETURN NIL



