// Generated Code Do Not Modify
// package admin.tags
#include "hbclass.ch"

CREATE CLASS AdminConfigurationTag INHERIT TableTag
   METHOD initFields_AdminConfigurationTag()
   METHOD jinit_AdminConfigurationTag_0()
ENDCLASS

CREATE CLASS AdminConfigurationTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdminConfigurationTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdminConfigurationTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdminConfigurationTag_jstatics
   RETURN Self

METHOD initFields_AdminConfigurationTag() CLASS AdminConfigurationTag
   AdminConfigurationTag_jcls()
   RETURN Self

    
METHOD jinit_AdminConfigurationTag_0() CLASS AdminConfigurationTag
   ::TableTag:jinit_TableTag_0()
   ::initFields_AdminConfigurationTag()
        ::setTagHelperFactory_1( AdminConfigurationHelperFactory():jinit_AdminConfigurationHelperFactory_0() )
        ::setTagRequestHelperFactory_1( AdminConfigurationRequestHelperFactory():jinit_AdminConfigurationRequestH_ab3c4f5bcf() )
   RETURN Self



