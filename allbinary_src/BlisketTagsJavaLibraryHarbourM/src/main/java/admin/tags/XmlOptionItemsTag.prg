// Generated Code Do Not Modify
// package admin.tags
#include "hbclass.ch"

CREATE CLASS XmlOptionItemsTag INHERIT TableTag
   METHOD initFields_XmlOptionItemsTag()
   METHOD jinit_XmlOptionItemsTag_0()
ENDCLASS

CREATE CLASS XmlOptionItemsTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION XmlOptionItemsTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := XmlOptionItemsTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS XmlOptionItemsTag_jstatics
   RETURN Self

METHOD initFields_XmlOptionItemsTag() CLASS XmlOptionItemsTag
   XmlOptionItemsTag_jcls()
   RETURN Self

    
METHOD jinit_XmlOptionItemsTag_0() CLASS XmlOptionItemsTag
   ::TableTag:jinit_TableTag_0()
   ::initFields_XmlOptionItemsTag()
        ::setTagHelperFactory_1( XmlOptionItemsHelperFactory():jinit_XmlOptionItemsHelperFactory_0() )
        ::setTagRequestHelperFactory_1( XmlOptionItemsRequestHelperFactory():jinit_XmlOptionItemsRequestHelperFactory_0() )
   RETURN Self



