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
! package org.allbinary.thread
module BaseImageLoadingProcessor_m
  use JR_m
  implicit none

  type, extends(JObject) :: BaseImageLoadingProcessor
  contains
    procedure :: jm_runTask_0 => BaseImageLoadingProcessor_jm_runTask_0
  end type

  class(BaseImageLoadingProcessor), pointer, save :: BaseImageLoadingProcessor_jcell_instance => null()
  logical, save :: BaseImageLoadingProcessor_jset_instance = .false.

contains

  function BaseImageLoadingProcessor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BaseImageLoadingProcessor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BaseImageLoadingProcessor)
      jresult => object
    end select
  end function

  function BaseImageLoadingProcessor_jstatic_instance() result(jresult)
    class(BaseImageLoadingProcessor), pointer :: jresult
    if (.not. BaseImageLoadingProcessor_jset_instance) then
      BaseImageLoadingProcessor_jset_instance = .true.
      BaseImageLoadingProcessor_jcell_instance => BaseImageLoadingProcessor_jnew_0()
    end if
    jresult => BaseImageLoadingProcessor_jcell_instance
  end function

  subroutine BaseImageLoadingProcessor_jsetstatic_instance(jvalue)
    class(BaseImageLoadingProcessor), target, optional :: jvalue
    BaseImageLoadingProcessor_jset_instance = .true.
    if (present(jvalue)) then
      BaseImageLoadingProcessor_jcell_instance => jvalue
    else
      BaseImageLoadingProcessor_jcell_instance => null()
    end if
  end subroutine

  function BaseImageLoadingProcessor_jnew_0() result(this)
    class(BaseImageLoadingProcessor), pointer :: this
    allocate(this)
    this%jclass = 'BaseImageLoadingProcessor'
  end function

  recursive function BaseImageLoadingProcessor_jm_getInstance_0() result(jresult)
    class(BaseImageLoadingProcessor), pointer :: jresult
        jresult => BaseImageLoadingProcessor_jstatic_instance()
        return
  end function

  recursive subroutine BaseImageLoadingProcessor_jm_runTask_0(this)
    class(BaseImageLoadingProcessor), target :: this
    continue
  end subroutine
end module BaseImageLoadingProcessor_m

