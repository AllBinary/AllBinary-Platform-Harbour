// Generated Code Do Not Modify
// package bundle.input.automation
#include "hbclass.ch"

CREATE CLASS ServiceReferenceMap INHERIT JObject
   VAR f_serviceReference
   METHOD initFields_ServiceReferenceMap()
   METHOD jifaces()
   METHOD jinit_ServiceReferenceMap_1(l_serviceReference)
   METHOD size_0()
   METHOD isEmpty_0()
   METHOD containsKey_1(l_key)
   METHOD containsValue_1(l_value)
   METHOD get_1(l_key)
   METHOD put_2(l_key, l_value)
   METHOD remove_1(l_key)
   METHOD putAll_1(l_m)
   METHOD clear_0()
   METHOD keySet_0()
   METHOD values_0()
   METHOD entrySet_0()
ENDCLASS

CREATE CLASS ServiceReferenceMap_jstatics
   METHOD jclinit()
   METHOD toString_1(l_map)
ENDCLASS

FUNCTION ServiceReferenceMap_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ServiceReferenceMap_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ServiceReferenceMap_jstatics
   RETURN Self

METHOD initFields_ServiceReferenceMap() CLASS ServiceReferenceMap
   ServiceReferenceMap_jcls()
   RETURN Self

METHOD jifaces() CLASS ServiceReferenceMap
   RETURN " Map " + ::JObject:jifaces()

    
METHOD jinit_ServiceReferenceMap_1(l_serviceReference) CLASS ServiceReferenceMap
   ::JObject:jinit_JObject_0()
   ::initFields_ServiceReferenceMap()
        Self:f_serviceReference := l_serviceReference
   RETURN Self

    
METHOD size_0() CLASS ServiceReferenceMap
        RETURN JR_I32( - ( 1 ) )

    
METHOD isEmpty_0() CLASS ServiceReferenceMap
        RETURN .F.

    
METHOD containsKey_1(l_key) CLASS ServiceReferenceMap
        RETURN .F.

    
METHOD containsValue_1(l_value) CLASS ServiceReferenceMap
        RETURN .F.

    
METHOD get_1(l_key) CLASS ServiceReferenceMap
        RETURN Self:f_serviceReference:getProperty_1( l_key )

    
METHOD put_2(l_key, l_value) CLASS ServiceReferenceMap
        RETURN NIL

    
METHOD remove_1(l_key) CLASS ServiceReferenceMap
        RETURN NIL

    
METHOD putAll_1(l_m) CLASS ServiceReferenceMap
    RETURN NIL

    
METHOD clear_0() CLASS ServiceReferenceMap
    RETURN NIL

    
METHOD keySet_0() CLASS ServiceReferenceMap
   LOCAL l_keyStringArray
        l_keyStringArray := Self:f_serviceReference:getPropertyKeys_0()
        RETURN NIL

    
METHOD values_0() CLASS ServiceReferenceMap
        RETURN NIL

    
METHOD entrySet_0() CLASS ServiceReferenceMap
        RETURN NIL

    
METHOD toString_1(l_map) CLASS ServiceReferenceMap_jstatics
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        RETURN l_stringBuffer:toString_0()



