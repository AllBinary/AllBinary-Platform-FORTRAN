! 
! AllBinary Open License Version 1 
! Copyright (c) 2026 AllBinary 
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
! package org.allbinary.logic.communication.log
module ExceptionFactory_m
  use JR_m
  implicit none

  type, extends(JObject) :: ExceptionFactory
  end type


contains

  function ExceptionFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ExceptionFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ExceptionFactory)
      jresult => object
    end select
  end function

  function ExceptionFactory_jnew_0() result(this)
    class(ExceptionFactory), pointer :: this
    allocate(this)
    this%jclass = 'ExceptionFactory'
  end function

  recursive function ExceptionFactory_jm_createThrowable_1(j_message) result(jresult)
    character(len=*), intent(in) :: j_message
    class(JObject), pointer :: jresult
        jresult => JR_newJObject('Throwable')
        return
  end function
end module ExceptionFactory_m

