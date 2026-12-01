// Generated Code Do Not Modify
// package org.allbinary.business.user
#include "hbclass.ch"

CREATE CLASS UserFactoryInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_UserFactoryInterface_0()
   METHOD getInstance_1(l_hashMap)
ENDCLASS

CREATE CLASS UserFactoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UserFactoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserFactoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserFactoryInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS UserFactoryInterface
   RETURN " Serializable " + ::JObject:jifaces()

METHOD jinit_UserFactoryInterface_0() CLASS UserFactoryInterface
   RETURN Self

    
METHOD getInstance_1(l_hashMap) CLASS UserFactoryInterface
   Break( JR_AbstractMethod( "getInstance" ) )
   RETURN NIL



