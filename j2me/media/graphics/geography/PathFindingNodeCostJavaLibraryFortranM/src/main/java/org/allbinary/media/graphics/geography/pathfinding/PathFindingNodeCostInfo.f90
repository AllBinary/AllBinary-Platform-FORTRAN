!
! AllBinary Open License Version 1
! Copyright (c) 2006 AllBinary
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
module PathFindingNodeCostInfo_m
  use JR_m
  use StringMaker_m
  use CommonLabels_m
  use PathFindingNodeCostInfoData_m
  implicit none

  type, extends(JObject) :: PathFindingNodeCostInfo
    class(PathFindingNodeCostInfoData), pointer :: f_pathFindingNodeCostInfoData => null()
    integer(8) :: f_costFromStartP = 0_8
    integer(8) :: f_costToEndP = 0_8
    integer(8) :: f_totalCostP = 0_8
  contains
    procedure :: jm_setCostToEnd_1 => PathFindingNodeCostInfo_jm_setCostToEnd_1
    procedure :: jm_setTotalCost_1 => PathFindingNodeCostInfo_jm_setTotalCost_1
    procedure :: jm_setCalculatedTotalCost_0 => PathFindingNodeCostInfo_jm_setCalculatedTotalCost_0
    procedure :: jm_setCostFromStart_1 => PathFindingNodeCostInfo_jm_setCostFromStart_1
    procedure :: jm_addCostFromStart_1 => PathFindingNodeCostInfo_jm_addCostFromStart_1
    procedure :: jm_compareTo_1 => PathFindingNodeCostInfo_jm_compareTo_1
    procedure :: jm_toString_0 => PathFindingNodeCostInfo_jm_toString_0
    procedure :: jr_compareTo => PathFindingNodeCostInfo_jr_compareTo
  end type


contains

  function PathFindingNodeCostInfo_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PathFindingNodeCostInfo), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PathFindingNodeCostInfo)
      jresult => object
    end select
  end function

  function PathFindingNodeCostInfo_jr_compareTo(this, other) result(jresult)
    class(PathFindingNodeCostInfo), target :: this
    class(JObject), pointer, intent(in) :: other
    integer(4) :: jresult
    jresult = this%jm_compareTo_1(PathFindingNodeCostInfo_jcast(other))
  end function

  recursive function PathFindingNodeCostInfo_jnew_2(j_costFromStart, j_costToGoal) result(this)
    integer(8), value :: j_costFromStart
    integer(8), value :: j_costToGoal
    class(PathFindingNodeCostInfo), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'PathFindingNodeCostInfo'
    this%f_pathFindingNodeCostInfoData => PathFindingNodeCostInfoData_jm_getInstance_0()
    
    
    
        this%f_costFromStartP = j_costFromStart
        this%f_costToEndP = j_costToGoal
        call this%jm_setCalculatedTotalCost_0()
  end function

  recursive subroutine PathFindingNodeCostInfo_jm_setCostToEnd_1(this, j_costToEnd)
    class(PathFindingNodeCostInfo), target :: this
    integer(8), value :: j_costToEnd
        this%f_costToEndP = j_costToEnd
  end subroutine

  recursive subroutine PathFindingNodeCostInfo_jm_setTotalCost_1(this, j_totalCost)
    class(PathFindingNodeCostInfo), target :: this
    integer(8), value :: j_totalCost
        this%f_totalCostP = j_totalCost
  end subroutine

  recursive subroutine PathFindingNodeCostInfo_jm_setCalculatedTotalCost_0(this)
    class(PathFindingNodeCostInfo), target :: this
        this%f_totalCostP = (this%f_costFromStartP + this%f_costToEndP)
        if ((this%f_totalCostP > int(this%f_pathFindingNodeCostInfoData%f_MAX_NODE_COST, 8))) then
            error stop JR_toString(JR_newJObject('Exception'))
        end if
  end subroutine

  recursive subroutine PathFindingNodeCostInfo_jm_setCostFromStart_1(this, j_cost)
    class(PathFindingNodeCostInfo), target :: this
    integer(8), value :: j_cost
        this%f_costFromStartP = j_cost
  end subroutine

  recursive subroutine PathFindingNodeCostInfo_jm_addCostFromStart_1(this, j_cost)
    class(PathFindingNodeCostInfo), target :: this
    integer(8), value :: j_cost
        this%f_costFromStartP = (this%f_costFromStartP + j_cost)
  end subroutine

  recursive function PathFindingNodeCostInfo_jm_compareTo_1(this, j_pathFindingNodeCostInfo) result(jresult)
    class(PathFindingNodeCostInfo), target :: this
    class(PathFindingNodeCostInfo), target, optional :: j_pathFindingNodeCostInfo
    integer(4) :: jresult
        if ((this%f_totalCostP < j_pathFindingNodeCostInfo%f_totalCostP)) then
            jresult = (-1)
            return
        else if ((this%f_totalCostP > j_pathFindingNodeCostInfo%f_totalCostP)) then
            jresult = 1
            return
        end if
        jresult = 0
        return
  end function

  recursive function PathFindingNodeCostInfo_jm_toString_0(this) result(jresult)
    class(PathFindingNodeCostInfo), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: jtemp1
    class(CommonLabels), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jtemp1 = JR_className(this)
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp1)
        jtemp2 => CommonLabels_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp2%f_COLON_SEP)
        jdiscardRef => j_stringBuffer%jm_append_1('CostFromStart: ')
        jdiscardRef => j_stringBuffer%jm_appendlong_1(this%f_costFromStartP)
        jdiscardRef => j_stringBuffer%jm_append_1(' CostToEnd: ')
        jdiscardRef => j_stringBuffer%jm_appendlong_1(this%f_costToEndP)
        jdiscardRef => j_stringBuffer%jm_append_1(' TotalCost: ')
        jdiscardRef => j_stringBuffer%jm_appendlong_1(this%f_totalCostP)
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function
end module PathFindingNodeCostInfo_m

