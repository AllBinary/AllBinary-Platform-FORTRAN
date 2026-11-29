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
! package org.allbinary.game.input.form
module NullRTSFormInputFactory_m
  use JR_m
  use BasicGroupFactory_m
  use RTSFormInput_m
  implicit none

  type, extends(JObject) :: NullRTSFormInputFactory
  end type

  class(RTSFormInput), pointer, save :: NullRTSFormInputFactory_jcell_SINGLETON => null()
  logical, save :: NullRTSFormInputFactory_jset_SINGLETON = .false.

contains

  function NullRTSFormInputFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NullRTSFormInputFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NullRTSFormInputFactory)
      jresult => object
    end select
  end function

  function NullRTSFormInputFactory_jstatic_SINGLETON() result(jresult)
    class(RTSFormInput), pointer :: jresult
    class(BasicGroupFactory), pointer :: jtemp1
    if (.not. NullRTSFormInputFactory_jset_SINGLETON) then
      NullRTSFormInputFactory_jset_SINGLETON = .true.
      jtemp1 => BasicGroupFactory_jm_getInstance_0()
    NullRTSFormInputFactory_jcell_SINGLETON => RTSFormInput_jnew_1(jtemp1%f_NONE_ARRAY)
    end if
    jresult => NullRTSFormInputFactory_jcell_SINGLETON
  end function

  subroutine NullRTSFormInputFactory_jsetstatic_SINGLETON(jvalue)
    class(RTSFormInput), target, optional :: jvalue
    NullRTSFormInputFactory_jset_SINGLETON = .true.
    if (present(jvalue)) then
      NullRTSFormInputFactory_jcell_SINGLETON => jvalue
    else
      NullRTSFormInputFactory_jcell_SINGLETON => null()
    end if
  end subroutine

  function NullRTSFormInputFactory_jnew_0() result(this)
    class(NullRTSFormInputFactory), pointer :: this
    allocate(this)
    this%jclass = 'NullRTSFormInputFactory'
  end function

  recursive function NullRTSFormInputFactory_jm_getInstance_0() result(jresult)
    class(RTSFormInput), pointer :: jresult
        jresult => NullRTSFormInputFactory_jstatic_SINGLETON()
        return
  end function
end module NullRTSFormInputFactory_m

