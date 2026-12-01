// Generated Code Do Not Modify
// package tags.admin.customizers
#include "hbclass.ch"

CREATE CLASS ViewCustomizersTag INHERIT StoreValidationTransformTag
   METHOD initFields_ViewCustomizersTag()
   METHOD jinit_ViewCustomizersTag_0()
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS ViewCustomizersTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ViewCustomizersTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ViewCustomizersTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ViewCustomizersTag_jstatics
   RETURN Self

METHOD initFields_ViewCustomizersTag() CLASS ViewCustomizersTag
   ViewCustomizersTag_jcls()
   RETURN Self

    
METHOD jinit_ViewCustomizersTag_0() CLASS ViewCustomizersTag
   ::StoreValidationTransformTag:jinit_StoreValidationTransformTag_0()
   ::initFields_ViewCustomizersTag()
   RETURN Self

    
METHOD doStartTag_0() CLASS ViewCustomizersTag
   LOCAL jvrv, jvx := "", jvcN67024, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::setName_1( e"Add Validation Customizers View" )
            ::setObjectFile_1( e"views.admin.customizers.CustomizersValidationView" )
            jvrv := ::StoreValidationTransformTag:doStartTag_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN67024
            IF ValType( jvcN67024 ) != "C"
                jvcN67024 := JR_Caught( jvcN67024 )
                IF JR_InstanceOf( jvcN67024, "Exception" )
                l_e := jvcN67024
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "ViewCustomizersTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN67024 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



