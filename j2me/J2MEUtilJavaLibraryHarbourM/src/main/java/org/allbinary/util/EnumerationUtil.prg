// Generated Code Do Not Modify
// package org.allbinary.util
#include "hbclass.ch"

CREATE CLASS EnumerationUtil INHERIT JObject
   METHOD initFields_EnumerationUtil()
   METHOD jinit_EnumerationUtil_0()
   METHOD hasMoreElements_1(l_enumeration)
   METHOD nextElement_1(l_enumeration)
   METHOD getAsArray_1(l_enumeration)
ENDCLASS

CREATE CLASS EnumerationUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION EnumerationUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EnumerationUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EnumerationUtil_jstatics
    ::f_instance := EnumerationUtil():jinit_EnumerationUtil_0()
   RETURN Self

METHOD initFields_EnumerationUtil() CLASS EnumerationUtil
   EnumerationUtil_jcls()
   RETURN Self

METHOD jinit_EnumerationUtil_0() CLASS EnumerationUtil
   ::JObject:jinit_JObject_0()
   ::initFields_EnumerationUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS EnumerationUtil_jstatics
        RETURN EnumerationUtil_jcls():f_instance

    
METHOD hasMoreElements_1(l_enumeration) CLASS EnumerationUtil
        RETURN l_enumeration:hasMoreElements_0()

    
METHOD nextElement_1(l_enumeration) CLASS EnumerationUtil
        RETURN l_enumeration:nextElement_0()

    
METHOD getAsArray_1(l_enumeration) CLASS EnumerationUtil
   LOCAL l_basicArrayList
        l_basicArrayList := BasicArrayListD():jinit_BasicArrayListD_0()
        DO WHILE ::hasMoreElements_1( l_enumeration )
            l_basicArrayList:add_1( ::nextElement_1( l_enumeration ) )
        ENDDO
        RETURN l_basicArrayList:toArray_0()



