// Generated Code Do Not Modify
// package views.compound
#include "hbclass.ch"

CREATE CLASS CompoundComponentView INHERIT HttpStoreComponentView
   VAR f_logUtil
   METHOD initFields_CompoundComponentView()
   METHOD jinit_CompoundComponentView_1(l_transformInfoInterface)
   METHOD view_0()
ENDCLASS

CREATE CLASS CompoundComponentView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CompoundComponentView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CompoundComponentView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CompoundComponentView_jstatics
   RETURN Self

METHOD initFields_CompoundComponentView() CLASS CompoundComponentView
   CompoundComponentView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_CompoundComponentView_1(l_transformInfoInterface) CLASS CompoundComponentView
        ::HttpStoreComponentView:jinit_HttpStoreComponentView_1( l_transformInfoInterface )
        ::initFields_CompoundComponentView()
   RETURN Self

    
METHOD view_0() CLASS CompoundComponentView
   LOCAL l_success, l_result, jvrv, jvx := "", jvcN70040, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := XmlDocumentHelper_jcls():toString_1( ::getDoc_0() )
            l_result := CompoundTransform():jinit_CompoundTransform_1( ::getTransformInfoInterface_0() ):translate_1( l_success )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70040
            IF ValType( jvcN70040 ) != "C"
                jvcN70040 := JR_Caught( jvcN70040 )
                IF JR_InstanceOf( jvcN70040, "Exception" )
                l_e := jvcN70040
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN70040 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



