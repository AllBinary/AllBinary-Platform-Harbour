// Generated Code Do Not Modify
// package org.allbinary.game.part
#include "hbclass.ch"

CREATE CLASS PartFactoryInterface INHERIT JObject
   METHOD jinit_PartFactoryInterface_0()
   METHOD getInstance_2(l_sourceLayerInterface, l_relativeRelationship)
ENDCLASS

CREATE CLASS PartFactoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PartFactoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PartFactoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PartFactoryInterface_jstatics
   RETURN Self

METHOD jinit_PartFactoryInterface_0() CLASS PartFactoryInterface
   RETURN Self

    
METHOD getInstance_2(l_sourceLayerInterface, l_relativeRelationship) CLASS PartFactoryInterface
   Break( JR_AbstractMethod( "getInstance" ) )
   RETURN NIL



