! 
! AllBinary Open License Version 1 
! Copyright (c) 2025 AllBinary 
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
! package org.allbinary.graphics.opengles
module OpenGLVUtil_m
  use JR_m
  use OpenGLVUtilBase_m
  implicit none

  type, extends(OpenGLVUtilBase) :: OpenGLVUtil
  end type

  class(OpenGLVUtil), pointer, save :: OpenGLVUtil_jcell_instance => null()
  logical, save :: OpenGLVUtil_jset_instance = .false.

contains

  function OpenGLVUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OpenGLVUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OpenGLVUtil)
      jresult => object
    end select
  end function

  function OpenGLVUtil_jstatic_instance() result(jresult)
    class(OpenGLVUtil), pointer :: jresult
    if (.not. OpenGLVUtil_jset_instance) then
      OpenGLVUtil_jset_instance = .true.
      OpenGLVUtil_jcell_instance => OpenGLVUtil_jnew_0()
    end if
    jresult => OpenGLVUtil_jcell_instance
  end function

  subroutine OpenGLVUtil_jsetstatic_instance(jvalue)
    class(OpenGLVUtil), target, optional :: jvalue
    OpenGLVUtil_jset_instance = .true.
    if (present(jvalue)) then
      OpenGLVUtil_jcell_instance => jvalue
    else
      OpenGLVUtil_jcell_instance => null()
    end if
  end subroutine

  function OpenGLVUtil_jnew_0() result(this)
    class(OpenGLVUtil), pointer :: this
    allocate(this)
    this%jclass = 'OpenGLVUtil'
  end function

  recursive function OpenGLVUtil_jm_getInstance_0() result(jresult)
    class(OpenGLVUtil), pointer :: jresult
        jresult => OpenGLVUtil_jstatic_instance()
        return
  end function
end module OpenGLVUtil_m

function OpenGLVUtil_jnew_0_jext() result(this)
  use OpenGLVUtil_m, only: JObject, OpenGLVUtil_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => OpenGLVUtil_jnew_0()
end function

