// Generated Code Do Not Modify
// package org.allbinary.game.layer.geological.resources
#include "hbclass.ch"

CREATE CLASS GeologicalResource INHERIT JObject
   VAR f_total INIT 0
   VAR f_initTotal INIT 0
   METHOD initFields_GeologicalResource()
   METHOD jinit_GeologicalResource_1(l_initTotal)
   METHOD init_0()
   METHOD add_1(l_value)
   METHOD remove_1(l_value)
   METHOD getTotal_0()
   METHOD setTotal_1(l_total)
ENDCLASS

CREATE CLASS GeologicalResource_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GeologicalResource_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GeologicalResource_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GeologicalResource_jstatics
   RETURN Self

METHOD initFields_GeologicalResource() CLASS GeologicalResource
   GeologicalResource_jcls()
   RETURN Self

    
METHOD jinit_GeologicalResource_1(l_initTotal) CLASS GeologicalResource
   ::JObject:jinit_JObject_0()
   ::initFields_GeologicalResource()
        Self:f_initTotal := l_initTotal
        ::init_0()
   RETURN Self

    
METHOD init_0() CLASS GeologicalResource
        ::setTotal_1( Self:f_initTotal )
    RETURN NIL

    
METHOD add_1(l_value) CLASS GeologicalResource
   LOCAL l_max
        l_max := Integer_jcls():f_MAX_VALUE
        IF ( JR_I32( ::getTotal_0() + l_value ) > l_max )
            ::setTotal_1( l_max )
        ELSE
            ::setTotal_1( JR_I32( ::getTotal_0() + l_value ) )
        ENDIF
    RETURN NIL

    
METHOD remove_1(l_value) CLASS GeologicalResource
        IF ( JR_I32( ::getTotal_0() - l_value ) < 0 )
            ::setTotal_1( 0 )
        ELSE
            ::setTotal_1( JR_I32( ::getTotal_0() - l_value ) )
        ENDIF
    RETURN NIL

    
METHOD getTotal_0() CLASS GeologicalResource
        RETURN Self:f_total

    
METHOD setTotal_1(l_total) CLASS GeologicalResource
        Self:f_total := l_total
    RETURN NIL



