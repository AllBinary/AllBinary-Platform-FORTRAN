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
module UnitTechnologySingletonFactory_m
  use JR_m
  implicit none

  type, extends(JObject) :: UnitTechnologySingletonFactory
    integer(4) :: f_damage = 0
    integer(4) :: f_health = 0
    integer(4) :: f_reload = 0
    integer(4) :: f_repair = 0
    integer(4) :: f_speed = 0
  contains
    procedure :: jm_init_0 => UnitTechnologySingletonFactory_jm_init_0
    procedure :: jm_getDamage_0 => UnitTechnologySingletonFactory_jm_getDamage_0
    procedure :: jm_setDamage_1 => UnitTechnologySingletonFactory_jm_setDamage_1
    procedure :: jm_getHealth_0 => UnitTechnologySingletonFactory_jm_getHealth_0
    procedure :: jm_setHealth_1 => UnitTechnologySingletonFactory_jm_setHealth_1
    procedure :: jm_getReload_0 => UnitTechnologySingletonFactory_jm_getReload_0
    procedure :: jm_setReload_1 => UnitTechnologySingletonFactory_jm_setReload_1
    procedure :: jm_getRepair_0 => UnitTechnologySingletonFactory_jm_getRepair_0
    procedure :: jm_setRepair_1 => UnitTechnologySingletonFactory_jm_setRepair_1
    procedure :: jm_getSpeed_0 => UnitTechnologySingletonFactory_jm_getSpeed_0
    procedure :: jm_setSpeed_1 => UnitTechnologySingletonFactory_jm_setSpeed_1
  end type

  class(UnitTechnologySingletonFactory), pointer, save :: UnitTechnologySingletonFactory_jcell_instance => null()
  logical, save :: UnitTechnologySingletonFactory_jset_instance = .false.

contains

  function UnitTechnologySingletonFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UnitTechnologySingletonFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UnitTechnologySingletonFactory)
      jresult => object
    end select
  end function

  function UnitTechnologySingletonFactory_jstatic_instance() result(jresult)
    class(UnitTechnologySingletonFactory), pointer :: jresult
    if (.not. UnitTechnologySingletonFactory_jset_instance) then
      UnitTechnologySingletonFactory_jset_instance = .true.
      UnitTechnologySingletonFactory_jcell_instance => UnitTechnologySingletonFactory_jnew_0()
    end if
    jresult => UnitTechnologySingletonFactory_jcell_instance
  end function

  subroutine UnitTechnologySingletonFactory_jsetstatic_instance(jvalue)
    class(UnitTechnologySingletonFactory), target, optional :: jvalue
    UnitTechnologySingletonFactory_jset_instance = .true.
    if (present(jvalue)) then
      UnitTechnologySingletonFactory_jcell_instance => jvalue
    else
      UnitTechnologySingletonFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function UnitTechnologySingletonFactory_jnew_0() result(this)
    class(UnitTechnologySingletonFactory), pointer :: this
    allocate(this)
    this%jclass = 'UnitTechnologySingletonFactory'
    
    
    
    
    
        continue
  end function

  recursive function UnitTechnologySingletonFactory_jm_getInstance_0() result(jresult)
    class(UnitTechnologySingletonFactory), pointer :: jresult
        jresult => UnitTechnologySingletonFactory_jstatic_instance()
        return
  end function

  recursive subroutine UnitTechnologySingletonFactory_jm_init_0(this)
    class(UnitTechnologySingletonFactory), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_setDamage_1(0)
        call this%jm_setHealth_1(0)
        call this%jm_setReload_1(0)
        call this%jm_setRepair_1(0)
        call this%jm_setSpeed_1(0)
  end subroutine

  recursive function UnitTechnologySingletonFactory_jm_getDamage_0(this) result(jresult)
    class(UnitTechnologySingletonFactory), target :: this
    integer(4) :: jresult
        jresult = this%f_damage
        return
  end function

  recursive subroutine UnitTechnologySingletonFactory_jm_setDamage_1(this, j_damage)
    class(UnitTechnologySingletonFactory), target :: this
    integer(4), value :: j_damage
        this%f_damage = j_damage
  end subroutine

  recursive function UnitTechnologySingletonFactory_jm_getHealth_0(this) result(jresult)
    class(UnitTechnologySingletonFactory), target :: this
    integer(4) :: jresult
        jresult = this%f_health
        return
  end function

  recursive subroutine UnitTechnologySingletonFactory_jm_setHealth_1(this, j_health)
    class(UnitTechnologySingletonFactory), target :: this
    integer(4), value :: j_health
        this%f_health = j_health
  end subroutine

  recursive function UnitTechnologySingletonFactory_jm_getReload_0(this) result(jresult)
    class(UnitTechnologySingletonFactory), target :: this
    integer(4) :: jresult
        jresult = this%f_reload
        return
  end function

  recursive subroutine UnitTechnologySingletonFactory_jm_setReload_1(this, j_reload)
    class(UnitTechnologySingletonFactory), target :: this
    integer(4), value :: j_reload
        this%f_reload = j_reload
  end subroutine

  recursive function UnitTechnologySingletonFactory_jm_getRepair_0(this) result(jresult)
    class(UnitTechnologySingletonFactory), target :: this
    integer(4) :: jresult
        jresult = this%f_repair
        return
  end function

  recursive subroutine UnitTechnologySingletonFactory_jm_setRepair_1(this, j_repair)
    class(UnitTechnologySingletonFactory), target :: this
    integer(4), value :: j_repair
        this%f_repair = j_repair
  end subroutine

  recursive function UnitTechnologySingletonFactory_jm_getSpeed_0(this) result(jresult)
    class(UnitTechnologySingletonFactory), target :: this
    integer(4) :: jresult
        jresult = this%f_speed
        return
  end function

  recursive subroutine UnitTechnologySingletonFactory_jm_setSpeed_1(this, j_speed)
    class(UnitTechnologySingletonFactory), target :: this
    integer(4), value :: j_speed
        this%f_speed = j_speed
  end subroutine
end module UnitTechnologySingletonFactory_m

