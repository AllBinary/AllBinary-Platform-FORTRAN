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
! package org.allbinary.media.graphics.geography.pathfinding
module PathFindingNode_m
  use JR_m
  use NullUtil_m
  use CommonSeps_m
  use StringMaker_m
  use GeographicMapCellPosition_m
  use SimpleGeographicMapCellPositionFactory_m
  use CommonLabels_m
  implicit none

  type, extends(JObject) :: PathFindingNode
    class(JObject), pointer :: f_parent => null()
    class(GeographicMapCellPosition), pointer :: f_geographicMapCellPosition => null()
  contains
    procedure :: jm_getParentP_0 => PathFindingNode_jm_getParentP_0
    procedure :: jm_setGeographicMapCellPositionP_1 => PathFindingNode_jm_setGeographicMapCellPositionP_1
    procedure :: jm_toString_0 => PathFindingNode_jm_toString_0
  end type


contains

  function PathFindingNode_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PathFindingNode), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PathFindingNode)
      jresult => object
    end select
  end function

  recursive function PathFindingNode_jnew_2(j_parent, j_geographicMapCellPosition) result(this)
    class(JObject), target, optional :: j_parent
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    class(PathFindingNode), pointer :: this
    class(NullUtil), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'PathFindingNode'
    jtemp1 => NullUtil_jm_getInstance_0()
    this%f_parent => jtemp1%f_NULL_OBJECT
    this%f_geographicMapCellPosition => SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()
        this%f_parent => j_parent
        call this%jm_setGeographicMapCellPositionP_1(j_geographicMapCellPosition)
        if (JR_same(this%f_geographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219())) then
            error stop JR_toString(JR_newJObject('Exception'))
        end if
  end function

  recursive function PathFindingNode_jm_getParentP_0(this) result(jresult)
    class(PathFindingNode), target :: this
    class(PathFindingNode), pointer :: jresult
        jresult => PathFindingNode_jcast(this%f_parent)
        return
  end function

  recursive subroutine PathFindingNode_jm_setGeographicMapCellPositionP_1(this, j_geographicMapCellPosition)
    class(PathFindingNode), target :: this
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
        this%f_geographicMapCellPosition => j_geographicMapCellPosition
  end subroutine

  recursive function PathFindingNode_jm_toString_0(this) result(jresult)
    class(PathFindingNode), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(PathFindingNode), pointer :: j_pathFindingNode
    character(len=:), allocatable :: jtemp2
    class(CommonLabels), pointer :: jtemp3
    class(CommonSeps), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jtemp2 = JR_className(this)
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp2)
        jtemp3 => CommonLabels_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp3%f_COLON_SEP)
        jdiscardRef => j_stringBuffer%jm_append_1(' Path: ')
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_geographicMapCellPosition%jm_toString_0())
        j_pathFindingNode => this%jm_getParentP_0()
        do while (associated(j_pathFindingNode))
            jdiscardRef => j_stringBuffer%jm_append_1(JR_toString(j_pathFindingNode%f_geographicMapCellPosition))
            jtemp4 => CommonSeps_jm_getInstance_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp4%f_SPACE)
            j_pathFindingNode => j_pathFindingNode%jm_getParentP_0()
        end do
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function
end module PathFindingNode_m

