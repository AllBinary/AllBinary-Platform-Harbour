// Generated Code Do Not Modify
// package org.allbinary.graphics.j2me.workarea.tools
#include "hbclass.ch"

CREATE CLASS PointsUtil INHERIT JObject
   METHOD initFields_PointsUtil()
   METHOD jinit_PointsUtil_0()
   METHOD doTransforms_3(l_pointVector, l_angle, l_fulcrumPoint)
ENDCLASS

CREATE CLASS PointsUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION PointsUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PointsUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PointsUtil_jstatics
    ::f_instance := PointsUtil():jinit_PointsUtil_0()
   RETURN Self

METHOD initFields_PointsUtil() CLASS PointsUtil
   PointsUtil_jcls()
   RETURN Self

METHOD jinit_PointsUtil_0() CLASS PointsUtil
   ::JObject:jinit_JObject_0()
   ::initFields_PointsUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS PointsUtil_jstatics
        RETURN PointsUtil_jcls():f_instance

    
METHOD doTransforms_3(l_pointVector, l_angle, l_fulcrumPoint) CLASS PointsUtil
        RETURN VectorRotationGenerator_jcls():getInstance_0():getListAtAngle_4( l_fulcrumPoint:getX_0(), l_fulcrumPoint:getY_0(), l_pointVector, AngleFactory_jcls():getInstance_0():getAt_1( l_angle:intValue_0() ) )



