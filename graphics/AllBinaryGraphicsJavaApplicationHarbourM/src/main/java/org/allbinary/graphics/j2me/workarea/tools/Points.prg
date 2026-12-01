// Generated Code Do Not Modify
// package org.allbinary.graphics.j2me.workarea.tools
#include "hbclass.ch"

CREATE CLASS Points INHERIT JObject
   VAR f_pointVector
   METHOD initFields_Points()
   METHOD jifaces()
   METHOD jinit_Points_0()
   METHOD init_0()
   METHOD getPoints_0()
   METHOD addPoints_1(l_vector)
   METHOD isValid_0()
   METHOD getSize_0()
ENDCLASS

CREATE CLASS Points_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Points_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Points_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Points_jstatics
   RETURN Self

METHOD initFields_Points() CLASS Points
   Points_jcls()
   RETURN Self

METHOD jifaces() CLASS Points
   RETURN " PointsInterface " + ::JObject:jifaces()

    
METHOD jinit_Points_0() CLASS Points
   ::JObject:jinit_JObject_0()
   ::initFields_Points()
        Self:f_pointVector := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD init_0() CLASS Points
        Self:f_pointVector:clear_0()
    RETURN NIL

    
METHOD getPoints_0() CLASS Points
        RETURN Self:f_pointVector

    
METHOD addPoints_1(l_vector) CLASS Points
        Self:f_pointVector:addAll2_1( l_vector )
    RETURN NIL

    
METHOD isValid_0() CLASS Points
        IF ( Self:f_pointVector:size_0() > 1 )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD getSize_0() CLASS Points
        RETURN Self:f_pointVector:size_0()



