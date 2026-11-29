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
module ScaleProcessor_m
  use JR_m
  use Image_m
  use LogUtil_m
  use ImageScaleUtil_m
  use CommonStrings_m
  use ScaleBaseProcessor_m
  implicit none

  type, extends(ScaleBaseProcessor) :: ScaleProcessor
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(ImageScaleUtil), pointer :: f_imageScaleUtil => null()
  contains
    procedure :: jm_update_8 => ScaleProcessor_jm_update_8
  end type

  class(ScaleProcessor), pointer, save :: ScaleProcessor_jcell_instanceC => null()
  logical, save :: ScaleProcessor_jset_instanceC = .false.

contains

  function ScaleProcessor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ScaleProcessor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ScaleProcessor)
      jresult => object
    end select
  end function

  function ScaleProcessor_jstatic_instanceC() result(jresult)
    class(ScaleProcessor), pointer :: jresult
    if (.not. ScaleProcessor_jset_instanceC) then
      ScaleProcessor_jset_instanceC = .true.
      ScaleProcessor_jcell_instanceC => ScaleProcessor_jnew_0()
    end if
    jresult => ScaleProcessor_jcell_instanceC
  end function

  subroutine ScaleProcessor_jsetstatic_instanceC(jvalue)
    class(ScaleProcessor), target, optional :: jvalue
    ScaleProcessor_jset_instanceC = .true.
    if (present(jvalue)) then
      ScaleProcessor_jcell_instanceC => jvalue
    else
      ScaleProcessor_jcell_instanceC => null()
    end if
  end subroutine

  function ScaleProcessor_jnew_0() result(this)
    class(ScaleProcessor), pointer :: this
    allocate(this)
    this%jclass = 'ScaleProcessor'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_imageScaleUtil => ImageScaleUtil_jm_getInstance_0()
  end function

  recursive function ScaleProcessor_jm_getInstance_0() result(jresult)
    class(ScaleBaseProcessor), pointer :: jresult
        jresult => ScaleProcessor_jstatic_instanceC()
        return
  end function

  recursive subroutine ScaleProcessor_jm_update_8(this, j_originalImage, j_originalImageArray, j_imageToShowArray, j_index, j_scaleX, j_scaleY, j_maxScaleX, j_maxScaleY)
    class(ScaleProcessor), target :: this
    class(Image), target, optional :: j_originalImage
    type(JRef) :: j_originalImageArray(:)
    type(JRef) :: j_imageToShowArray(:)
    integer(4), value :: j_index
    real(4), value :: j_scaleX
    real(4), value :: j_scaleY
    real(4), value :: j_maxScaleX
    real(4), value :: j_maxScaleY
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_imageScaleUtil%jm_scale2_8(j_originalImage, j_originalImageArray, j_imageToShowArray, j_index, j_scaleX, j_scaleY, j_maxScaleX, j_maxScaleY)
  end subroutine
end module ScaleProcessor_m

function ScaleProcessor_jnew_0_jext() result(this)
  use ScaleProcessor_m, only: JObject, ScaleProcessor_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => ScaleProcessor_jnew_0()
end function

