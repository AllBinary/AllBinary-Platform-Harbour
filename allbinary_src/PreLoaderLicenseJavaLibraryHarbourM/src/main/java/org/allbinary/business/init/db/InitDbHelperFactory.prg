// Generated Code Do Not Modify
// package org.allbinary.business.init.db
#include "hbclass.ch"

CREATE CLASS InitDbHelperFactory INHERIT JObject
   METHOD initFields_InitDbHelperFactory()
   METHOD jinit_InitDbHelperFactory_0()
ENDCLASS

CREATE CLASS InitDbHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"org.allbinary.business.installer.InitDbCrypted"
   METHOD jclinit()
   METHOD getInstance_2(l_abeClientInformation, l_databaseConnectionInfoInterface)
   METHOD getInstance_1(l_abeClientInformation)
ENDCLASS

FUNCTION InitDbHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InitDbHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InitDbHelperFactory_jstatics
   RETURN Self

METHOD initFields_InitDbHelperFactory() CLASS InitDbHelperFactory
   InitDbHelperFactory_jcls()
   RETURN Self

    
METHOD jinit_InitDbHelperFactory_0() CLASS InitDbHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_InitDbHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_abeClientInformation, l_databaseConnectionInfoInterface) CLASS InitDbHelperFactory_jstatics
   LOCAL l_params, l_classes, l_anyType
        l_params := JR_NewArray( 1, NIL )
        l_classes := JR_NewArray( 1, NIL )
        l_classes[ 1 ] := JR_ClassOf( "DatabaseConnectionInfoInterface" )
        l_params[ 1 ] := l_databaseConnectionInfoInterface
        l_anyType := AbeFactory_jcls():getInstance_0():getInstance_4( l_abeClientInformation, InitDbHelperFactory_jcls():f_CLASSNAME, l_classes, l_params )
        RETURN l_anyType

    
METHOD getInstance_1(l_abeClientInformation) CLASS InitDbHelperFactory_jstatics
   LOCAL l_anyType
        l_anyType := AbeFactory_jcls():getInstance_0():getInstance_4( l_abeClientInformation, InitDbHelperFactory_jcls():f_CLASSNAME, NIL, NIL )
        RETURN l_anyType



