// Generated Code Do Not Modify
// package javax.microedition.khronos.opengles
#include "hbclass.ch"

CREATE CLASS GL11 INHERIT JObject
   METHOD jifaces()
   METHOD jinit_GL11_0()
   METHOD glBindBuffer_2(l_target, l_buffer)
   METHOD glBufferData_4(l_target, l_size, l_data, l_usage)
   METHOD glBufferSubData_4(l_target, l_offset, l_size, l_data)
   METHOD glClipPlanef_3(l_plane, l_equation, l_offset)
   METHOD glClipPlanef_2(l_plane, l_equation)
   METHOD glColor4ub_4(l_red, l_green, l_blue, l_alpha)
   METHOD glColorPointer_4(l_size, l_type, l_stride, l_offset)
   METHOD glDeleteBuffers_3(l_n, l_buffers, l_offset)
   METHOD glDeleteBuffers_2(l_n, l_buffers)
   METHOD glDrawElements_4(l_mode, l_count, l_type, l_offset)
   METHOD glGenBuffers_3(l_n, l_buffers, l_offset)
   METHOD glGenBuffers_2(l_n, l_buffers)
   METHOD glGetBufferParameteriv_4(l_target, l_pname, l_params, l_offset)
   METHOD glGetBufferParameteriv_3(l_target, l_pname, l_params)
   METHOD glGetClipPlanef_3(l_pname, l_eqn, l_offset)
   METHOD glGetClipPlanef_2(l_pname, l_eqn)
   METHOD glGetFloatv_3(l_pname, l_params, l_offset)
   METHOD glGetFloatv_2(l_pname, l_params)
   METHOD glGetLightfv_4(l_light, l_pname, l_params, l_offset)
   METHOD glGetLightfv_3(l_light, l_pname, l_params)
   METHOD glGetMaterialfv_4(l_face, l_pname, l_params, l_offset)
   METHOD glGetMaterialfv_3(l_face, l_pname, l_params)
   METHOD glGetTexEnviv_4(l_env, l_pname, l_params, l_offset)
   METHOD glGetTexEnviv_3(l_env, l_pname, l_params)
   METHOD glGetTexParameterfv_4(l_target, l_pname, l_params, l_offset)
   METHOD glGetTexParameterfv_3(l_target, l_pname, l_params)
   METHOD glGetTexParameteriv_4(l_target, l_pname, l_params, l_offset)
   METHOD glGetTexParameteriv_3(l_target, l_pname, l_params)
   METHOD glIsBuffer_1(l_buffer)
   METHOD glIsEnabled_1(l_cap)
   METHOD glIsTexture_1(l_texture)
   METHOD glNormalPointer_3(l_type, l_stride, l_offset)
   METHOD glPointParameterf_2(l_pname, l_param)
   METHOD glPointParameterfv_3(l_pname, l_params, l_offset)
   METHOD glPointParameterfv_2(l_pname, l_params)
   METHOD glTexCoordPointer_4(l_size, l_type, l_stride, l_offset)
   METHOD glTexEnvi_3(l_target, l_pname, l_param)
   METHOD glTexEnviv_4(l_target, l_pname, l_params, l_offset)
   METHOD glTexEnviv_3(l_target, l_pname, l_params)
   METHOD glTexParameterfv_4(l_target, l_pname, l_params, l_offset)
   METHOD glTexParameterfv_3(l_target, l_pname, l_params)
   METHOD glTexParameteri_3(l_target, l_pname, l_param)
   METHOD glTexParameteriv_4(l_target, l_pname, l_params, l_offset)
   METHOD glTexParameteriv_3(l_target, l_pname, l_params)
   METHOD glVertexPointer_4(l_size, l_type, l_stride, l_offset)
ENDCLASS

CREATE CLASS GL11_jstatics
   VAR f_GL_ACTIVE_TEXTURE INIT 34016
   VAR f_GL_ADD_SIGNED INIT 34164
   VAR f_GL_ALPHA_SCALE INIT 3356
   VAR f_GL_ALPHA_TEST_FUNC INIT 3009
   VAR f_GL_ALPHA_TEST_REF INIT 3010
   VAR f_GL_ARRAY_BUFFER INIT 34962
   VAR f_GL_ARRAY_BUFFER_BINDING INIT 34964
   VAR f_GL_BLEND_DST INIT 3040
   VAR f_GL_BLEND_SRC INIT 3041
   VAR f_GL_BUFFER_ACCESS INIT 35003
   VAR f_GL_BUFFER_SIZE INIT 34660
   VAR f_GL_BUFFER_USAGE INIT 34661
   VAR f_GL_CLIENT_ACTIVE_TEXTURE INIT 34017
   VAR f_GL_CLIP_PLANE0 INIT 12288
   VAR f_GL_CLIP_PLANE1 INIT 12289
   VAR f_GL_CLIP_PLANE2 INIT 12290
   VAR f_GL_CLIP_PLANE3 INIT 12291
   VAR f_GL_CLIP_PLANE4 INIT 12292
   VAR f_GL_CLIP_PLANE5 INIT 12293
   VAR f_GL_COLOR_ARRAY_BUFFER_BINDING INIT 34968
   VAR f_GL_COLOR_ARRAY_POINTER INIT 32912
   VAR f_GL_COLOR_ARRAY_SIZE INIT 32897
   VAR f_GL_COLOR_ARRAY_STRIDE INIT 32899
   VAR f_GL_COLOR_ARRAY_TYPE INIT 32898
   VAR f_GL_COLOR_CLEAR_VALUE INIT 3106
   VAR f_GL_COLOR_WRITEMASK INIT 3107
   VAR f_GL_COMBINE INIT 34160
   VAR f_GL_COMBINE_ALPHA INIT 34162
   VAR f_GL_COMBINE_RGB INIT 34161
   VAR f_GL_CONSTANT INIT 34166
   VAR f_GL_COORD_REPLACE_OES INIT 34914
   VAR f_GL_CULL_FACE_MODE INIT 2885
   VAR f_GL_CURRENT_COLOR INIT 2816
   VAR f_GL_CURRENT_NORMAL INIT 2818
   VAR f_GL_CURRENT_TEXTURE_COORDS INIT 2819
   VAR f_GL_DEPTH_CLEAR_VALUE INIT 2931
   VAR f_GL_DEPTH_FUNC INIT 2932
   VAR f_GL_DEPTH_RANGE INIT 2928
   VAR f_GL_DEPTH_WRITEMASK INIT 2930
   VAR f_GL_DOT3_RGB INIT 34478
   VAR f_GL_DOT3_RGBA INIT 34479
   VAR f_GL_DYNAMIC_DRAW INIT 35048
   VAR f_GL_ELEMENT_ARRAY_BUFFER INIT 34963
   VAR f_GL_ELEMENT_ARRAY_BUFFER_BINDING INIT 34965
   VAR f_GL_FRONT_FACE INIT 2886
   VAR f_GL_GENERATE_MIPMAP INIT 33169
   VAR f_GL_GENERATE_MIPMAP_HINT INIT 33170
   VAR f_GL_INTERPOLATE INIT 34165
   VAR f_GL_LINE_WIDTH INIT 2849
   VAR f_GL_LOGIC_OP_MODE INIT 3056
   VAR f_GL_MATRIX_MODE INIT 2976
   VAR f_GL_MAX_CLIP_PLANES INIT 3378
   VAR f_GL_MODELVIEW_MATRIX INIT 2982
   VAR f_GL_MODELVIEW_MATRIX_FLOAT_AS_INT_BITS_OES INIT 35213
   VAR f_GL_MODELVIEW_STACK_DEPTH INIT 2979
   VAR f_GL_NORMAL_ARRAY_BUFFER_BINDING INIT 34967
   VAR f_GL_NORMAL_ARRAY_POINTER INIT 32911
   VAR f_GL_NORMAL_ARRAY_STRIDE INIT 32895
   VAR f_GL_NORMAL_ARRAY_TYPE INIT 32894
   VAR f_GL_OPERAND0_ALPHA INIT 34200
   VAR f_GL_OPERAND0_RGB INIT 34192
   VAR f_GL_OPERAND1_ALPHA INIT 34201
   VAR f_GL_OPERAND1_RGB INIT 34193
   VAR f_GL_OPERAND2_ALPHA INIT 34202
   VAR f_GL_OPERAND2_RGB INIT 34194
   VAR f_GL_POINT_DISTANCE_ATTENUATION INIT 33065
   VAR f_GL_POINT_FADE_THRESHOLD_SIZE INIT 33064
   VAR f_GL_POINT_SIZE INIT 2833
   VAR f_GL_POINT_SIZE_ARRAY_BUFFER_BINDING_OES INIT 35743
   VAR f_GL_POINT_SIZE_ARRAY_OES INIT 35740
   VAR f_GL_POINT_SIZE_ARRAY_POINTER_OES INIT 35212
   VAR f_GL_POINT_SIZE_ARRAY_STRIDE_OES INIT 35211
   VAR f_GL_POINT_SIZE_ARRAY_TYPE_OES INIT 35210
   VAR f_GL_POINT_SIZE_MAX INIT 33063
   VAR f_GL_POINT_SIZE_MIN INIT 33062
   VAR f_GL_POINT_SPRITE_OES INIT 34913
   VAR f_GL_POLYGON_OFFSET_FACTOR INIT 32824
   VAR f_GL_POLYGON_OFFSET_UNITS INIT 10752
   VAR f_GL_PREVIOUS INIT 34168
   VAR f_GL_PRIMARY_COLOR INIT 34167
   VAR f_GL_PROJECTION_MATRIX INIT 2983
   VAR f_GL_PROJECTION_MATRIX_FLOAT_AS_INT_BITS_OES INIT 35214
   VAR f_GL_PROJECTION_STACK_DEPTH INIT 2980
   VAR f_GL_RGB_SCALE INIT 34163
   VAR f_GL_SAMPLE_BUFFERS INIT 32936
   VAR f_GL_SAMPLE_COVERAGE_INVERT INIT 32939
   VAR f_GL_SAMPLE_COVERAGE_VALUE INIT 32938
   VAR f_GL_SAMPLES INIT 32937
   VAR f_GL_SCISSOR_BOX INIT 3088
   VAR f_GL_SHADE_MODEL INIT 2900
   VAR f_GL_SRC0_ALPHA INIT 34184
   VAR f_GL_SRC0_RGB INIT 34176
   VAR f_GL_SRC1_ALPHA INIT 34185
   VAR f_GL_SRC1_RGB INIT 34177
   VAR f_GL_SRC2_ALPHA INIT 34186
   VAR f_GL_SRC2_RGB INIT 34178
   VAR f_GL_STATIC_DRAW INIT 35044
   VAR f_GL_STENCIL_CLEAR_VALUE INIT 2961
   VAR f_GL_STENCIL_FAIL INIT 2964
   VAR f_GL_STENCIL_FUNC INIT 2962
   VAR f_GL_STENCIL_PASS_DEPTH_FAIL INIT 2965
   VAR f_GL_STENCIL_PASS_DEPTH_PASS INIT 2966
   VAR f_GL_STENCIL_REF INIT 2967
   VAR f_GL_STENCIL_VALUE_MASK INIT 2963
   VAR f_GL_STENCIL_WRITEMASK INIT 2968
   VAR f_GL_SUBTRACT INIT 34023
   VAR f_GL_TEXTURE_BINDING_2D INIT 32873
   VAR f_GL_TEXTURE_COORD_ARRAY_BUFFER_BINDING INIT 34970
   VAR f_GL_TEXTURE_COORD_ARRAY_POINTER INIT 32914
   VAR f_GL_TEXTURE_COORD_ARRAY_SIZE INIT 32904
   VAR f_GL_TEXTURE_COORD_ARRAY_STRIDE INIT 32906
   VAR f_GL_TEXTURE_COORD_ARRAY_TYPE INIT 32905
   VAR f_GL_TEXTURE_MATRIX INIT 2984
   VAR f_GL_TEXTURE_MATRIX_FLOAT_AS_INT_BITS_OES INIT 35215
   VAR f_GL_TEXTURE_STACK_DEPTH INIT 2981
   VAR f_GL_VERTEX_ARRAY_BUFFER_BINDING INIT 34966
   VAR f_GL_VERTEX_ARRAY_POINTER INIT 32910
   VAR f_GL_VERTEX_ARRAY_SIZE INIT 32890
   VAR f_GL_VERTEX_ARRAY_STRIDE INIT 32892
   VAR f_GL_VERTEX_ARRAY_TYPE INIT 32891
   VAR f_GL_VIEWPORT INIT 2978
   VAR f_GL_WRITE_ONLY INIT 35001
   METHOD jclinit()
ENDCLASS

FUNCTION GL11_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GL11_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GL11_jstatics
   RETURN Self

METHOD jifaces() CLASS GL11
   RETURN " GL10 " + ::JObject:jifaces()

METHOD jinit_GL11_0() CLASS GL11
   RETURN Self

    
METHOD glBindBuffer_2(l_target, l_buffer) CLASS GL11
   Break( JR_AbstractMethod( "glBindBuffer" ) )
   RETURN NIL

    
METHOD glBufferData_4(l_target, l_size, l_data, l_usage) CLASS GL11
   Break( JR_AbstractMethod( "glBufferData" ) )
   RETURN NIL

    
METHOD glBufferSubData_4(l_target, l_offset, l_size, l_data) CLASS GL11
   Break( JR_AbstractMethod( "glBufferSubData" ) )
   RETURN NIL

    
METHOD glClipPlanef_3(l_plane, l_equation, l_offset) CLASS GL11
   Break( JR_AbstractMethod( "glClipPlanef" ) )
   RETURN NIL

    
METHOD glClipPlanef_2(l_plane, l_equation) CLASS GL11
   Break( JR_AbstractMethod( "glClipPlanef" ) )
   RETURN NIL

    
METHOD glColor4ub_4(l_red, l_green, l_blue, l_alpha) CLASS GL11
   Break( JR_AbstractMethod( "glColor4ub" ) )
   RETURN NIL

    
METHOD glColorPointer_4(l_size, l_type, l_stride, l_offset) CLASS GL11
   Break( JR_AbstractMethod( "glColorPointer" ) )
   RETURN NIL

    
METHOD glDeleteBuffers_3(l_n, l_buffers, l_offset) CLASS GL11
   Break( JR_AbstractMethod( "glDeleteBuffers" ) )
   RETURN NIL

    
METHOD glDeleteBuffers_2(l_n, l_buffers) CLASS GL11
   Break( JR_AbstractMethod( "glDeleteBuffers" ) )
   RETURN NIL

    
METHOD glDrawElements_4(l_mode, l_count, l_type, l_offset) CLASS GL11
   Break( JR_AbstractMethod( "glDrawElements" ) )
   RETURN NIL

    
METHOD glGenBuffers_3(l_n, l_buffers, l_offset) CLASS GL11
   Break( JR_AbstractMethod( "glGenBuffers" ) )
   RETURN NIL

    
METHOD glGenBuffers_2(l_n, l_buffers) CLASS GL11
   Break( JR_AbstractMethod( "glGenBuffers" ) )
   RETURN NIL

    
METHOD glGetBufferParameteriv_4(l_target, l_pname, l_params, l_offset) CLASS GL11
   Break( JR_AbstractMethod( "glGetBufferParameteriv" ) )
   RETURN NIL

    
METHOD glGetBufferParameteriv_3(l_target, l_pname, l_params) CLASS GL11
   Break( JR_AbstractMethod( "glGetBufferParameteriv" ) )
   RETURN NIL

    
METHOD glGetClipPlanef_3(l_pname, l_eqn, l_offset) CLASS GL11
   Break( JR_AbstractMethod( "glGetClipPlanef" ) )
   RETURN NIL

    
METHOD glGetClipPlanef_2(l_pname, l_eqn) CLASS GL11
   Break( JR_AbstractMethod( "glGetClipPlanef" ) )
   RETURN NIL

    
METHOD glGetFloatv_3(l_pname, l_params, l_offset) CLASS GL11
   Break( JR_AbstractMethod( "glGetFloatv" ) )
   RETURN NIL

    
METHOD glGetFloatv_2(l_pname, l_params) CLASS GL11
   Break( JR_AbstractMethod( "glGetFloatv" ) )
   RETURN NIL

    
METHOD glGetLightfv_4(l_light, l_pname, l_params, l_offset) CLASS GL11
   Break( JR_AbstractMethod( "glGetLightfv" ) )
   RETURN NIL

    
METHOD glGetLightfv_3(l_light, l_pname, l_params) CLASS GL11
   Break( JR_AbstractMethod( "glGetLightfv" ) )
   RETURN NIL

    
METHOD glGetMaterialfv_4(l_face, l_pname, l_params, l_offset) CLASS GL11
   Break( JR_AbstractMethod( "glGetMaterialfv" ) )
   RETURN NIL

    
METHOD glGetMaterialfv_3(l_face, l_pname, l_params) CLASS GL11
   Break( JR_AbstractMethod( "glGetMaterialfv" ) )
   RETURN NIL

    
METHOD glGetTexEnviv_4(l_env, l_pname, l_params, l_offset) CLASS GL11
   Break( JR_AbstractMethod( "glGetTexEnviv" ) )
   RETURN NIL

    
METHOD glGetTexEnviv_3(l_env, l_pname, l_params) CLASS GL11
   Break( JR_AbstractMethod( "glGetTexEnviv" ) )
   RETURN NIL

    
METHOD glGetTexParameterfv_4(l_target, l_pname, l_params, l_offset) CLASS GL11
   Break( JR_AbstractMethod( "glGetTexParameterfv" ) )
   RETURN NIL

    
METHOD glGetTexParameterfv_3(l_target, l_pname, l_params) CLASS GL11
   Break( JR_AbstractMethod( "glGetTexParameterfv" ) )
   RETURN NIL

    
METHOD glGetTexParameteriv_4(l_target, l_pname, l_params, l_offset) CLASS GL11
   Break( JR_AbstractMethod( "glGetTexParameteriv" ) )
   RETURN NIL

    
METHOD glGetTexParameteriv_3(l_target, l_pname, l_params) CLASS GL11
   Break( JR_AbstractMethod( "glGetTexParameteriv" ) )
   RETURN NIL

    
METHOD glIsBuffer_1(l_buffer) CLASS GL11
   Break( JR_AbstractMethod( "glIsBuffer" ) )
   RETURN NIL

    
METHOD glIsEnabled_1(l_cap) CLASS GL11
   Break( JR_AbstractMethod( "glIsEnabled" ) )
   RETURN NIL

    
METHOD glIsTexture_1(l_texture) CLASS GL11
   Break( JR_AbstractMethod( "glIsTexture" ) )
   RETURN NIL

    
METHOD glNormalPointer_3(l_type, l_stride, l_offset) CLASS GL11
   Break( JR_AbstractMethod( "glNormalPointer" ) )
   RETURN NIL

    
METHOD glPointParameterf_2(l_pname, l_param) CLASS GL11
   Break( JR_AbstractMethod( "glPointParameterf" ) )
   RETURN NIL

    
METHOD glPointParameterfv_3(l_pname, l_params, l_offset) CLASS GL11
   Break( JR_AbstractMethod( "glPointParameterfv" ) )
   RETURN NIL

    
METHOD glPointParameterfv_2(l_pname, l_params) CLASS GL11
   Break( JR_AbstractMethod( "glPointParameterfv" ) )
   RETURN NIL

    
METHOD glTexCoordPointer_4(l_size, l_type, l_stride, l_offset) CLASS GL11
   Break( JR_AbstractMethod( "glTexCoordPointer" ) )
   RETURN NIL

    
METHOD glTexEnvi_3(l_target, l_pname, l_param) CLASS GL11
   Break( JR_AbstractMethod( "glTexEnvi" ) )
   RETURN NIL

    
METHOD glTexEnviv_4(l_target, l_pname, l_params, l_offset) CLASS GL11
   Break( JR_AbstractMethod( "glTexEnviv" ) )
   RETURN NIL

    
METHOD glTexEnviv_3(l_target, l_pname, l_params) CLASS GL11
   Break( JR_AbstractMethod( "glTexEnviv" ) )
   RETURN NIL

    
METHOD glTexParameterfv_4(l_target, l_pname, l_params, l_offset) CLASS GL11
   Break( JR_AbstractMethod( "glTexParameterfv" ) )
   RETURN NIL

    
METHOD glTexParameterfv_3(l_target, l_pname, l_params) CLASS GL11
   Break( JR_AbstractMethod( "glTexParameterfv" ) )
   RETURN NIL

    
METHOD glTexParameteri_3(l_target, l_pname, l_param) CLASS GL11
   Break( JR_AbstractMethod( "glTexParameteri" ) )
   RETURN NIL

    
METHOD glTexParameteriv_4(l_target, l_pname, l_params, l_offset) CLASS GL11
   Break( JR_AbstractMethod( "glTexParameteriv" ) )
   RETURN NIL

    
METHOD glTexParameteriv_3(l_target, l_pname, l_params) CLASS GL11
   Break( JR_AbstractMethod( "glTexParameteriv" ) )
   RETURN NIL

    
METHOD glVertexPointer_4(l_size, l_type, l_stride, l_offset) CLASS GL11
   Break( JR_AbstractMethod( "glVertexPointer" ) )
   RETURN NIL



