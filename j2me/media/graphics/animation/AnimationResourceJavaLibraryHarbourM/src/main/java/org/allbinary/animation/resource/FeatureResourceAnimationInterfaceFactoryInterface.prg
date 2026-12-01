// Generated Code Do Not Modify
// package org.allbinary.animation.resource
#include "hbclass.ch"

CREATE CLASS FeatureResourceAnimationInterfac_987c9b4263 INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_FeatureResourceAnimationIn_2b43bc19cf METHOD jm1()
   METHOD getHashtable_0()
ENDCLASS

CREATE CLASS FeatureResourceAnimationInterfac_987c9b4263_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION FeatureResourceAnimationInterfac_987c9b4263_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FeatureResourceAnimationInterfac_987c9b4263_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FeatureResourceAnimationInterfac_987c9b4263_jstatics
   RETURN Self

METHOD jifaces() CLASS FeatureResourceAnimationInterfac_987c9b4263
   RETURN " ResourceAnimationInterfaceFactoryInterface RectangleResourceFactoryInterface GameFeatureControlledInterface " + ::JObject:jifaces()

METHOD jm1() CLASS FeatureResourceAnimationInterfac_987c9b4263
   RETURN Self

    
METHOD getHashtable_0() CLASS FeatureResourceAnimationInterfac_987c9b4263
   Break( JR_AbstractMethod( "getHashtable" ) )
   RETURN NIL



