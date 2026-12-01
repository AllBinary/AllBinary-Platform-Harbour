// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.crypt.jcehelper
#include "hbclass.ch"

CREATE CLASS KeySpecFactory INHERIT JObject
   VAR f_DES
   VAR f_DESEDE
   VAR f_BLOWFISH
   METHOD initFields_KeySpecFactory()
   METHOD jinit_KeySpecFactory_0()
   METHOD getInstance_2(l_algorithm, l_keyData)
ENDCLASS

CREATE CLASS KeySpecFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION KeySpecFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := KeySpecFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS KeySpecFactory_jstatics
    ::f_instance := KeySpecFactory():jinit_KeySpecFactory_0()
   RETURN Self

METHOD initFields_KeySpecFactory() CLASS KeySpecFactory
   KeySpecFactory_jcls()
    ::f_DES := e"DES"
    ::f_DESEDE := e"DESede"
    ::f_BLOWFISH := e"Blowfish"
   RETURN Self

    
METHOD getInstance_0() CLASS KeySpecFactory_jstatics
        RETURN KeySpecFactory_jcls():f_instance

    
METHOD jinit_KeySpecFactory_0() CLASS KeySpecFactory
   ::JObject:jinit_JObject_0()
   ::initFields_KeySpecFactory()
   RETURN Self

    
METHOD getInstance_2(l_algorithm, l_keyData) CLASS KeySpecFactory
   LOCAL l_tsUtil, jvrv, jvx := "", jvcN66867, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_tsUtil := TsUtil_jcls():getInstance_0()
            IF ( l_tsUtil:compareTo_2( l_algorithm, Self:f_DES ) == 0 )
                jvrv := DESKeySpec():jinit_DESKeySpec_1( l_keyData )
                jvx := "r"
                Break( JR_Esc() )
            ELSEIF ( l_tsUtil:compareTo_2( l_algorithm, Self:f_DESEDE ) == 0 )
                jvrv := DESedeKeySpec():jinit_DESedeKeySpec_1( l_keyData )
                jvx := "r"
                Break( JR_Esc() )
            ELSE
                Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )
            ENDIF
        RECOVER USING jvcN66867
            IF ValType( jvcN66867 ) != "C"
                jvcN66867 := JR_Caught( jvcN66867 )
                IF JR_InstanceOf( jvcN66867, "Exception" )
                l_e := jvcN66867
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            PreLogUtil_jcls():putOE_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_GET_INSTANCE, l_e )
            Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )
                ELSE
                    Break( jvcN66867 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



