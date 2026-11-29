!
! AllBinary Open License Version 1
! Copyright (c) 2011 AllBinary
! 
! By agreeing to this license you and any business entity you represent are
! legally bound to the AllBinary Open License Version 1 legal agreement.
! 
! You may obtain the AllBinary Open License Version 1 legal agreement from
! AllBinary or the root directory of AllBinary's AllBinary Platform repository.
! 
! Created By: Travis Berthelot
!  
! Generated Code Do Not Modify
! package org.allbinary.animation
module SVGAsJSONSimpleLoader_m
  use JR_m
  use GraphicsStrings_m
  use PrimitiveIntUtil_m
  use StringMaker_m
  use PositionStrings_m
  use CommonSeps_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use JSONArray_m
  use JSONException_m
  use JSONObject_m
  use System_m
  use Double_m
  use ShapeTypeFactory_m
  use ShapeType_m
  implicit none

  type, extends(JObject) :: SVGAsJSONSimpleLoader
    class(GraphicsStrings), pointer :: f_graphicsStrings => null()
    class(ShapeTypeFactory), pointer :: f_shapeTypeFactory => null()
    character(len=:), allocatable :: f_KEY_SVG
    character(len=:), allocatable :: f_KEY_X1
    character(len=:), allocatable :: f_KEY_Y1
    character(len=:), allocatable :: f_KEY_X2
    character(len=:), allocatable :: f_KEY_Y2
    character(len=:), allocatable :: f_KEY_CX
    character(len=:), allocatable :: f_KEY_CY
    character(len=:), allocatable :: f_KEY_R
    character(len=:), allocatable :: f_KEY_X
    character(len=:), allocatable :: f_KEY_Y
    character(len=:), allocatable :: f_ERROR_PARSE_SVG_JSON
    character(len=:), allocatable :: f_ERROR_MISSING_KEY_PREFIX
    character(len=:), allocatable :: f_ERROR_INVALID_NUMBER_PREFIX
    character(len=:), allocatable :: f_ERROR_EXPECTED_OBJECT_PREFIX
    integer(4), allocatable :: f_EMPTY_POINTS(:,:)
    integer(4), allocatable :: f_SHAPE_SEPARATOR(:)
    integer(4) :: f_CIRCLE_SEGMENTS = 0
  contains
    procedure :: jm_load_1 => SVGAsJSONSimpleLoader_jm_load_1
    procedure :: jm_addShapes_3 => SVGAsJSONSimpleLoader_jm_addShapes_3
    procedure :: jm_addShape_3 => SVGAsJSONSimpleLoader_jm_addShape_3
    procedure :: jm_addLine_2 => SVGAsJSONSimpleLoader_jm_addLine_2
    procedure :: jm_addCircle_2 => SVGAsJSONSimpleLoader_jm_addCircle_2
    procedure :: jm_addRectangle_2 => SVGAsJSONSimpleLoader_jm_addRectangle_2
    procedure :: jm_addPoint_3 => SVGAsJSONSimpleLoader_jm_addPoint_3
    procedure :: jm_addSeparator_1 => SVGAsJSONSimpleLoader_jm_addSeparator_1
    procedure :: jm_readInt_2 => SVGAsJSONSimpleLoader_jm_readInt_2
    procedure :: jm_readInt_3 => SVGAsJSONSimpleLoader_jm_readInt_3
    procedure :: jm_toInt_2 => SVGAsJSONSimpleLoader_jm_toInt_2
    procedure :: jm_asObject_2 => SVGAsJSONSimpleLoader_jm_asObject_2
    procedure :: jm_toPoints_1 => SVGAsJSONSimpleLoader_jm_toPoints_1
  end type

  class(SVGAsJSONSimpleLoader), pointer, save :: SVGAsJSONSimpleLoader_jcell_instance => null()
  logical, save :: SVGAsJSONSimpleLoader_jset_instance = .false.

contains

  function SVGAsJSONSimpleLoader_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SVGAsJSONSimpleLoader), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SVGAsJSONSimpleLoader)
      jresult => object
    end select
  end function

  function SVGAsJSONSimpleLoader_jstatic_instance() result(jresult)
    class(SVGAsJSONSimpleLoader), pointer :: jresult
    if (.not. SVGAsJSONSimpleLoader_jset_instance) then
      SVGAsJSONSimpleLoader_jset_instance = .true.
      SVGAsJSONSimpleLoader_jcell_instance => SVGAsJSONSimpleLoader_jnew_0()
    end if
    jresult => SVGAsJSONSimpleLoader_jcell_instance
  end function

  subroutine SVGAsJSONSimpleLoader_jsetstatic_instance(jvalue)
    class(SVGAsJSONSimpleLoader), target, optional :: jvalue
    SVGAsJSONSimpleLoader_jset_instance = .true.
    if (present(jvalue)) then
      SVGAsJSONSimpleLoader_jcell_instance => jvalue
    else
      SVGAsJSONSimpleLoader_jcell_instance => null()
    end if
  end subroutine

  function SVGAsJSONSimpleLoader_jnew_0() result(this)
    class(SVGAsJSONSimpleLoader), pointer :: this
    class(PositionStrings), pointer :: jtemp1
    class(PositionStrings), pointer :: jtemp2
    allocate(this)
    this%jclass = 'SVGAsJSONSimpleLoader'
    this%f_KEY_SVG = ''
    this%f_KEY_X1 = ''
    this%f_KEY_Y1 = ''
    this%f_KEY_X2 = ''
    this%f_KEY_Y2 = ''
    this%f_KEY_CX = ''
    this%f_KEY_CY = ''
    this%f_KEY_R = ''
    this%f_KEY_X = ''
    this%f_KEY_Y = ''
    this%f_ERROR_PARSE_SVG_JSON = ''
    this%f_ERROR_MISSING_KEY_PREFIX = ''
    this%f_ERROR_INVALID_NUMBER_PREFIX = ''
    this%f_ERROR_EXPECTED_OBJECT_PREFIX = ''
    this%f_graphicsStrings => GraphicsStrings_jm_getInstance_0()
    this%f_shapeTypeFactory => ShapeTypeFactory_jm_getInstance_0()
    this%f_KEY_SVG = 'svg'
    this%f_KEY_X1 = 'x1'
    this%f_KEY_Y1 = 'y1'
    this%f_KEY_X2 = 'x2'
    this%f_KEY_Y2 = 'y2'
    this%f_KEY_CX = 'cx'
    this%f_KEY_CY = 'cy'
    this%f_KEY_R = 'r'
    jtemp1 => PositionStrings_jm_getInstance_0()
    this%f_KEY_X = jtemp1%f_X
    jtemp2 => PositionStrings_jm_getInstance_0()
    this%f_KEY_Y = jtemp2%f_Y
    this%f_ERROR_PARSE_SVG_JSON = 'Unable to parse SVG JSON'
    this%f_ERROR_MISSING_KEY_PREFIX = 'Missing key: '
    this%f_ERROR_INVALID_NUMBER_PREFIX = 'Invalid number for key: '
    this%f_ERROR_EXPECTED_OBJECT_PREFIX = 'Expected object for: '
    this%f_EMPTY_POINTS = PrimitiveIntUtil_jm_getTwoDimensionalArrayInstance_0()
    this%f_SHAPE_SEPARATOR = [integer(4) :: 1000, 1000]
    this%f_CIRCLE_SEGMENTS = 16
  end function

  recursive function SVGAsJSONSimpleLoader_jm_getInstance_0() result(jresult)
    class(SVGAsJSONSimpleLoader), pointer :: jresult
        jresult => SVGAsJSONSimpleLoader_jstatic_instance()
        return
  end function

  recursive function SVGAsJSONSimpleLoader_jm_load_1(this, j_svgAsJson) result(jresult)
    class(SVGAsJSONSimpleLoader), target :: this
    character(len=*), intent(in) :: j_svgAsJson
    integer(4), allocatable :: jresult(:,:)
    class(JSONObject), pointer :: j_root
    class(JObject), pointer :: j_svgValue
    class(JSONObject), pointer :: j_svg
    class(BasicArrayList), pointer :: j_pointVector
    type(JRef), allocatable :: j_objectArray(:)
    integer(4) :: j_size
    character(len=:), allocatable :: j_key
    class(JObject), pointer :: j_value
    integer(4) :: j_index
    logical :: jsc_N70752
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (.false.) then
            jresult = this%f_EMPTY_POINTS
            return
        end if
        continue ! try
            j_root => JSONObject_jnew_1(j_svgAsJson)
            j_svgValue => j_root%jm_opt_1(this%f_KEY_SVG)
            j_svg => merge(j_root, this%jm_asObject_2(j_svgValue, this%f_KEY_SVG), (.not. associated(j_svgValue)))
            j_pointVector => BasicArrayListD_jnew_0()
            j_objectArray = j_svg%jm_keysAsArray_0()
            j_size = size(j_objectArray, 1)
            j_index = 0
            do while ((j_index < j_size))
                j_key = JR_toString(j_objectArray((j_index) + 1)%v)
                j_value => j_svg%jm_opt_1(j_key)
                if (JR_same(this%f_shapeTypeFactory%f_KEY_LINE, j_key)) then
                    call this%jm_addShapes_3(j_pointVector, j_value, this%f_shapeTypeFactory%f_LINE)
                else if (this%f_shapeTypeFactory%jm_equals_1(j_key)) then
                    call this%jm_addShapes_3(j_pointVector, j_value, this%f_shapeTypeFactory%f_CIRCLE)
                else
                    jsc_N70752 = JR_same(this%f_shapeTypeFactory%f_KEY_RECT, j_key)
                if (.not. jsc_N70752) then
                    jsc_N70752 = JR_same(this%f_shapeTypeFactory%f_KEY_RECTANGLE, j_key)
                end if
                if (jsc_N70752) then
                    call this%jm_addShapes_3(j_pointVector, j_value, this%f_shapeTypeFactory%f_RECTANGLE)
                end if
                end if
                j_index = j_index + 1
            end do
            jresult = this%jm_toPoints_1(j_pointVector)
            return
  end function

  recursive subroutine SVGAsJSONSimpleLoader_jm_addShapes_3(this, j_pointVector, j_value, j_shapeType)
    class(SVGAsJSONSimpleLoader), target :: this
    class(BasicArrayList), target, optional :: j_pointVector
    class(JObject), target, optional :: j_value
    class(ShapeType), target, optional :: j_shapeType
    class(JSONArray), pointer :: j_array
    integer(4) :: j_size
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((JR_className(j_value) == 'JSONArray')) then
            j_array => JSONArray_jcast(j_value)
            j_size = j_array%jm_length_0()
            j_index = 0
            do while ((j_index < j_size))
                call this%jm_addShape_3(j_pointVector, j_array%jm_opt_1(j_index), j_shapeType)
                j_index = j_index + 1
            end do
        else
            call this%jm_addShape_3(j_pointVector, j_value, j_shapeType)
        end if
  end subroutine

  recursive subroutine SVGAsJSONSimpleLoader_jm_addShape_3(this, j_pointVector, j_value, j_shapeType)
    class(SVGAsJSONSimpleLoader), target :: this
    class(BasicArrayList), target, optional :: j_pointVector
    class(JObject), target, optional :: j_value
    class(ShapeType), target, optional :: j_shapeType
    class(JSONObject), pointer :: j_shape
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_shape => this%jm_asObject_2(j_value, j_shapeType%jm_getName_0())
        if (JR_same(j_shapeType, this%f_shapeTypeFactory%f_LINE)) then
            call this%jm_addLine_2(j_pointVector, j_shape)
        else if (JR_same(j_shapeType, this%f_shapeTypeFactory%f_CIRCLE)) then
            call this%jm_addCircle_2(j_pointVector, j_shape)
        else
            call this%jm_addRectangle_2(j_pointVector, j_shape)
        end if
  end subroutine

  recursive subroutine SVGAsJSONSimpleLoader_jm_addLine_2(this, j_pointVector, j_line)
    class(SVGAsJSONSimpleLoader), target :: this
    class(BasicArrayList), target, optional :: j_pointVector
    class(JSONObject), target, optional :: j_line
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_addPoint_3(j_pointVector, this%jm_readInt_2(j_line, this%f_KEY_X1), this%jm_readInt_2(j_line, this%f_KEY_Y1))
        call this%jm_addPoint_3(j_pointVector, this%jm_readInt_2(j_line, this%f_KEY_X2), this%jm_readInt_2(j_line, this%f_KEY_Y2))
        call this%jm_addSeparator_1(j_pointVector)
  end subroutine

  recursive subroutine SVGAsJSONSimpleLoader_jm_addCircle_2(this, j_pointVector, j_circle)
    class(SVGAsJSONSimpleLoader), target :: this
    class(BasicArrayList), target, optional :: j_pointVector
    class(JSONObject), target, optional :: j_circle
    integer(4) :: j_cx
    integer(4) :: j_cy
    integer(4) :: j_radius
    real(8) :: j_angle
    integer(4) :: j_x
    integer(4) :: j_y
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_cx = this%jm_readInt_2(j_circle, this%f_KEY_CX)
        j_cy = this%jm_readInt_2(j_circle, this%f_KEY_CY)
        j_radius = this%jm_readInt_2(j_circle, this%f_KEY_R)
        j_index = 0
        do while ((j_index <= this%f_CIRCLE_SEGMENTS))
            j_angle = ((((Math_jstatic_PI() * 2.0d0) * real(j_index, 8))) / real(this%f_CIRCLE_SEGMENTS, 8))
            j_x = JR_round((real(j_cx, 8) + ((cos(j_angle) * real(j_radius, 8)))))
            j_y = JR_round((real(j_cy, 8) + ((sin(j_angle) * real(j_radius, 8)))))
            call this%jm_addPoint_3(j_pointVector, j_x, j_y)
            j_index = j_index + 1
        end do
        call this%jm_addSeparator_1(j_pointVector)
  end subroutine

  recursive subroutine SVGAsJSONSimpleLoader_jm_addRectangle_2(this, j_pointVector, j_rectangle)
    class(SVGAsJSONSimpleLoader), target :: this
    class(BasicArrayList), target, optional :: j_pointVector
    class(JSONObject), target, optional :: j_rectangle
    integer(4) :: j_x
    integer(4) :: j_y
    integer(4) :: j_width
    integer(4) :: j_height
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_x = this%jm_readInt_3(j_rectangle, this%f_KEY_X, 0)
        j_y = this%jm_readInt_3(j_rectangle, this%f_KEY_Y, 0)
        j_width = this%jm_readInt_2(j_rectangle, this%f_graphicsStrings%f_WIDTH)
        j_height = this%jm_readInt_2(j_rectangle, this%f_graphicsStrings%f_HEIGHT)
        call this%jm_addPoint_3(j_pointVector, j_x, j_y)
        call this%jm_addPoint_3(j_pointVector, (j_x + j_width), j_y)
        call this%jm_addPoint_3(j_pointVector, (j_x + j_width), (j_y + j_height))
        call this%jm_addPoint_3(j_pointVector, j_x, (j_y + j_height))
        call this%jm_addPoint_3(j_pointVector, j_x, j_y)
        call this%jm_addSeparator_1(j_pointVector)
  end subroutine

  recursive subroutine SVGAsJSONSimpleLoader_jm_addPoint_3(this, j_pointVector, j_x, j_y)
    class(SVGAsJSONSimpleLoader), target :: this
    class(BasicArrayList), target, optional :: j_pointVector
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = j_pointVector%jm_add_1([integer(4) :: j_x, j_y])
  end subroutine

  recursive subroutine SVGAsJSONSimpleLoader_jm_addSeparator_1(this, j_pointVector)
    class(SVGAsJSONSimpleLoader), target :: this
    class(BasicArrayList), target, optional :: j_pointVector
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = j_pointVector%jm_add_1([integer(4) :: this%f_SHAPE_SEPARATOR((0) + 1), this%f_SHAPE_SEPARATOR((1) + 1)])
  end subroutine

  recursive function SVGAsJSONSimpleLoader_jm_readInt_2(this, j_anyType, j_key) result(jresult)
    class(SVGAsJSONSimpleLoader), target :: this
    class(JSONObject), target, optional :: j_anyType
    character(len=*), intent(in) :: j_key
    integer(4) :: jresult
    class(JObject), pointer :: j_value
        j_value => j_anyType%jm_get_1(j_key)
        if ((.not. associated(j_value))) then
            error stop JR_toString(JR_newJObject('IllegalArgumentException'))
        end if
        jresult = this%jm_toInt_2(j_value, j_key)
        return
  end function

  recursive function SVGAsJSONSimpleLoader_jm_readInt_3(this, j_anyType, j_key, j_defaultValue) result(jresult)
    class(SVGAsJSONSimpleLoader), target :: this
    class(JSONObject), target, optional :: j_anyType
    character(len=*), intent(in) :: j_key
    integer(4), value :: j_defaultValue
    integer(4) :: jresult
    class(JObject), pointer :: j_value
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            if (j_anyType%jm_has_1(j_key)) then
                j_value => j_anyType%jm_get_1(j_key)
                jresult = this%jm_toInt_2(j_value, j_key)
                return
            end if
        jresult = j_defaultValue
        return
  end function

  recursive function SVGAsJSONSimpleLoader_jm_toInt_2(this, j_value, j_key) result(jresult)
    class(SVGAsJSONSimpleLoader), target :: this
    class(JObject), target, optional :: j_value
    character(len=*), intent(in) :: j_key
    integer(4) :: jresult
        if ((JR_className(j_value) == 'Number')) then
            associate (jstatic_N74600 => j_value)
            jresult = JR_round(jstatic_N74600%jm_doubleValue_0())
            return
            end associate
        end if
        if ((JR_className(j_value) == 'String')) then
            jresult = JR_round(Double_jm_parseDouble_1(j_value))
            return
        end if
        error stop JR_toString(JR_newJObject('IllegalArgumentException'))
  end function

  recursive function SVGAsJSONSimpleLoader_jm_asObject_2(this, j_value, j_name) result(jresult)
    class(SVGAsJSONSimpleLoader), target :: this
    class(JObject), target, optional :: j_value
    character(len=*), intent(in) :: j_name
    class(JSONObject), pointer :: jresult
        if ((JR_className(j_value) == 'JSONObject')) then
            jresult => JSONObject_jcast(j_value)
            return
        end if
        error stop JR_toString(JR_newJObject('IllegalArgumentException'))
  end function

  recursive function SVGAsJSONSimpleLoader_jm_toPoints_1(this, j_pointVector) result(jresult)
    class(SVGAsJSONSimpleLoader), target :: this
    class(BasicArrayList), target, optional :: j_pointVector
    integer(4), allocatable :: jresult(:,:)
    integer(4), allocatable :: j_points(:,:)
    integer(4), allocatable :: j_point(:)
    integer(4) :: j_index
        if ((j_pointVector%jm_size_0() == 0)) then
            jresult = this%f_EMPTY_POINTS
            return
        end if
        j_points = JR_newIntArray2(j_pointVector%jm_size_0(), 2)
        j_index = 0
        do while ((j_index < j_pointVector%jm_size_0()))
            j_point = JR_unboxIntArray(j_pointVector%jm_get_1(j_index))
            j_points((j_index) + 1, :) = j_point
            j_index = j_index + 1
        end do
        jresult = j_points
        return
  end function

  recursive subroutine SVGAsJSONSimpleLoader_jm_main_1(j_args)
    type(JString) :: j_args(:)
    character(len=:), allocatable :: j_svgAsJson
    integer(4), allocatable :: j_points(:,:)
    class(StringMaker), pointer :: j_stringBuilder
    integer(4) :: j_size
    integer(4) :: j_size2
    integer(4) :: j_index2
    integer(4) :: j_index
    class(SVGAsJSONSimpleLoader), pointer :: jtemp3
    class(CommonSeps), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_svgAsJson = (((((((((JR_unescape('{\"svg\": {\n') // JR_unescape('    \"rect\": {\n')) // JR_unescape('        \"width\": 20,\n')) // JR_unescape('        \"fill\": \"#008c00\",\n')) // JR_unescape('        \"height\": 20\n')) // JR_unescape('    },\n')) // JR_unescape('    \"xmlns\": \"http://www.w3.org/2000/svg\",\n')) // JR_unescape('    \"width\": 20,\n')) // JR_unescape('    \"height\": 20\n')) // JR_unescape('}}\n'))
        jtemp3 => SVGAsJSONSimpleLoader_jm_getInstance_0()
        j_points = jtemp3%jm_load_1(j_svgAsJson)
        j_stringBuilder => StringMaker_jnew_0()
        j_size = size(j_points, 1)
        j_index = 0
        do while ((j_index < j_size))
            j_size2 = size(j_points((j_index) + 1, :), 1)
            j_index2 = 0
            do while ((j_index2 < j_size2))
                jdiscardRef => j_stringBuilder%jm_appendint_1(j_points((j_index) + 1, (j_index2) + 1))
                jtemp4 => CommonSeps_jm_getInstance_0()
                jdiscardRef => j_stringBuilder%jm_append_1(jtemp4%f_COMMA)
                j_index2 = j_index2 + 1
            end do
            j_index = j_index + 1
        end do
        call JR_println(j_stringBuilder%jm_toString_0())
  end subroutine
end module SVGAsJSONSimpleLoader_m

