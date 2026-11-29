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
module GeographicMapCellPathHistoryInfo_m
  use JR_m
  use GeographicMapCellPosition_m
  use SimpleGeographicMapCellPositionFactory_m
  implicit none

  type, extends(JObject) :: GeographicMapCellPathHistoryInfo
    class(GeographicMapCellPosition), pointer :: f_previousGeographicMapCellPosition => null()
    class(GeographicMapCellPosition), pointer :: f_previousOnPathGeographicMapCellPosition => null()
    class(GeographicMapCellPosition), pointer :: f_nextUnvisitedOnPathGeographicMapCellPosition => null()
    class(GeographicMapCellPosition), pointer :: f_nextOnPathGeographicMapCellPosition => null()
    class(GeographicMapCellPosition), pointer :: f_nextChosenOnPathGeographicMapCellPosition => null()
  contains
    procedure :: jm_getPreviousGeographicMapCellPosition_0 => GeographicMapCellPathHistoryInfo_jm_getPreviousGeograp_7085a9e7
    procedure :: jm_setPreviousGeographicMapCellPosition_1 => GeographicMapCellPathHistoryInfo_jm_setPreviousGeograp_0065015c
    procedure :: jm_getPreviousOnPathGeographicMapCellPosition_0 => GeographicMapCellPathHistoryInfo_jm_getPreviousOnPathG_0a85f023
    procedure :: jm_setPreviousOnPathGeographicMapCellPosition_1 => GeographicMapCellPathHistoryInfo_jm_setPreviousOnPathG_2d9ae098
    procedure :: jm_getNextUnvisitedOnPathGeographicMapCellPosition_0 => GeographicMapCellPathHistoryInfo_jm_getNextUnvisitedOn_40ca66e2
    procedure :: jm_setNextUnvisitedOnPathGeographicMapCellPosition_1 => GeographicMapCellPathHistoryInfo_jm_setNextUnvisitedOn_3b3d9eef
    procedure :: jm_getNextOnPathGeographicMapCellPosition_0 => GeographicMapCellPathHistoryInfo_jm_getNextOnPathGeogr_c18f3627
    procedure :: jm_setNextOnPathGeographicMapCellPosition_1 => GeographicMapCellPathHistoryInfo_jm_setNextOnPathGeogr_d6f6809c
    procedure :: jm_getNextChosenOnPathGeographicMapCellPosition_0 => GeographicMapCellPathHistoryInfo_jm_getNextChosenOnPat_1499f955
    procedure :: jm_setNextChosenOnPathGeographicMapCellPosition_1 => GeographicMapCellPathHistoryInfo_jm_setNextChosenOnPat_c6349cca
  end type


contains

  function GeographicMapCellPathHistoryInfo_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GeographicMapCellPathHistoryInfo), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GeographicMapCellPathHistoryInfo)
      jresult => object
    end select
  end function

  function GeographicMapCellPathHistoryInfo_jnew_0() result(this)
    class(GeographicMapCellPathHistoryInfo), pointer :: this
    allocate(this)
    this%jclass = 'GeographicMapCellPathHistoryInfo'
    this%f_previousGeographicMapCellPosition => SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()
    this%f_previousOnPathGeographicMapCellPosition => SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()
    this%f_nextUnvisitedOnPathGeographicMapCellPosition => SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()
    this%f_nextOnPathGeographicMapCellPosition => SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()
    this%f_nextChosenOnPathGeographicMapCellPosition => SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()
  end function

  recursive function GeographicMapCellPathHistoryInfo_jm_getPreviousGeograp_7085a9e7(this) result(jresult)
    class(GeographicMapCellPathHistoryInfo), target :: this
    class(GeographicMapCellPosition), pointer :: jresult
        jresult => this%f_previousGeographicMapCellPosition
        return
  end function

  recursive subroutine GeographicMapCellPathHistoryInfo_jm_setPreviousGeograp_0065015c(this, j_previousGeographicMapCellPosition)
    class(GeographicMapCellPathHistoryInfo), target :: this
    class(GeographicMapCellPosition), target, optional :: j_previousGeographicMapCellPosition
        this%f_previousGeographicMapCellPosition => j_previousGeographicMapCellPosition
  end subroutine

  recursive function GeographicMapCellPathHistoryInfo_jm_getPreviousOnPathG_0a85f023(this) result(jresult)
    class(GeographicMapCellPathHistoryInfo), target :: this
    class(GeographicMapCellPosition), pointer :: jresult
        jresult => this%f_previousOnPathGeographicMapCellPosition
        return
  end function

  recursive subroutine GeographicMapCellPathHistoryInfo_jm_setPreviousOnPathG_2d9ae098(this, j_previousOnPathGeographicMapCellPosition)
    class(GeographicMapCellPathHistoryInfo), target :: this
    class(GeographicMapCellPosition), target, optional :: j_previousOnPathGeographicMapCellPosition
        this%f_previousOnPathGeographicMapCellPosition => j_previousOnPathGeographicMapCellPosition
  end subroutine

  recursive function GeographicMapCellPathHistoryInfo_jm_getNextUnvisitedOn_40ca66e2(this) result(jresult)
    class(GeographicMapCellPathHistoryInfo), target :: this
    class(GeographicMapCellPosition), pointer :: jresult
        jresult => this%f_nextUnvisitedOnPathGeographicMapCellPosition
        return
  end function

  recursive subroutine GeographicMapCellPathHistoryInfo_jm_setNextUnvisitedOn_3b3d9eef(this, j_nextUnvisitedOnPathGeographicMapCellPosition)
    class(GeographicMapCellPathHistoryInfo), target :: this
    class(GeographicMapCellPosition), target, optional :: j_nextUnvisitedOnPathGeographicMapCellPosition
        this%f_nextUnvisitedOnPathGeographicMapCellPosition => j_nextUnvisitedOnPathGeographicMapCellPosition
  end subroutine

  recursive function GeographicMapCellPathHistoryInfo_jm_getNextOnPathGeogr_c18f3627(this) result(jresult)
    class(GeographicMapCellPathHistoryInfo), target :: this
    class(GeographicMapCellPosition), pointer :: jresult
        jresult => this%f_nextOnPathGeographicMapCellPosition
        return
  end function

  recursive subroutine GeographicMapCellPathHistoryInfo_jm_setNextOnPathGeogr_d6f6809c(this, j_nextOnPathGeographicMapCellPosition)
    class(GeographicMapCellPathHistoryInfo), target :: this
    class(GeographicMapCellPosition), target, optional :: j_nextOnPathGeographicMapCellPosition
        this%f_nextOnPathGeographicMapCellPosition => j_nextOnPathGeographicMapCellPosition
  end subroutine

  recursive function GeographicMapCellPathHistoryInfo_jm_getNextChosenOnPat_1499f955(this) result(jresult)
    class(GeographicMapCellPathHistoryInfo), target :: this
    class(GeographicMapCellPosition), pointer :: jresult
        jresult => this%f_nextChosenOnPathGeographicMapCellPosition
        return
  end function

  recursive subroutine GeographicMapCellPathHistoryInfo_jm_setNextChosenOnPat_c6349cca(this, j_nextChosenOnPathGeographicMapCellPosition)
    class(GeographicMapCellPathHistoryInfo), target :: this
    class(GeographicMapCellPosition), target, optional :: j_nextChosenOnPathGeographicMapCellPosition
        this%f_nextChosenOnPathGeographicMapCellPosition => j_nextChosenOnPathGeographicMapCellPosition
  end subroutine
end module GeographicMapCellPathHistoryInfo_m

