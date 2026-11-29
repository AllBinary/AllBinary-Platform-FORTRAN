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
! package org.allbinary.input.automation
module ImageOutputData_m
  use JR_m
  use FilePathData_m
  use StringMaker_m
  use System_m
  implicit none

  type, extends(JObject) :: ImageOutputData
  end type

  character(len=:), allocatable, save :: ImageOutputData_jcell_SAVE_PATH
  logical, save :: ImageOutputData_jset_SAVE_PATH = .false.

contains

  function ImageOutputData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageOutputData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageOutputData)
      jresult => object
    end select
  end function

  function ImageOutputData_jstatic_SAVE_PATH() result(jresult)
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: jtemp1
    class(StringMaker), pointer :: jtemp2
    class(StringMaker), pointer :: jtemp3
    class(StringMaker), pointer :: jtemp4
    class(StringMaker), pointer :: jtemp5
    class(FilePathData), pointer :: jtemp6
    class(FilePathData), pointer :: jtemp7
    if (.not. ImageOutputData_jset_SAVE_PATH) then
      ImageOutputData_jset_SAVE_PATH = .true.
      jtemp6 => FilePathData_jm_getInstance_0()
    jtemp5 => StringMaker_jnew_0()
    jtemp4 => jtemp5%jm_append_1(System_jm_getProperty_1('user.dir'))
    jtemp7 => FilePathData_jm_getInstance_0()
    jtemp3 => jtemp4%jm_appendchar_1(jtemp6%f_SEPARATORCHAR)
    jtemp2 => jtemp3%jm_append_1('saves')
    jtemp1 => jtemp2%jm_appendchar_1(jtemp7%f_SEPARATORCHAR)
    ImageOutputData_jcell_SAVE_PATH = jtemp1%jm_toString_0()
    end if
    jresult = ImageOutputData_jcell_SAVE_PATH
  end function

  subroutine ImageOutputData_jsetstatic_SAVE_PATH(jvalue)
    character(len=*), intent(in) :: jvalue
    ImageOutputData_jset_SAVE_PATH = .true.
    ImageOutputData_jcell_SAVE_PATH = jvalue
  end subroutine

  recursive function ImageOutputData_jnew_0() result(this)
    class(ImageOutputData), pointer :: this
    allocate(this)
    this%jclass = 'ImageOutputData'
        continue
  end function
end module ImageOutputData_m

