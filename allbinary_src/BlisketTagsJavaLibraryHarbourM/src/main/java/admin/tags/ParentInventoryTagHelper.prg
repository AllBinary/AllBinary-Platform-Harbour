// Generated Code Do Not Modify
// package admin.tags
#include "hbclass.ch"

CREATE CLASS ParentInventoryTagHelper INHERIT JObject
   METHOD initFields_ParentInventoryTagHelper()
   METHOD jinit_ParentInventoryTagHelper_0()
   METHOD isValid_2(l_tagClass, l_parentTag)
ENDCLASS

CREATE CLASS ParentInventoryTagHelper_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ParentInventoryTagHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ParentInventoryTagHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ParentInventoryTagHelper_jstatics
    ::f_instance := ParentInventoryTagHelper():jinit_ParentInventoryTagHelper_0()
   RETURN Self

METHOD initFields_ParentInventoryTagHelper() CLASS ParentInventoryTagHelper
   ParentInventoryTagHelper_jcls()
   RETURN Self

METHOD jinit_ParentInventoryTagHelper_0() CLASS ParentInventoryTagHelper
   ::JObject:jinit_JObject_0()
   ::initFields_ParentInventoryTagHelper()
   RETURN Self

    
METHOD getInstance_0() CLASS ParentInventoryTagHelper_jstatics
        RETURN ParentInventoryTagHelper_jcls():f_instance

    
METHOD isValid_2(l_tagClass, l_parentTag) CLASS ParentInventoryTagHelper
   LOCAL l_stringBuffer
        IF ( l_parentTag == NIL )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Must have parent tag." ) ) )
        ELSEIF ( ! (JR_InstanceOf( l_parentTag, "HelperTag" )) )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( e"Must have at least a " )
            l_stringBuffer:append_1( e"tags.HelperTag" )
            l_stringBuffer:append_1( e" as parent" )
            l_stringBuffer:append_1( e"and not: " )
            l_stringBuffer:append_1( JR_GetClass( l_parentTag ):getName_0() )
            Break( JR_Throwable( Exception():jinit_Exception_1( l_stringBuffer:toString_0() ) ) )
        ENDIF
    RETURN NIL



