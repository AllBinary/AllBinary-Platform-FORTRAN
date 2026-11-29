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
! package org.allbinary.game.rts.technology
module SpeedTechnology_m
  use JR_m
  use RTSInterface_m
  use UnitTechnologySingletonFactory_m
  implicit none

  type, extends(RTSInterface) :: SpeedTechnology
    integer(4) :: f_level = 0
    integer(4) :: f_maxLevel = 0
  contains
    procedure :: jm_isCompleted_0 => SpeedTechnology_jm_isCompleted_0
    procedure :: jm_getPercentComplete_0 => SpeedTechnology_jm_getPercentComplete_0
    procedure :: jm_getLevel_0 => SpeedTechnology_jm_getLevel_0
    procedure :: jm_getMaxLevel_0 => SpeedTechnology_jm_getMaxLevel_0
    procedure :: jm_getCost_0 => SpeedTechnology_jm_getCost_0
    procedure :: jm_downgrade_0 => SpeedTechnology_jm_downgrade_0
    procedure :: jm_getDowngradeCost_0 => SpeedTechnology_jm_getDowngradeCost_0
    procedure :: jm_isDowngradeable_0 => SpeedTechnology_jm_isDowngradeable_0
    procedure :: jm_getUpgradeCost_0 => SpeedTechnology_jm_getUpgradeCost_0
    procedure :: jm_isUpgradeable_0 => SpeedTechnology_jm_isUpgradeable_0
    procedure :: jm_upgrade_0 => SpeedTechnology_jm_upgrade_0
    procedure :: jm_isSelfUpgradeable_0 => SpeedTechnology_jm_isSelfUpgradeable_0
  end type


contains

  function SpeedTechnology_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SpeedTechnology), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SpeedTechnology)
      jresult => object
    end select
  end function

  recursive function SpeedTechnology_jnew_1(j_maxLevel) result(this)
    integer(4), value :: j_maxLevel
    class(SpeedTechnology), pointer :: this
    allocate(this)
    this%jclass = 'SpeedTechnology'
    
    
        this%f_maxLevel = j_maxLevel
  end function

  recursive function SpeedTechnology_jm_isCompleted_0(this) result(jresult)
    class(SpeedTechnology), target :: this
    logical :: jresult
        jresult = .false.
        return
  end function

  recursive function SpeedTechnology_jm_getPercentComplete_0(this) result(jresult)
    class(SpeedTechnology), target :: this
    integer(4) :: jresult
        jresult = 0
        return
  end function

  recursive function SpeedTechnology_jm_getLevel_0(this) result(jresult)
    class(SpeedTechnology), target :: this
    integer(4) :: jresult
        jresult = this%f_level
        return
  end function

  recursive function SpeedTechnology_jm_getMaxLevel_0(this) result(jresult)
    class(SpeedTechnology), target :: this
    integer(4) :: jresult
        jresult = this%f_maxLevel
        return
  end function

  recursive function SpeedTechnology_jm_getCost_0(this) result(jresult)
    class(SpeedTechnology), target :: this
    integer(4) :: jresult
        jresult = 0
        return
  end function

  recursive subroutine SpeedTechnology_jm_downgrade_0(this)
    class(SpeedTechnology), target :: this
    continue
  end subroutine

  recursive function SpeedTechnology_jm_getDowngradeCost_0(this) result(jresult)
    class(SpeedTechnology), target :: this
    integer(4) :: jresult
        jresult = 0
        return
  end function

  recursive function SpeedTechnology_jm_isDowngradeable_0(this) result(jresult)
    class(SpeedTechnology), target :: this
    logical :: jresult
        jresult = .false.
        return
  end function

  recursive function SpeedTechnology_jm_getUpgradeCost_0(this) result(jresult)
    class(SpeedTechnology), target :: this
    integer(4) :: jresult
        jresult = (((this%jm_getLevel_0() * this%jm_getLevel_0())) * 1000)
        return
  end function

  recursive function SpeedTechnology_jm_isUpgradeable_0(this) result(jresult)
    class(SpeedTechnology), target :: this
    logical :: jresult
        if ((this%jm_getLevel_0() < this%jm_getMaxLevel_0())) then
            jresult = .true.
            return
        else
            jresult = .false.
            return
        end if
  end function

  recursive subroutine SpeedTechnology_jm_upgrade_0(this)
    class(SpeedTechnology), target :: this
    class(UnitTechnologySingletonFactory), pointer :: j_unitTechnologySingletonFactory
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_level = this%f_level + 1
        j_unitTechnologySingletonFactory => UnitTechnologySingletonFactory_jm_getInstance_0()
        call j_unitTechnologySingletonFactory%jm_setSpeed_1((j_unitTechnologySingletonFactory%jm_getSpeed_0() + ((this%jm_getLevel_0() * 100))))
  end subroutine

  recursive function SpeedTechnology_jm_isSelfUpgradeable_0(this) result(jresult)
    class(SpeedTechnology), target :: this
    logical :: jresult
        jresult = .false.
        return
  end function
end module SpeedTechnology_m

