// Generated Code Do Not Modify
// package org.allbinary.bounds
#include "hbclass.ch"

CREATE CLASS BoundsVisitorInterface INHERIT JObject
   METHOD jinit_BoundsVisitorInterface_0()
   METHOD getX_0()
   METHOD getY_0()
   METHOD maxX_0()
   METHOD maxY_0()
   METHOD minX_0()
   METHOD minY_0()
ENDCLASS

CREATE CLASS BoundsVisitorInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BoundsVisitorInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BoundsVisitorInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BoundsVisitorInterface_jstatics
   RETURN Self

METHOD jinit_BoundsVisitorInterface_0() CLASS BoundsVisitorInterface
   RETURN Self

    
METHOD getX_0() CLASS BoundsVisitorInterface
   Break( JR_AbstractMethod( "getX" ) )
   RETURN NIL

    
METHOD getY_0() CLASS BoundsVisitorInterface
   Break( JR_AbstractMethod( "getY" ) )
   RETURN NIL

    
METHOD maxX_0() CLASS BoundsVisitorInterface
   Break( JR_AbstractMethod( "maxX" ) )
   RETURN NIL

    
METHOD maxY_0() CLASS BoundsVisitorInterface
   Break( JR_AbstractMethod( "maxY" ) )
   RETURN NIL

    
METHOD minX_0() CLASS BoundsVisitorInterface
   Break( JR_AbstractMethod( "minX" ) )
   RETURN NIL

    
METHOD minY_0() CLASS BoundsVisitorInterface
   Break( JR_AbstractMethod( "minY" ) )
   RETURN NIL



