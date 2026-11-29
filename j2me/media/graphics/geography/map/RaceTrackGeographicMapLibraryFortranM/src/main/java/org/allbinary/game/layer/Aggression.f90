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
! package org.allbinary.game.layer
module Aggression_m
  use JR_m
  use SmallIntegerSingletonFactory_m
  use Integer_m
  implicit none

  type, extends(JObject) :: Aggression
    integer(4) :: f_ram = 0
    integer(4) :: f_projectile = 0
    integer(4) :: f_drops = 0
  contains
    procedure :: jm_getRam_0 => Aggression_jm_getRam_0
    procedure :: jm_setRam_1 => Aggression_jm_setRam_1
    procedure :: jm_getProjectile_0 => Aggression_jm_getProjectile_0
    procedure :: jm_setProjectile_1 => Aggression_jm_setProjectile_1
    procedure :: jm_getDrops_0 => Aggression_jm_getDrops_0
    procedure :: jm_setDrops_1 => Aggression_jm_setDrops_1
  end type


contains

  function Aggression_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(Aggression), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (Aggression)
      jresult => object
    end select
  end function

  recursive function Aggression_jnew_3(j_ram, j_projectile, j_drops) result(this)
    integer(4), value :: j_ram
    integer(4), value :: j_projectile
    integer(4), value :: j_drops
    class(Aggression), pointer :: this
    class(SmallIntegerSingletonFactory), pointer :: jtemp1
    class(SmallIntegerSingletonFactory), pointer :: jtemp2
    class(SmallIntegerSingletonFactory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'Aggression'
    jtemp1 => SmallIntegerSingletonFactory_jm_getInstance_0()
    this%f_ram = jtemp1%jm_getAt_1(0)
    jtemp2 => SmallIntegerSingletonFactory_jm_getInstance_0()
    this%f_projectile = jtemp2%jm_getAt_1(0)
    jtemp3 => SmallIntegerSingletonFactory_jm_getInstance_0()
    this%f_drops = jtemp3%jm_getAt_1(0)
        call this%jm_setRam_1(j_ram)
        call this%jm_setProjectile_1(j_projectile)
        call this%jm_setDrops_1(j_drops)
  end function

  recursive function Aggression_jm_getRam_0(this) result(jresult)
    class(Aggression), target :: this
    integer(4) :: jresult
        jresult = this%f_ram
        return
  end function

  recursive subroutine Aggression_jm_setRam_1(this, j_ram)
    class(Aggression), target :: this
    integer(4), value :: j_ram
        this%f_ram = j_ram
  end subroutine

  recursive function Aggression_jm_getProjectile_0(this) result(jresult)
    class(Aggression), target :: this
    integer(4) :: jresult
        jresult = this%f_projectile
        return
  end function

  recursive subroutine Aggression_jm_setProjectile_1(this, j_projectile)
    class(Aggression), target :: this
    integer(4), value :: j_projectile
        this%f_projectile = j_projectile
  end subroutine

  recursive function Aggression_jm_getDrops_0(this) result(jresult)
    class(Aggression), target :: this
    integer(4) :: jresult
        jresult = this%f_drops
        return
  end function

  recursive subroutine Aggression_jm_setDrops_1(this, j_drops)
    class(Aggression), target :: this
    integer(4), value :: j_drops
        this%f_drops = j_drops
  end subroutine
end module Aggression_m

