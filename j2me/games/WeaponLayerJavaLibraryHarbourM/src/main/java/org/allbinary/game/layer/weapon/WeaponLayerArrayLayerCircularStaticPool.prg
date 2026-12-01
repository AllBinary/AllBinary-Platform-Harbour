// Generated Code Do Not Modify
// package org.allbinary.game.layer.weapon
#include "hbclass.ch"

CREATE CLASS WeaponLayerArrayLayerCircularStaticPool INHERIT JObject
   VAR f_MAX INIT 0
   VAR f_circularIndexUtil
   VAR f_WEAPONLAYER_ARRAY
   VAR f_TWO_WEAPONLAYER_ARRAY
   VAR f_THREE_WEAPONLAYER_ARRAY
   MESSAGE initFields_WeaponLayerArrayLayer_641b8bd1a5 METHOD jm1()
   MESSAGE jinit_WeaponLayerArrayLayerCircu_f7ef33c57d METHOD jm2()
   METHOD init_0()
   METHOD getWeaponLayerArrays_1(l_size)
   METHOD getInstanceArray_1(l_size)
ENDCLASS

CREATE CLASS WeaponLayerArrayLayerCircularStaticPool_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION WeaponLayerArrayLayerCircularStaticPool_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WeaponLayerArrayLayerCircularStaticPool_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WeaponLayerArrayLayerCircularStaticPool_jstatics
    ::f_instance := WeaponLayerArrayLayerCircularStaticPool():jinit_WeaponLayerArrayLayerCircu_f7ef33c57d()
   RETURN Self

METHOD jm1() CLASS WeaponLayerArrayLayerCircularStaticPool
   WeaponLayerArrayLayerCircularStaticPool_jcls()
    ::f_MAX := 5
    ::f_circularIndexUtil := CircularIndexUtil_jcls():createInstance_1( Self:f_MAX )
    ::f_WEAPONLAYER_ARRAY := JR_NewArray( JR_I32( Self:f_MAX * 2 ), NIL )
    ::f_TWO_WEAPONLAYER_ARRAY := JR_NewArray( Self:f_MAX, NIL )
    ::f_THREE_WEAPONLAYER_ARRAY := JR_NewArray( Self:f_MAX, NIL )
   RETURN Self

METHOD jm2() CLASS WeaponLayerArrayLayerCircularStaticPool
   ::JObject:jinit_JObject_0()
   ::initFields_WeaponLayerArrayLayer_641b8bd1a5()
   RETURN Self

    
METHOD getInstance_0() CLASS WeaponLayerArrayLayerCircularStaticPool_jstatics
        RETURN WeaponLayerArrayLayerCircularStaticPool_jcls():f_instance

    
METHOD init_0() CLASS WeaponLayerArrayLayerCircularStaticPool
   LOCAL l_index, jvforN72122
        l_index := 0
        jvforN72122 := .T.
        DO WHILE IIF( jvforN72122, ( jvforN72122 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Self:f_MAX ) )
            Self:f_WEAPONLAYER_ARRAY[ l_index + 1 ] := JR_NewArray( 1, NIL )
            Self:f_TWO_WEAPONLAYER_ARRAY[ l_index + 1 ] := JR_NewArray( 2, NIL )
            Self:f_THREE_WEAPONLAYER_ARRAY[ l_index + 1 ] := JR_NewArray( 3, NIL )
        ENDDO
        Self:f_WEAPONLAYER_ARRAY := ::f_WEAPONLAYER_ARRAY
        Self:f_TWO_WEAPONLAYER_ARRAY := ::f_TWO_WEAPONLAYER_ARRAY
        Self:f_THREE_WEAPONLAYER_ARRAY := ::f_THREE_WEAPONLAYER_ARRAY
    RETURN NIL

    
METHOD getWeaponLayerArrays_1(l_size) CLASS WeaponLayerArrayLayerCircularStaticPool
        IF ( l_size == 1 )
            RETURN Self:f_WEAPONLAYER_ARRAY
        ELSEIF ( l_size == 2 )
            RETURN Self:f_TWO_WEAPONLAYER_ARRAY
        ELSEIF ( l_size == 3 )
            RETURN Self:f_THREE_WEAPONLAYER_ARRAY
        ENDIF
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getInstanceArray_1(l_size) CLASS WeaponLayerArrayLayerCircularStaticPool
   LOCAL l_weaponLayerArray
        l_weaponLayerArray := ::getWeaponLayerArrays_1( l_size )[ Self:f_circularIndexUtil:getIndex_0() + 1 ]
        Self:f_circularIndexUtil:next_0()
        RETURN l_weaponLayerArray



