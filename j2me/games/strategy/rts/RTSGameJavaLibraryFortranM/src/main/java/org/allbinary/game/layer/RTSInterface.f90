! 
! AllBinary Open License Version 1 
! Copyright (c) 2003 AllBinary 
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
! package org.allbinary.game.layer
module RTSInterface_m
  use JR_m
  implicit none

  type, extends(JObject) :: RTSInterface
  contains
    procedure :: jm_isSelfUpgradeable_0 => RTSInterface_jm_isSelfUpgradeable_0
    procedure :: jm_isCompleted_0 => RTSInterface_jm_isCompleted_0
    procedure :: jm_getPercentComplete_0 => RTSInterface_jm_getPercentComplete_0
    procedure :: jm_getLevel_0 => RTSInterface_jm_getLevel_0
    procedure :: jm_getMaxLevel_0 => RTSInterface_jm_getMaxLevel_0
    procedure :: jm_getCost_0 => RTSInterface_jm_getCost_0
    procedure :: jm_downgrade_0 => RTSInterface_jm_downgrade_0
    procedure :: jm_getDowngradeCost_0 => RTSInterface_jm_getDowngradeCost_0
    procedure :: jm_isDowngradeable_0 => RTSInterface_jm_isDowngradeable_0
    procedure :: jm_getUpgradeCost_0 => RTSInterface_jm_getUpgradeCost_0
    procedure :: jm_isUpgradeable_0 => RTSInterface_jm_isUpgradeable_0
    procedure :: jm_upgrade_0 => RTSInterface_jm_upgrade_0
  end type


contains

  function RTSInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RTSInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RTSInterface)
      jresult => object
    end select
  end function

  function RTSInterface_jnew_0() result(this)
    class(RTSInterface), pointer :: this
    allocate(this)
    this%jclass = 'RTSInterface'
  end function

  recursive function RTSInterface_jm_isSelfUpgradeable_0(this) result(jresult)
    class(RTSInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: RTSInterface.isSelfUpgradeable'
  end function

  recursive function RTSInterface_jm_isCompleted_0(this) result(jresult)
    class(RTSInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: RTSInterface.isCompleted'
  end function

  recursive function RTSInterface_jm_getPercentComplete_0(this) result(jresult)
    class(RTSInterface), target :: this
    integer(4) :: jresult
    error stop 'AbstractMethodError: RTSInterface.getPercentComplete'
  end function

  recursive function RTSInterface_jm_getLevel_0(this) result(jresult)
    class(RTSInterface), target :: this
    integer(4) :: jresult
    error stop 'AbstractMethodError: RTSInterface.getLevel'
  end function

  recursive function RTSInterface_jm_getMaxLevel_0(this) result(jresult)
    class(RTSInterface), target :: this
    integer(4) :: jresult
    error stop 'AbstractMethodError: RTSInterface.getMaxLevel'
  end function

  recursive function RTSInterface_jm_getCost_0(this) result(jresult)
    class(RTSInterface), target :: this
    integer(4) :: jresult
    error stop 'AbstractMethodError: RTSInterface.getCost'
  end function

  recursive subroutine RTSInterface_jm_downgrade_0(this)
    class(RTSInterface), target :: this
    error stop 'AbstractMethodError: RTSInterface.downgrade'
  end subroutine

  recursive function RTSInterface_jm_getDowngradeCost_0(this) result(jresult)
    class(RTSInterface), target :: this
    integer(4) :: jresult
    error stop 'AbstractMethodError: RTSInterface.getDowngradeCost'
  end function

  recursive function RTSInterface_jm_isDowngradeable_0(this) result(jresult)
    class(RTSInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: RTSInterface.isDowngradeable'
  end function

  recursive function RTSInterface_jm_getUpgradeCost_0(this) result(jresult)
    class(RTSInterface), target :: this
    integer(4) :: jresult
    error stop 'AbstractMethodError: RTSInterface.getUpgradeCost'
  end function

  recursive function RTSInterface_jm_isUpgradeable_0(this) result(jresult)
    class(RTSInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: RTSInterface.isUpgradeable'
  end function

  recursive subroutine RTSInterface_jm_upgrade_0(this)
    class(RTSInterface), target :: this
    error stop 'AbstractMethodError: RTSInterface.upgrade'
  end subroutine
end module RTSInterface_m

