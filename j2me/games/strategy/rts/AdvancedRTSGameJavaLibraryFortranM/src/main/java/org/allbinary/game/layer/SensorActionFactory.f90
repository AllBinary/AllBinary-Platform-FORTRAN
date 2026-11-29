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
! package org.allbinary.game.layer
module SensorActionFactory_m
  use JR_m
  use SensorAction_m
  implicit none

  type, extends(JObject) :: SensorActionFactory
    class(SensorAction), pointer :: f_ATTACK => null()
    class(SensorAction), pointer :: f_EVADE => null()
  end type

  class(SensorActionFactory), pointer, save :: SensorActionFactory_jcell_instance => null()
  logical, save :: SensorActionFactory_jset_instance = .false.

contains

  function SensorActionFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SensorActionFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SensorActionFactory)
      jresult => object
    end select
  end function

  function SensorActionFactory_jstatic_instance() result(jresult)
    class(SensorActionFactory), pointer :: jresult
    if (.not. SensorActionFactory_jset_instance) then
      SensorActionFactory_jset_instance = .true.
      SensorActionFactory_jcell_instance => SensorActionFactory_jnew_0()
    end if
    jresult => SensorActionFactory_jcell_instance
  end function

  subroutine SensorActionFactory_jsetstatic_instance(jvalue)
    class(SensorActionFactory), target, optional :: jvalue
    SensorActionFactory_jset_instance = .true.
    if (present(jvalue)) then
      SensorActionFactory_jcell_instance => jvalue
    else
      SensorActionFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function SensorActionFactory_jnew_0() result(this)
    class(SensorActionFactory), pointer :: this
    allocate(this)
    this%jclass = 'SensorActionFactory'
    this%f_ATTACK => SensorAction_jnew_1('Attack')
    this%f_EVADE => SensorAction_jnew_1('Evade')
        continue
  end function

  recursive function SensorActionFactory_jm_getInstance_0() result(jresult)
    class(SensorActionFactory), pointer :: jresult
        jresult => SensorActionFactory_jstatic_instance()
        return
  end function
end module SensorActionFactory_m

