// Generated Code Do Not Modify
// package javax.microedition.khronos.opengles
#include "hbclass.ch"

CREATE CLASS GL11Ext INHERIT JObject
   METHOD jifaces()
   METHOD jinit_GL11Ext_0()
   METHOD glTexParameterfv_4(l_target, l_pname, l_param, l_offset)
   METHOD glCurrentPaletteMatrixOES_1(l_matrixpaletteindex)
   METHOD glDrawTexfOES_5(l_x, l_y, l_z, l_width, l_height)
   METHOD glDrawTexfvOES_2(l_coords, l_offset)
   METHOD glDrawTexfvOES_1(l_coords)
   METHOD glDrawTexiOES_5(l_x, l_y, l_z, l_width, l_height)
   METHOD glDrawTexivOES_2(l_coords, l_offset)
   METHOD glDrawTexivOES_1(l_coords)
   METHOD glDrawTexsOES_5(l_x, l_y, l_z, l_width, l_height)
   METHOD glDrawTexsvOES_2(l_coords, l_offset)
   METHOD glDrawTexsvOES_1(l_coords)
   METHOD glDrawTexxOES_5(l_x, l_y, l_z, l_width, l_height)
   METHOD glDrawTexxvOES_2(l_coords, l_offset)
   METHOD glDrawTexxvOES_1(l_coords)
   METHOD glEnable_1(l_cap)
   METHOD glEnableClientState_1(l_array)
   METHOD glLoadPaletteFromModelViewMatrixOES_0()
   METHOD glMatrixIndexPointerOES_4_int_int_int_Buffer(l_size, l_type, l_stride, l_pointer)
   METHOD glMatrixIndexPointerOES_4_int_int_int_int(l_size, l_type, l_stride, l_offset)
   METHOD glWeightPointerOES_4_int_int_int_Buffer(l_size, l_type, l_stride, l_pointer)
   METHOD glWeightPointerOES_4_int_int_int_int(l_size, l_type, l_stride, l_offset)
   METHOD glMatrixIndexPointerOES_4(a1, a2, a3, a4)
   METHOD glWeightPointerOES_4(a1, a2, a3, a4)
ENDCLASS

CREATE CLASS GL11Ext_jstatics
   VAR f_GL_MATRIX_INDEX_ARRAY_BUFFER_BINDING_OES INIT 35742
   VAR f_GL_MATRIX_INDEX_ARRAY_OES INIT 34884
   VAR f_GL_MATRIX_INDEX_ARRAY_POINTER_OES INIT 34889
   VAR f_GL_MATRIX_INDEX_ARRAY_SIZE_OES INIT 34886
   VAR f_GL_MATRIX_INDEX_ARRAY_STRIDE_OES INIT 34888
   VAR f_GL_MATRIX_INDEX_ARRAY_TYPE_OES INIT 34887
   VAR f_GL_MATRIX_PALETTE_OES INIT 34880
   VAR f_GL_MAX_PALETTE_MATRICES_OES INIT 34882
   VAR f_GL_MAX_VERTEX_UNITS_OES INIT 34468
   VAR f_GL_TEXTURE_CROP_RECT_OES INIT 35741
   VAR f_GL_WEIGHT_ARRAY_BUFFER_BINDING_OES INIT 34974
   VAR f_GL_WEIGHT_ARRAY_OES INIT 34477
   VAR f_GL_WEIGHT_ARRAY_POINTER_OES INIT 34476
   VAR f_GL_WEIGHT_ARRAY_SIZE_OES INIT 34475
   VAR f_GL_WEIGHT_ARRAY_STRIDE_OES INIT 34474
   VAR f_GL_WEIGHT_ARRAY_TYPE_OES INIT 34473
   METHOD jclinit()
ENDCLASS

FUNCTION GL11Ext_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GL11Ext_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GL11Ext_jstatics
   RETURN Self

METHOD jifaces() CLASS GL11Ext
   RETURN " GL " + ::JObject:jifaces()

METHOD jinit_GL11Ext_0() CLASS GL11Ext
   RETURN Self

    
METHOD glTexParameterfv_4(l_target, l_pname, l_param, l_offset) CLASS GL11Ext
   Break( JR_AbstractMethod( "glTexParameterfv" ) )
   RETURN NIL

    
METHOD glCurrentPaletteMatrixOES_1(l_matrixpaletteindex) CLASS GL11Ext
   Break( JR_AbstractMethod( "glCurrentPaletteMatrixOES" ) )
   RETURN NIL

    
METHOD glDrawTexfOES_5(l_x, l_y, l_z, l_width, l_height) CLASS GL11Ext
   Break( JR_AbstractMethod( "glDrawTexfOES" ) )
   RETURN NIL

    
METHOD glDrawTexfvOES_2(l_coords, l_offset) CLASS GL11Ext
   Break( JR_AbstractMethod( "glDrawTexfvOES" ) )
   RETURN NIL

    
METHOD glDrawTexfvOES_1(l_coords) CLASS GL11Ext
   Break( JR_AbstractMethod( "glDrawTexfvOES" ) )
   RETURN NIL

    
METHOD glDrawTexiOES_5(l_x, l_y, l_z, l_width, l_height) CLASS GL11Ext
   Break( JR_AbstractMethod( "glDrawTexiOES" ) )
   RETURN NIL

    
METHOD glDrawTexivOES_2(l_coords, l_offset) CLASS GL11Ext
   Break( JR_AbstractMethod( "glDrawTexivOES" ) )
   RETURN NIL

    
METHOD glDrawTexivOES_1(l_coords) CLASS GL11Ext
   Break( JR_AbstractMethod( "glDrawTexivOES" ) )
   RETURN NIL

    
METHOD glDrawTexsOES_5(l_x, l_y, l_z, l_width, l_height) CLASS GL11Ext
   Break( JR_AbstractMethod( "glDrawTexsOES" ) )
   RETURN NIL

    
METHOD glDrawTexsvOES_2(l_coords, l_offset) CLASS GL11Ext
   Break( JR_AbstractMethod( "glDrawTexsvOES" ) )
   RETURN NIL

    
METHOD glDrawTexsvOES_1(l_coords) CLASS GL11Ext
   Break( JR_AbstractMethod( "glDrawTexsvOES" ) )
   RETURN NIL

    
METHOD glDrawTexxOES_5(l_x, l_y, l_z, l_width, l_height) CLASS GL11Ext
   Break( JR_AbstractMethod( "glDrawTexxOES" ) )
   RETURN NIL

    
METHOD glDrawTexxvOES_2(l_coords, l_offset) CLASS GL11Ext
   Break( JR_AbstractMethod( "glDrawTexxvOES" ) )
   RETURN NIL

    
METHOD glDrawTexxvOES_1(l_coords) CLASS GL11Ext
   Break( JR_AbstractMethod( "glDrawTexxvOES" ) )
   RETURN NIL

    
METHOD glEnable_1(l_cap) CLASS GL11Ext
   Break( JR_AbstractMethod( "glEnable" ) )
   RETURN NIL

    
METHOD glEnableClientState_1(l_array) CLASS GL11Ext
   Break( JR_AbstractMethod( "glEnableClientState" ) )
   RETURN NIL

    
METHOD glLoadPaletteFromModelViewMatrixOES_0() CLASS GL11Ext
   Break( JR_AbstractMethod( "glLoadPaletteFromModelViewMatrixOES" ) )
   RETURN NIL

    
METHOD glMatrixIndexPointerOES_4_int_int_int_Buffer(l_size, l_type, l_stride, l_pointer) CLASS GL11Ext
   Break( JR_AbstractMethod( "glMatrixIndexPointerOES" ) )
   RETURN NIL

    
METHOD glMatrixIndexPointerOES_4_int_int_int_int(l_size, l_type, l_stride, l_offset) CLASS GL11Ext
   Break( JR_AbstractMethod( "glMatrixIndexPointerOES" ) )
   RETURN NIL

    
METHOD glWeightPointerOES_4_int_int_int_Buffer(l_size, l_type, l_stride, l_pointer) CLASS GL11Ext
   Break( JR_AbstractMethod( "glWeightPointerOES" ) )
   RETURN NIL

    
METHOD glWeightPointerOES_4_int_int_int_int(l_size, l_type, l_stride, l_offset) CLASS GL11Ext
   Break( JR_AbstractMethod( "glWeightPointerOES" ) )
   RETURN NIL


METHOD glMatrixIndexPointerOES_4(a1, a2, a3, a4) CLASS GL11Ext
    IF JR_IsInt(a1) .AND. JR_IsInt(a2) .AND. JR_IsInt(a3) .AND. JR_IsInt(a4)
        RETURN ::glMatrixIndexPointerOES_4_int_int_int_int(a1, a2, a3, a4)
    ENDIF
    IF JR_IsInt(a1) .AND. JR_IsInt(a2) .AND. JR_IsInt(a3) .AND. JR_IsA(a4, "Buffer")
        RETURN ::glMatrixIndexPointerOES_4_int_int_int_Buffer(a1, a2, a3, a4)
    ENDIF
    RETURN ::glMatrixIndexPointerOES_4_int_int_int_int(a1, a2, a3, a4)

METHOD glWeightPointerOES_4(a1, a2, a3, a4) CLASS GL11Ext
    IF JR_IsInt(a1) .AND. JR_IsInt(a2) .AND. JR_IsInt(a3) .AND. JR_IsInt(a4)
        RETURN ::glWeightPointerOES_4_int_int_int_int(a1, a2, a3, a4)
    ENDIF
    IF JR_IsInt(a1) .AND. JR_IsInt(a2) .AND. JR_IsInt(a3) .AND. JR_IsA(a4, "Buffer")
        RETURN ::glWeightPointerOES_4_int_int_int_Buffer(a1, a2, a3, a4)
    ENDIF
    RETURN ::glWeightPointerOES_4_int_int_int_int(a1, a2, a3, a4)


