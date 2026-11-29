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
! package dynamic
module NativeLibraryHelper_m
  use JR_m
  use System_m
  implicit none

  type, extends(JObject) :: NativeLibraryHelper
    character(len=:), allocatable :: f_library
  contains
    procedure :: jm_load_0 => NativeLibraryHelper_jm_load_0
  end type


contains

  function NativeLibraryHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NativeLibraryHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NativeLibraryHelper)
      jresult => object
    end select
  end function

  recursive function NativeLibraryHelper_jnew_1(j_library) result(this)
    character(len=*), intent(in) :: j_library
    class(NativeLibraryHelper), pointer :: this
    allocate(this)
    this%jclass = 'NativeLibraryHelper'
    this%f_library = ''
    
        this%f_library = j_library
  end function

  recursive subroutine NativeLibraryHelper_jm_load_0(this)
    class(NativeLibraryHelper), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call System_jm_loadLibrary_1(this%f_library)
  end subroutine
end module NativeLibraryHelper_m

