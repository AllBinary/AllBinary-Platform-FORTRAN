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
! package org.allbinary.animation.vector
module VectorCenterGenerator_m
  use JR_m
  use HashMap_m
  use GPoint_m
  use GraphicItemInterface_m
  use LinesGraphicItem_m
  use Points_m
  use BasicGraphicsPipeline_m
  use LogUtil_m
  use StringMaker_m
  use CommonLabels_m
  use CommonStrings_m
  use BasicArrayList_m
  use Integer_m
  implicit none

  type, extends(JObject) :: VectorCenterGenerator
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    integer(4) :: f_minX = 0
    integer(4) :: f_minY = 0
    integer(4) :: f_maxX = 0
    integer(4) :: f_maxY = 0
    integer(4) :: f_dx = 0
    integer(4) :: f_dy = 0
    integer(4) :: f_width = 0
    integer(4) :: f_height = 0
  contains
    procedure :: jm_calculate_1 => VectorCenterGenerator_jm_calculate_1
    procedure :: jm_transform_1 => VectorCenterGenerator_jm_transform_1
    procedure :: jm_getInstance_1 => VectorCenterGenerator_jm_getInstance_1
    procedure :: jm_getWidth_0 => VectorCenterGenerator_jm_getWidth_0
    procedure :: jm_setWidth_1 => VectorCenterGenerator_jm_setWidth_1
    procedure :: jm_getHeight_0 => VectorCenterGenerator_jm_getHeight_0
    procedure :: jm_setHeight_1 => VectorCenterGenerator_jm_setHeight_1
  end type


contains

  function VectorCenterGenerator_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(VectorCenterGenerator), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (VectorCenterGenerator)
      jresult => object
    end select
  end function

  recursive function VectorCenterGenerator_jnew_0() result(this)
    class(VectorCenterGenerator), pointer :: this
    allocate(this)
    this%jclass = 'VectorCenterGenerator'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_minX = Integer_jstatic_MAX_VALUE()
    this%f_minY = Integer_jstatic_MAX_VALUE()
    this%f_maxX = Integer_jstatic_MIN_VALUE()
    this%f_maxY = Integer_jstatic_MIN_VALUE()
    this%f_dx = 0
    this%f_dy = 0
    
    
        continue
  end function

  recursive subroutine VectorCenterGenerator_jm_calculate_1(this, j_hashMap)
    class(VectorCenterGenerator), target :: this
    class(HashMap), target, optional :: j_hashMap
    type(JRef), allocatable :: j_graphicItemArray(:)
    integer(4) :: j_size
    class(GraphicItemInterface), pointer :: j_item
    integer(4) :: j_index
    integer(4) :: j_max
    integer(4) :: j_middle
    class(CommonLabels), pointer :: j_commonLabels
    character(len=:), allocatable :: j_s
    integer(4) :: j_currentMiddleX
    integer(4) :: j_currentMiddleY
    class(JObject), pointer :: jtemp1
    class(Points), pointer :: jtemp2
    class(StringMaker), pointer :: jtemp3
    class(StringMaker), pointer :: jtemp4
    class(StringMaker), pointer :: jtemp5
    class(StringMaker), pointer :: jtemp6
    class(StringMaker), pointer :: jtemp7
    class(StringMaker), pointer :: jtemp8
    class(StringMaker), pointer :: jtemp9
    class(StringMaker), pointer :: jtemp10
    class(StringMaker), pointer :: jtemp11
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => j_hashMap%jm_keySet_0()
        j_graphicItemArray = jtemp1%jm_toArray_0()
        j_size = size(j_graphicItemArray, 1)
        j_index = 0
        do while ((j_index < j_size))
            j_item => GraphicItemInterface_jcast(j_hashMap%jm_get_1(j_graphicItemArray((j_index) + 1)%v))
            if (JR_strEquals(j_item%jm_getName_0(), LinesGraphicItem_jm_getStaticName_0())) then
                jtemp2 => j_item%jm_getPointsInterface_0()
                call this%jm_getInstance_1(jtemp2%jm_getPoints_0())
            end if
            j_index = j_index + 1
        end do
        call this%f_logUtil%jm_putF_3(((((((('minX: ' // JR_intString(this%f_minX)) // ' minY: ') // JR_intString(this%f_minY)) // ' maxX: ') // JR_intString(this%f_maxX)) // ' maxY: ') // JR_intString(this%f_maxY)), this, this%f_commonStrings%f_GET_INSTANCE)
        call this%jm_setWidth_1((this%f_maxX - this%f_minX))
        call this%jm_setHeight_1((this%f_maxY - this%f_minY))
        j_max = this%jm_getWidth_0()
        if ((this%jm_getHeight_0() > j_max)) then
            j_max = this%jm_getHeight_0()
        end if
        j_middle = (j_max / 2)
        j_commonLabels => CommonLabels_jm_getInstance_0()
        jtemp11 => StringMaker_jnew_0()
        jtemp10 => jtemp11%jm_append_1(j_commonLabels%f_WIDTH_LABEL)
        jtemp9 => jtemp10%jm_appendint_1(this%jm_getWidth_0())
        jtemp8 => jtemp9%jm_append_1(j_commonLabels%f_HEIGHT_LABEL)
        jtemp7 => jtemp8%jm_appendint_1(this%jm_getHeight_0())
        jtemp6 => jtemp7%jm_append_1(' max: ')
        jtemp5 => jtemp6%jm_appendint_1(j_max)
        jtemp4 => jtemp5%jm_append_1(' middle: ')
        jtemp3 => jtemp4%jm_appendint_1(j_middle)
        j_s = jtemp3%jm_toString_0()
        call this%f_logUtil%jm_putF_3(j_s, this, this%f_commonStrings%f_GET_INSTANCE)
        j_currentMiddleX = (this%f_minX + (this%jm_getWidth_0() / 2))
        j_currentMiddleY = (this%f_minY + (this%jm_getHeight_0() / 2))
        this%f_dx = (j_middle - j_currentMiddleX)
        this%f_dy = (j_middle - j_currentMiddleY)
  end subroutine

  recursive subroutine VectorCenterGenerator_jm_transform_1(this, j_hashMap)
    class(VectorCenterGenerator), target :: this
    class(HashMap), target, optional :: j_hashMap
    type(JRef), allocatable :: j_graphicItemArray(:)
    integer(4) :: j_size
    class(GraphicItemInterface), pointer :: j_item
    class(BasicArrayList), pointer :: j_list
    class(Points), pointer :: j_newPoints
    integer(4) :: j_index
    class(StringMaker), pointer :: jtemp12
    class(StringMaker), pointer :: jtemp13
    class(StringMaker), pointer :: jtemp14
    class(StringMaker), pointer :: jtemp15
    class(StringMaker), pointer :: jtemp16
    class(JObject), pointer :: jtemp17
    class(Points), pointer :: jtemp18
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_calculate_1(j_hashMap)
        jtemp16 => StringMaker_jnew_0()
        jtemp15 => jtemp16%jm_append_1(' dx: ')
        jtemp14 => jtemp15%jm_appendint_1(this%f_dx)
        jtemp13 => jtemp14%jm_append_1(' dy: ')
        jtemp12 => jtemp13%jm_appendint_1(this%f_dy)
        call this%f_logUtil%jm_putF_3(jtemp12%jm_toString_0(), this, this%f_commonStrings%f_GET_INSTANCE)
        jtemp17 => j_hashMap%jm_keySet_0()
        j_graphicItemArray = jtemp17%jm_toArray_0()
        j_size = size(j_graphicItemArray, 1)
        j_index = 0
        do while ((j_index < j_size))
            j_item => GraphicItemInterface_jcast(j_hashMap%jm_get_1(j_graphicItemArray((j_index) + 1)%v))
            jtemp18 => j_item%jm_getPointsInterface_0()
            j_list => VectorCenterGenerator_jm_translate_3(jtemp18%jm_getPoints_0(), this%f_dx, this%f_dy)
            j_newPoints => Points_jnew_0()
            call j_newPoints%jm_addPoints_1(j_list)
            call j_item%jm_setPointsInterface_1(j_newPoints)
            j_index = j_index + 1
        end do
  end subroutine

  recursive subroutine VectorCenterGenerator_jm_getInstance_1(this, j_pointVector)
    class(VectorCenterGenerator), target :: this
    class(BasicArrayList), target, optional :: j_pointVector
    integer(4) :: j_size
    class(GPoint), pointer :: j_point
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_size = j_pointVector%jm_size_0()
            j_index = 0
            do while ((j_index < j_size))
                j_point => GPoint_jcast(j_pointVector%jm_get_1(j_index))
                if ((j_point%jm_getX_0() < this%f_minX)) then
                    this%f_minX = j_point%jm_getX_0()
                end if
                if ((j_point%jm_getX_0() > this%f_maxX)) then
                    this%f_maxX = j_point%jm_getX_0()
                end if
                if ((j_point%jm_getY_0() < this%f_minY)) then
                    this%f_minY = j_point%jm_getY_0()
                end if
                if ((j_point%jm_getY_0() > this%f_maxY)) then
                    this%f_maxY = j_point%jm_getY_0()
                end if
                j_index = j_index + 1
            end do
  end subroutine

  recursive function VectorCenterGenerator_jm_translate_3(j_list, j_x, j_y) result(jresult)
    class(BasicArrayList), target, optional :: j_list
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(BasicArrayList), pointer :: jresult
    class(BasicGraphicsPipeline), pointer :: j_graphicsPipe
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_graphicsPipe => BasicGraphicsPipeline_jnew_1(j_list)
        call j_graphicsPipe%jm_createMatrix_0()
        call j_graphicsPipe%jm_translate_2(j_x, j_y)
        jresult => j_graphicsPipe%jm_getMatrix_0()
        return
  end function

  recursive function VectorCenterGenerator_jm_getWidth_0(this) result(jresult)
    class(VectorCenterGenerator), target :: this
    integer(4) :: jresult
        jresult = this%f_width
        return
  end function

  recursive subroutine VectorCenterGenerator_jm_setWidth_1(this, j_width)
    class(VectorCenterGenerator), target :: this
    integer(4), value :: j_width
        this%f_width = j_width
  end subroutine

  recursive function VectorCenterGenerator_jm_getHeight_0(this) result(jresult)
    class(VectorCenterGenerator), target :: this
    integer(4) :: jresult
        jresult = this%f_height
        return
  end function

  recursive subroutine VectorCenterGenerator_jm_setHeight_1(this, j_height)
    class(VectorCenterGenerator), target :: this
    integer(4), value :: j_height
        this%f_height = j_height
  end subroutine
end module VectorCenterGenerator_m

