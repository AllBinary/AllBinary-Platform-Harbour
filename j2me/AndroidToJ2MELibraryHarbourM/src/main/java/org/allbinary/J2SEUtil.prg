// Generated Code Do Not Modify
// package org.allbinary
#include "hbclass.ch"

CREATE CLASS J2SEUtil INHERIT JObject
   METHOD initFields_J2SEUtil()
   METHOD jinit_J2SEUtil_0()
   METHOD getHashMapAsArray_1(l_hashMap)
   METHOD getMapAsArray_1(l_map)
   METHOD getSetAsArray_1(l_set)
ENDCLASS

CREATE CLASS J2SEUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION J2SEUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := J2SEUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS J2SEUtil_jstatics
    ::f_instance := J2SEUtil():jinit_J2SEUtil_0()
   RETURN Self

METHOD initFields_J2SEUtil() CLASS J2SEUtil
   J2SEUtil_jcls()
   RETURN Self

METHOD jinit_J2SEUtil_0() CLASS J2SEUtil
   ::JObject:jinit_JObject_0()
   ::initFields_J2SEUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS J2SEUtil_jstatics
        RETURN J2SEUtil_jcls():f_instance

    
METHOD getHashMapAsArray_1(l_hashMap) CLASS J2SEUtil
   LOCAL l_objectArray
        l_objectArray := l_hashMap:keySet_0():toArray_0()
        RETURN l_objectArray

    
METHOD getMapAsArray_1(l_map) CLASS J2SEUtil
   LOCAL l_objectArray
        l_objectArray := l_map:keySet_0():toArray_0()
        RETURN l_objectArray

    
METHOD getSetAsArray_1(l_set) CLASS J2SEUtil
   LOCAL l_objectArray
        l_objectArray := l_set:toArray_0()
        RETURN l_objectArray



