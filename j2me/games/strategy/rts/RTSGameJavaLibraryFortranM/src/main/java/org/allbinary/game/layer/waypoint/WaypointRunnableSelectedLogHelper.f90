! 
! AllBinary Open License Version 1 
! Copyright (c) 2022 AllBinary 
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
! package org.allbinary.game.layer.waypoint
module WaypointRunnableSelectedLogHelper_m
  use JR_m
  use PathFindingLayerInterface_m
  use LogUtil_m
  use CommonStrings_m
  use StringMaker_m
  use WaypointRunnableLogHelper_m
  implicit none

  type, extends(WaypointRunnableLogHelper) :: WaypointRunnableSelectedLogHelper
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
  contains
    procedure :: jm_start_1 => WaypointRunnableSelectedLogHelper_jm_start_1
    procedure :: jm_end_1 => WaypointRunnableSelectedLogHelper_jm_end_1
  end type

  class(WaypointRunnableSelectedLogHelper), pointer, save :: WaypointRunnableSelectedLogHelper_jcell_instanceC => null()
  logical, save :: WaypointRunnableSelectedLogHelper_jset_instanceC = .false.

contains

  function WaypointRunnableSelectedLogHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(WaypointRunnableSelectedLogHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (WaypointRunnableSelectedLogHelper)
      jresult => object
    end select
  end function

  function WaypointRunnableSelectedLogHelper_jstatic_instanceC() result(jresult)
    class(WaypointRunnableSelectedLogHelper), pointer :: jresult
    if (.not. WaypointRunnableSelectedLogHelper_jset_instanceC) then
      WaypointRunnableSelectedLogHelper_jset_instanceC = .true.
      WaypointRunnableSelectedLogHelper_jcell_instanceC => WaypointRunnableSelectedLogHelper_jnew_0()
    end if
    jresult => WaypointRunnableSelectedLogHelper_jcell_instanceC
  end function

  subroutine WaypointRunnableSelectedLogHelper_jsetstatic_instanceC(jvalue)
    class(WaypointRunnableSelectedLogHelper), target, optional :: jvalue
    WaypointRunnableSelectedLogHelper_jset_instanceC = .true.
    if (present(jvalue)) then
      WaypointRunnableSelectedLogHelper_jcell_instanceC => jvalue
    else
      WaypointRunnableSelectedLogHelper_jcell_instanceC => null()
    end if
  end subroutine

  function WaypointRunnableSelectedLogHelper_jnew_0() result(this)
    class(WaypointRunnableSelectedLogHelper), pointer :: this
    allocate(this)
    this%jclass = 'WaypointRunnableSelectedLogHelper'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
  end function

  recursive function WaypointRunnableSelectedLogHelper_jm_getInstance_0() result(jresult)
    class(WaypointRunnableSelectedLogHelper), pointer :: jresult
        jresult => WaypointRunnableSelectedLogHelper_jstatic_instanceC()
        return
  end function

  recursive subroutine WaypointRunnableSelectedLogHelper_jm_start_1(this, j_pathFindingLayerInterface)
    class(WaypointRunnableSelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_pathFindingLayerInterface
    class(StringMaker), pointer :: jtemp1
    class(StringMaker), pointer :: jtemp2
    class(StringMaker), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp3 => StringMaker_jnew_0()
        jtemp2 => jtemp3%jm_append_1(j_pathFindingLayerInterface%jm_getName_0())
        jtemp1 => jtemp2%jm_append_1(this%f_commonStrings%f_START_RUNNABLE)
        call this%f_logUtil%jm_putF_3(jtemp1%jm_toString_0(), this, this%f_commonStrings%f_RUN)
  end subroutine

  recursive subroutine WaypointRunnableSelectedLogHelper_jm_end_1(this, j_pathFindingLayerInterface)
    class(WaypointRunnableSelectedLogHelper), target :: this
    class(PathFindingLayerInterface), target, optional :: j_pathFindingLayerInterface
    class(StringMaker), pointer :: jtemp4
    class(StringMaker), pointer :: jtemp5
    class(StringMaker), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp6 => StringMaker_jnew_0()
        jtemp5 => jtemp6%jm_append_1(j_pathFindingLayerInterface%jm_getName_0())
        jtemp4 => jtemp5%jm_append_1(this%f_commonStrings%f_END_RUNNABLE)
        call this%f_logUtil%jm_putF_3(jtemp4%jm_toString_0(), this, this%f_commonStrings%f_RUN)
  end subroutine
end module WaypointRunnableSelectedLogHelper_m

function WaypointRunnableSelectedLogHelper_jnew_0_jext() result(this)
  use WaypointRunnableSelectedLogHelper_m, only: JObject, WaypointRunnableSelectedLogHelper_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => WaypointRunnableSelectedLogHelper_jnew_0()
end function

