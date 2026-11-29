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
module ViewWrapper_m
  use JR_m
  use View_m
  use BaseViewWrapper_m
  implicit none

  type, extends(BaseViewWrapper) :: ViewWrapper
    class(View), pointer :: f_view => null()
  contains
    procedure :: jm_invalidate_0 => ViewWrapper_jm_invalidate_0
    procedure :: jm_postInvalidate_0 => ViewWrapper_jm_postInvalidate_0
  end type


contains

  function ViewWrapper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ViewWrapper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ViewWrapper)
      jresult => object
    end select
  end function

  recursive function ViewWrapper_jnew_1(j_view) result(this)
    class(View), target, optional :: j_view
    class(ViewWrapper), pointer :: this
    allocate(this)
    this%jclass = 'ViewWrapper'
    
        this%f_view => j_view
  end function

  recursive subroutine ViewWrapper_jm_invalidate_0(this)
    class(ViewWrapper), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_view%jm_invalidate_0()
  end subroutine

  recursive subroutine ViewWrapper_jm_postInvalidate_0(this)
    class(ViewWrapper), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_view%jm_postInvalidate_0()
  end subroutine
end module ViewWrapper_m

