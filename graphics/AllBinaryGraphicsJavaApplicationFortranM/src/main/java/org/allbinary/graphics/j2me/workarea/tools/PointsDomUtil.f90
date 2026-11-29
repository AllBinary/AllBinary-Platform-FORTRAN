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
! package org.allbinary.graphics.j2me.workarea.tools
module PointsDomUtil_m
  use JR_m
  use GPoint_m
  use PointFactory_m
  use WorkAreaJPanel_m
  use CanvasDom_m
  use PositionStrings_m
  use BasicArrayList_m
  use Node_m
  use Document_m
  use Integer_m
  use Double_m
  use PointsUtil_m
  use IntegerDimension_m
  implicit none

  type, extends(JObject) :: PointsDomUtil
    character(len=:), allocatable :: f_LINES
    character(len=:), allocatable :: f_POINTONE
    character(len=:), allocatable :: f_POINTTWO
    character(len=:), allocatable :: f_ROTATEDPOINTONE
    character(len=:), allocatable :: f_ROTATEDPOINTTWO
    character(len=:), allocatable :: f_LINE
  contains
    procedure :: jm_toDom_2 => PointsDomUtil_jm_toDom_2
    procedure :: jm_getPointNode_2 => PointsDomUtil_jm_getPointNode_2
  end type

  class(PointsDomUtil), pointer, save :: PointsDomUtil_jcell_instance => null()
  logical, save :: PointsDomUtil_jset_instance = .false.

contains

  function PointsDomUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PointsDomUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PointsDomUtil)
      jresult => object
    end select
  end function

  function PointsDomUtil_jstatic_instance() result(jresult)
    class(PointsDomUtil), pointer :: jresult
    if (.not. PointsDomUtil_jset_instance) then
      PointsDomUtil_jset_instance = .true.
      PointsDomUtil_jcell_instance => PointsDomUtil_jnew_0()
    end if
    jresult => PointsDomUtil_jcell_instance
  end function

  subroutine PointsDomUtil_jsetstatic_instance(jvalue)
    class(PointsDomUtil), target, optional :: jvalue
    PointsDomUtil_jset_instance = .true.
    if (present(jvalue)) then
      PointsDomUtil_jcell_instance => jvalue
    else
      PointsDomUtil_jcell_instance => null()
    end if
  end subroutine

  function PointsDomUtil_jnew_0() result(this)
    class(PointsDomUtil), pointer :: this
    allocate(this)
    this%jclass = 'PointsDomUtil'
    this%f_LINES = ''
    this%f_POINTONE = ''
    this%f_POINTTWO = ''
    this%f_ROTATEDPOINTONE = ''
    this%f_ROTATEDPOINTTWO = ''
    this%f_LINE = ''
    this%f_LINES = 'lines'
    this%f_POINTONE = 'pointOne'
    this%f_POINTTWO = 'pointTwo'
    this%f_ROTATEDPOINTONE = 'rotatedPointOne'
    this%f_ROTATEDPOINTTWO = 'rotatedPointTwo'
    this%f_LINE = 'line'
  end function

  recursive function PointsDomUtil_jm_getInstance_0() result(jresult)
    class(PointsDomUtil), pointer :: jresult
        jresult => PointsDomUtil_jstatic_instance()
        return
  end function

  recursive function PointsDomUtil_jm_toDom_2(this, j_canvasDom, j_pointVector) result(jresult)
    class(PointsDomUtil), target :: this
    class(CanvasDom), target, optional :: j_canvasDom
    class(BasicArrayList), target, optional :: j_pointVector
    class(Node), pointer :: jresult
    class(BasicArrayList), pointer :: j_tempPointVector
    class(Document), pointer :: j_document
    class(Node), pointer :: j_linesNode
    integer(4) :: j_size2
    integer(4) :: j_size
    class(GPoint), pointer :: j_firstPoint
    class(GPoint), pointer :: j_rotatedFirstPoint
    integer(4) :: j_index
    class(Node), pointer :: j_lineNode
    class(GPoint), pointer :: j_rotatedSecondPoint
    class(GPoint), pointer :: j_secondPoint
    class(Node), pointer :: j_pointOneNode
    class(Node), pointer :: j_pointTwoNode
    class(Node), pointer :: j_rotatedPointOneNode
    class(Node), pointer :: j_rotatedPointTwoNode
    class(PointsUtil), pointer :: jtemp1
    class(PointFactory), pointer :: jtemp2
    class(IntegerDimension), pointer :: jtemp3
    class(IntegerDimension), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp3 => j_canvasDom%jm_getDimension_0()
        jtemp4 => j_canvasDom%jm_getDimension_0()
        jtemp2 => PointFactory_jm_getInstance_0()
        jtemp1 => PointsUtil_jm_getInstance_0()
        j_tempPointVector => jtemp1%jm_doTransforms_3(j_pointVector, j_canvasDom%jm_getAngle_0(), jtemp2%jm_createXY_2(jtemp3%jm_getWidth_0(), jtemp4%jm_getHeight_0()))
        j_document => WorkAreaJPanel_jm_getDocument_0()
        j_linesNode => Node_jcast(j_document%jm_createElement_1(this%f_LINES))
        j_size2 = j_tempPointVector%jm_size_0()
        j_size = j_pointVector%jm_size_0()
        j_firstPoint => null()
        j_rotatedFirstPoint => null()
        j_index = 0
        if (((j_index < j_size) .and. (j_index < j_size2))) then
            j_rotatedFirstPoint => GPoint_jcast(j_tempPointVector%jm_get_1(j_index))
            j_firstPoint => GPoint_jcast(j_pointVector%jm_get_1(j_index))
            j_index = j_index + 1
        end if
        do while (((j_index < j_size) .and. (j_index < j_size2)))
            j_lineNode => Node_jcast(j_document%jm_createElement_1(this%f_LINE))
            j_rotatedSecondPoint => GPoint_jcast(j_tempPointVector%jm_get_1(j_index))
            j_secondPoint => GPoint_jcast(j_pointVector%jm_get_1(j_index))
            j_pointOneNode => this%jm_getPointNode_2(j_firstPoint, this%f_POINTONE)
            j_pointTwoNode => this%jm_getPointNode_2(j_secondPoint, this%f_POINTTWO)
            j_rotatedPointOneNode => this%jm_getPointNode_2(j_rotatedFirstPoint, this%f_ROTATEDPOINTONE)
            j_rotatedPointTwoNode => this%jm_getPointNode_2(j_rotatedSecondPoint, this%f_ROTATEDPOINTTWO)
            call j_lineNode%jm_appendChild_1(j_pointOneNode)
            call j_lineNode%jm_appendChild_1(j_pointTwoNode)
            call j_lineNode%jm_appendChild_1(j_rotatedPointOneNode)
            call j_lineNode%jm_appendChild_1(j_rotatedPointTwoNode)
            j_firstPoint => j_secondPoint
            j_rotatedFirstPoint => j_rotatedSecondPoint
            call j_linesNode%jm_appendChild_1(j_lineNode)
            j_index = j_index + 1
        end do
        jresult => j_linesNode
        return
  end function

  recursive function PointsDomUtil_jm_getPointNode_2(this, j_point, j_pointName) result(jresult)
    class(PointsDomUtil), target :: this
    class(GPoint), target, optional :: j_point
    character(len=*), intent(in) :: j_pointName
    class(Node), pointer :: jresult
    class(Document), pointer :: j_document
    class(Node), pointer :: j_pointNode
    class(Node), pointer :: j_xNode
    class(Node), pointer :: j_xTextNode
    class(Node), pointer :: j_yNode
    class(Node), pointer :: j_yTextNode
    class(PositionStrings), pointer :: jtemp5
    class(PositionStrings), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_document => WorkAreaJPanel_jm_getDocument_0()
        j_pointNode => Node_jcast(j_document%jm_createElement_1(j_pointName))
        jtemp5 => PositionStrings_jm_getInstance_0()
        j_xNode => Node_jcast(j_document%jm_createElement_1(jtemp5%f_X))
        j_xTextNode => Node_jcast(j_document%jm_createTextNode_1(JR_intString(j_point%jm_getX_0())))
        call j_xNode%jm_appendChild_1(j_xTextNode)
        jtemp6 => PositionStrings_jm_getInstance_0()
        j_yNode => Node_jcast(j_document%jm_createElement_1(jtemp6%f_Y))
        j_yTextNode => Node_jcast(j_document%jm_createTextNode_1(JR_intString(j_point%jm_getY_0())))
        call j_yNode%jm_appendChild_1(j_yTextNode)
        call j_pointNode%jm_appendChild_1(j_xNode)
        call j_pointNode%jm_appendChild_1(j_yNode)
        jresult => j_pointNode
        return
  end function
end module PointsDomUtil_m

