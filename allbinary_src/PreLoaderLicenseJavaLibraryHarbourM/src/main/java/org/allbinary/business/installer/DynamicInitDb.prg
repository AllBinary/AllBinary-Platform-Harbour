// Generated Code Do Not Modify
// package org.allbinary.business.installer
#include "hbclass.ch"

CREATE CLASS DynamicInitDb INHERIT InitDb
   METHOD initFields_DynamicInitDb()
   METHOD jinit_DynamicInitDb_1(l_abeClientInformation)
   METHOD jinit_DynamicInitDb_2(l_abeClientInformation, l_databaseConnectionInfoInterface)
ENDCLASS

CREATE CLASS DynamicInitDb_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DynamicInitDb_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DynamicInitDb_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DynamicInitDb_jstatics
   RETURN Self

METHOD initFields_DynamicInitDb() CLASS DynamicInitDb
   DynamicInitDb_jcls()
   RETURN Self

    
METHOD jinit_DynamicInitDb_1(l_abeClientInformation) CLASS DynamicInitDb
   ::InitDb:jinit_InitDb_0()
   ::initFields_DynamicInitDb()
        ::setHelper_1( InitDbHelperFactory_jcls():getInstance_1( l_abeClientInformation ) )
   RETURN Self

    
METHOD jinit_DynamicInitDb_2(l_abeClientInformation, l_databaseConnectionInfoInterface) CLASS DynamicInitDb
   ::InitDb:jinit_InitDb_0()
   ::initFields_DynamicInitDb()
        ::setHelper_1( InitDbHelperFactory_jcls():getInstance_2( l_abeClientInformation, l_databaseConnectionInfoInterface ) )
   RETURN Self



