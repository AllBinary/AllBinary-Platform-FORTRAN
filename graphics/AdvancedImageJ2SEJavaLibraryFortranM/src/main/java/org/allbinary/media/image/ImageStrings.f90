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
! package org.allbinary.media.image
module ImageStrings_m
  use JR_m
  implicit none

  type, extends(JObject) :: ImageStrings
    character(len=:), allocatable :: f_PNG
    character(len=:), allocatable :: f_PNG_EXTENSION
  end type

  class(ImageStrings), pointer, save :: ImageStrings_jcell_instance => null()
  logical, save :: ImageStrings_jset_instance = .false.

contains

  function ImageStrings_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageStrings), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageStrings)
      jresult => object
    end select
  end function

  function ImageStrings_jstatic_instance() result(jresult)
    class(ImageStrings), pointer :: jresult
    if (.not. ImageStrings_jset_instance) then
      ImageStrings_jset_instance = .true.
      ImageStrings_jcell_instance => ImageStrings_jnew_0()
    end if
    jresult => ImageStrings_jcell_instance
  end function

  subroutine ImageStrings_jsetstatic_instance(jvalue)
    class(ImageStrings), target, optional :: jvalue
    ImageStrings_jset_instance = .true.
    if (present(jvalue)) then
      ImageStrings_jcell_instance => jvalue
    else
      ImageStrings_jcell_instance => null()
    end if
  end subroutine

  function ImageStrings_jnew_0() result(this)
    class(ImageStrings), pointer :: this
    allocate(this)
    this%jclass = 'ImageStrings'
    this%f_PNG = ''
    this%f_PNG_EXTENSION = ''
    this%f_PNG = 'PNG'
    this%f_PNG_EXTENSION = '.png'
  end function

  recursive function ImageStrings_jm_getInstance_0() result(jresult)
    class(ImageStrings), pointer :: jresult
        jresult => ImageStrings_jstatic_instance()
        return
  end function
end module ImageStrings_m

