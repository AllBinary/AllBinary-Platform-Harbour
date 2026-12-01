// Generated Code Do Not Modify
// package org.allbinary.business.category.properties
#include "hbclass.ch"

CREATE CLASS CategoryPropertiesFactoryInterface INHERIT JObject
   MESSAGE jinit_CategoryPropertiesFactoryInterface_0 METHOD jm1()
   METHOD getInstance_0()
ENDCLASS

CREATE CLASS CategoryPropertiesFactoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CategoryPropertiesFactoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CategoryPropertiesFactoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CategoryPropertiesFactoryInterface_jstatics
   RETURN Self

METHOD jm1() CLASS CategoryPropertiesFactoryInterface
   RETURN Self

    
METHOD getInstance_0() CLASS CategoryPropertiesFactoryInterface
   Break( JR_AbstractMethod( "getInstance" ) )
   RETURN NIL



