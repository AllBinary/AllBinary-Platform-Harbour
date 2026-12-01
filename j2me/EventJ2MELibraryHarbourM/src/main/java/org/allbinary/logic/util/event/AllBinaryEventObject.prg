// Generated Code Do Not Modify
// package org.allbinary.logic.util.event
#include "hbclass.ch"

CREATE CLASS AllBinaryEventObject INHERIT JObject
   VAR f_source
   METHOD initFields_AllBinaryEventObject()
   METHOD jinit_AllBinaryEventObject_1(l_anyType)
   METHOD getSource_0()
   METHOD setSource_1(l_source)
ENDCLASS

CREATE CLASS AllBinaryEventObject_jstatics
   VAR f_NULL_EVENT
   METHOD jclinit()
ENDCLASS

FUNCTION AllBinaryEventObject_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryEventObject_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryEventObject_jstatics
    ::f_NULL_EVENT := AllBinaryEventObject():jinit_AllBinaryEventObject_1( NullUtil_jcls():getInstance_0():f_NULL_OBJECT )
   RETURN Self

METHOD initFields_AllBinaryEventObject() CLASS AllBinaryEventObject
   AllBinaryEventObject_jcls()
   RETURN Self

    
METHOD jinit_AllBinaryEventObject_1(l_anyType) CLASS AllBinaryEventObject
   ::JObject:jinit_JObject_0()
   ::initFields_AllBinaryEventObject()
        Self:f_source := l_anyType
   RETURN Self

    
METHOD getSource_0() CLASS AllBinaryEventObject
        RETURN Self:f_source

    
METHOD setSource_1(l_source) CLASS AllBinaryEventObject
        Self:f_source := l_source
    RETURN NIL



