// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS AnimationFactoryInitializationVisitor INHERIT JObject
   VAR f_width INIT 0
   VAR f_height INIT 0
   VAR f_dx INIT 0
   VAR f_dy INIT 0
   VAR f_originalDx INIT 0
   VAR f_originalDy INIT 0
   MESSAGE initFields_AnimationFactoryIniti_82ed94e857 METHOD jm1()
   MESSAGE jinit_AnimationFactoryInitializa_affca0256f METHOD jm2()
   METHOD visit_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS AnimationFactoryInitializationVisitor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AnimationFactoryInitializationVisitor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AnimationFactoryInitializationVisitor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AnimationFactoryInitializationVisitor_jstatics
   RETURN Self

METHOD jm1() CLASS AnimationFactoryInitializationVisitor
   AnimationFactoryInitializationVisitor_jcls()
   RETURN Self

METHOD jm2() CLASS AnimationFactoryInitializationVisitor
   ::JObject:jinit_JObject_0()
   ::initFields_AnimationFactoryIniti_82ed94e857()
   RETURN Self

    
METHOD visit_0() CLASS AnimationFactoryInitializationVisitor
    RETURN NIL

    
METHOD toString_0() CLASS AnimationFactoryInitializationVisitor
   LOCAL l_commonSeps, l_commonLabels, l_stringBuffer
        l_commonSeps := CommonSeps_jcls():getInstance_0()
        l_commonLabels := CommonLabels_jcls():getInstance_0()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( PositionStrings_jcls():getInstance_0():f_DX_LABEL ):appendfloat_1( JR_F32( Self:f_dx ) )
        l_stringBuffer:append_1( PositionStrings_jcls():getInstance_0():f_DY_LABEL ):appendfloat_1( JR_F32( Self:f_dy ) )
        l_stringBuffer:append_1( l_commonLabels:f_WIDTH_LABEL )
        l_stringBuffer:appendint_1( Self:f_width )
        l_stringBuffer:append_1( l_commonSeps:f_SPACE )
        l_stringBuffer:append_1( l_commonLabels:f_HEIGHT_LABEL )
        l_stringBuffer:appendint_1( Self:f_height )
        RETURN l_stringBuffer:toString_0()



