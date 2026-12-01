// Generated Code Do Not Modify
// package org.allbinary.layer
#include "hbclass.ch"

CREATE CLASS LayerInterfaceFactoryInterface INHERIT JObject
   MESSAGE jinit_LayerInterfaceFactoryInterface_0 METHOD jm1()
   METHOD getNextInstance_4(l_hashtable, l_x, l_y, l_z)
ENDCLASS

CREATE CLASS LayerInterfaceFactoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LayerInterfaceFactoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LayerInterfaceFactoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LayerInterfaceFactoryInterface_jstatics
   RETURN Self

METHOD jm1() CLASS LayerInterfaceFactoryInterface
   RETURN Self

    
METHOD getNextInstance_4(l_hashtable, l_x, l_y, l_z) CLASS LayerInterfaceFactoryInterface
   Break( JR_AbstractMethod( "getNextInstance" ) )
   RETURN NIL



