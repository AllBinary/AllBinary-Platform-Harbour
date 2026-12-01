// Generated Code Do Not Modify
// package org.allbinary.game.ag.layer.pickup.points
#include "hbclass.ch"

CREATE CLASS PointsLayerFactory INHERIT JObject
   VAR f_points INIT 0
   METHOD initFields_PointsLayerFactory()
   METHOD jifaces()
   METHOD jinit_PointsLayerFactory_1(l_points)
   METHOD getInstance_0()
ENDCLASS

CREATE CLASS PointsLayerFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PointsLayerFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PointsLayerFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PointsLayerFactory_jstatics
   RETURN Self

METHOD initFields_PointsLayerFactory() CLASS PointsLayerFactory
   PointsLayerFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS PointsLayerFactory
   RETURN " AllBinaryLayerFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_PointsLayerFactory_1(l_points) CLASS PointsLayerFactory
   ::JObject:jinit_JObject_0()
   ::initFields_PointsLayerFactory()
        Self:f_points := l_points
   RETURN Self

    
METHOD getInstance_0() CLASS PointsLayerFactory
        RETURN PointsLayer():jinit_PointsLayer_1( Self:f_points )



