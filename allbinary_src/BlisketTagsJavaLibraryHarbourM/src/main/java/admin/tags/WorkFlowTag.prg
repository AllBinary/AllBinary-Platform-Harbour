// Generated Code Do Not Modify
// package admin.tags
#include "hbclass.ch"

CREATE CLASS WorkFlowTag INHERIT TableTag
   METHOD initFields_WorkFlowTag()
   METHOD jinit_WorkFlowTag_0()
ENDCLASS

CREATE CLASS WorkFlowTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION WorkFlowTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WorkFlowTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WorkFlowTag_jstatics
   RETURN Self

METHOD initFields_WorkFlowTag() CLASS WorkFlowTag
   WorkFlowTag_jcls()
   RETURN Self

    
METHOD jinit_WorkFlowTag_0() CLASS WorkFlowTag
   ::TableTag:jinit_TableTag_0()
   ::initFields_WorkFlowTag()
        ::setTagHelperFactory_1( WorkFlowHelperFactory():jinit_WorkFlowHelperFactory_0() )
        ::setTagRequestHelperFactory_1( WorkFlowHelperFactory():jinit_WorkFlowHelperFactory_0() )
   RETURN Self



