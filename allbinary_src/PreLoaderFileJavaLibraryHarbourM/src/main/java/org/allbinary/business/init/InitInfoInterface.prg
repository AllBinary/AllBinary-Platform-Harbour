// Generated Code Do Not Modify
// package org.allbinary.business.init
#include "hbclass.ch"

CREATE CLASS InitInfoInterface INHERIT JObject
   METHOD jinit_InitInfoInterface_0()
   METHOD isTesting_0()
   METHOD getTesting_0()
   METHOD getTestHtmlPath_0()
   METHOD getMainPath_0()
   METHOD setTesting_1(l_value)
   METHOD setTestHtmlPath_1(l_value)
   METHOD setMainPath_1(l_value)
   METHOD isTestingValid_1(l_testing)
   METHOD isTestHtmlPathValid_1(l_value)
   METHOD isMainPathValid_1(l_value)
ENDCLASS

CREATE CLASS InitInfoInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InitInfoInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InitInfoInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InitInfoInterface_jstatics
   RETURN Self

METHOD jinit_InitInfoInterface_0() CLASS InitInfoInterface
   RETURN Self

    
METHOD isTesting_0() CLASS InitInfoInterface
   Break( JR_AbstractMethod( "isTesting" ) )
   RETURN NIL

    
METHOD getTesting_0() CLASS InitInfoInterface
   Break( JR_AbstractMethod( "getTesting" ) )
   RETURN NIL

    
METHOD getTestHtmlPath_0() CLASS InitInfoInterface
   Break( JR_AbstractMethod( "getTestHtmlPath" ) )
   RETURN NIL

    
METHOD getMainPath_0() CLASS InitInfoInterface
   Break( JR_AbstractMethod( "getMainPath" ) )
   RETURN NIL

    
METHOD setTesting_1(l_value) CLASS InitInfoInterface
   Break( JR_AbstractMethod( "setTesting" ) )
   RETURN NIL

    
METHOD setTestHtmlPath_1(l_value) CLASS InitInfoInterface
   Break( JR_AbstractMethod( "setTestHtmlPath" ) )
   RETURN NIL

    
METHOD setMainPath_1(l_value) CLASS InitInfoInterface
   Break( JR_AbstractMethod( "setMainPath" ) )
   RETURN NIL

    
METHOD isTestingValid_1(l_testing) CLASS InitInfoInterface
   Break( JR_AbstractMethod( "isTestingValid" ) )
   RETURN NIL

    
METHOD isTestHtmlPathValid_1(l_value) CLASS InitInfoInterface
   Break( JR_AbstractMethod( "isTestHtmlPathValid" ) )
   RETURN NIL

    
METHOD isMainPathValid_1(l_value) CLASS InitInfoInterface
   Break( JR_AbstractMethod( "isMainPathValid" ) )
   RETURN NIL



