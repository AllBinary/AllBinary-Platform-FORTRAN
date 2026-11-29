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
! package org.allbinary.animation.image
module ScaleBaseProcessor_m
  use JR_m
  use Image_m
  implicit none

  type, extends(JObject) :: ScaleBaseProcessor
  contains
    procedure :: jm_update_8 => ScaleBaseProcessor_jm_update_8
  end type

  class(ScaleBaseProcessor), pointer, save :: ScaleBaseProcessor_jcell_instance => null()
  logical, save :: ScaleBaseProcessor_jset_instance = .false.

contains

  function ScaleBaseProcessor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ScaleBaseProcessor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ScaleBaseProcessor)
      jresult => object
    end select
  end function

  function ScaleBaseProcessor_jstatic_instance() result(jresult)
    class(ScaleBaseProcessor), pointer :: jresult
    if (.not. ScaleBaseProcessor_jset_instance) then
      ScaleBaseProcessor_jset_instance = .true.
      ScaleBaseProcessor_jcell_instance => ScaleBaseProcessor_jnew_0()
    end if
    jresult => ScaleBaseProcessor_jcell_instance
  end function

  subroutine ScaleBaseProcessor_jsetstatic_instance(jvalue)
    class(ScaleBaseProcessor), target, optional :: jvalue
    ScaleBaseProcessor_jset_instance = .true.
    if (present(jvalue)) then
      ScaleBaseProcessor_jcell_instance => jvalue
    else
      ScaleBaseProcessor_jcell_instance => null()
    end if
  end subroutine

  function ScaleBaseProcessor_jnew_0() result(this)
    class(ScaleBaseProcessor), pointer :: this
    allocate(this)
    this%jclass = 'ScaleBaseProcessor'
  end function

  recursive function ScaleBaseProcessor_jm_getInstance_0() result(jresult)
    class(ScaleBaseProcessor), pointer :: jresult
        jresult => ScaleBaseProcessor_jstatic_instance()
        return
  end function

  recursive subroutine ScaleBaseProcessor_jm_update_8(this, j_originalImage, j_originalImageArray, j_imageToShowArray, j_index, j_scaleX, j_scaleY, j_maxScaleX, j_maxScaleY)
    class(ScaleBaseProcessor), target :: this
    class(Image), target, optional :: j_originalImage
    type(JRef) :: j_originalImageArray(:)
    type(JRef) :: j_imageToShowArray(:)
    integer(4), value :: j_index
    real(4), value :: j_scaleX
    real(4), value :: j_scaleY
    real(4), value :: j_maxScaleX
    real(4), value :: j_maxScaleY
    continue
  end subroutine
end module ScaleBaseProcessor_m

