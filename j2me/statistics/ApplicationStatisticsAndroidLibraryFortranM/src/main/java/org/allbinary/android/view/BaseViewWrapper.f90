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
! package org.allbinary.android.view
module BaseViewWrapper_m
  use JR_m
  implicit none

  type, extends(JObject) :: BaseViewWrapper
  contains
    procedure :: jm_invalidate_0 => BaseViewWrapper_jm_invalidate_0
    procedure :: jm_postInvalidate_0 => BaseViewWrapper_jm_postInvalidate_0
  end type

  class(BaseViewWrapper), pointer, save :: BaseViewWrapper_jcell_NULL_VIEW_WRAPPER => null()
  logical, save :: BaseViewWrapper_jset_NULL_VIEW_WRAPPER = .false.

contains

  function BaseViewWrapper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BaseViewWrapper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BaseViewWrapper)
      jresult => object
    end select
  end function

  function BaseViewWrapper_jstatic_NULL_VIEW_WRAPPER() result(jresult)
    class(BaseViewWrapper), pointer :: jresult
    if (.not. BaseViewWrapper_jset_NULL_VIEW_WRAPPER) then
      BaseViewWrapper_jset_NULL_VIEW_WRAPPER = .true.
      BaseViewWrapper_jcell_NULL_VIEW_WRAPPER => BaseViewWrapper_jnew_0()
    end if
    jresult => BaseViewWrapper_jcell_NULL_VIEW_WRAPPER
  end function

  subroutine BaseViewWrapper_jsetstatic_NULL_VIEW_WRAPPER(jvalue)
    class(BaseViewWrapper), target, optional :: jvalue
    BaseViewWrapper_jset_NULL_VIEW_WRAPPER = .true.
    if (present(jvalue)) then
      BaseViewWrapper_jcell_NULL_VIEW_WRAPPER => jvalue
    else
      BaseViewWrapper_jcell_NULL_VIEW_WRAPPER => null()
    end if
  end subroutine

  function BaseViewWrapper_jnew_0() result(this)
    class(BaseViewWrapper), pointer :: this
    allocate(this)
    this%jclass = 'BaseViewWrapper'
  end function

  recursive subroutine BaseViewWrapper_jm_invalidate_0(this)
    class(BaseViewWrapper), target :: this
    continue
  end subroutine

  recursive subroutine BaseViewWrapper_jm_postInvalidate_0(this)
    class(BaseViewWrapper), target :: this
    continue
  end subroutine
end module BaseViewWrapper_m

