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
! package org.allbinary.media.image.comparison
module ImageComparisonResultFrameCacheable_m
  use JR_m
  use StringMaker_m
  use CacheableInterface_m
  use Long_m
  use ImageComparisonResult_m
  implicit none

  type, extends(CacheableInterface) :: ImageComparisonResultFrameCacheable
    integer(8) :: f_frame = 0_8
    class(ImageComparisonResult), pointer :: f_imageComparisonResult => null()
  contains
    procedure :: jm_getKey_0 => ImageComparisonResultFrameCacheable_jm_getKey_0
    procedure :: jm_getFrame_0 => ImageComparisonResultFrameCacheable_jm_getFrame_0
    procedure :: jm_setFrame_1 => ImageComparisonResultFrameCacheable_jm_setFrame_1
    procedure :: jm_getImageComparisonResult_0 => ImageComparisonResultFrameCacheable_jm_getImageCompari_2d0478e9
    procedure :: jm_setImageComparisonResult_1 => ImageComparisonResultFrameCacheable_jm_setImageCompari_43345e5e
    procedure :: jm_toString_0 => ImageComparisonResultFrameCacheable_jm_toString_0
  end type


contains

  function ImageComparisonResultFrameCacheable_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageComparisonResultFrameCacheable), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageComparisonResultFrameCacheable)
      jresult => object
    end select
  end function

  recursive function ImageComparisonResultFrameCacheable_jnew_2(j_imageComparisonResult, j_frame) result(this)
    class(ImageComparisonResult), target, optional :: j_imageComparisonResult
    integer(8), value :: j_frame
    class(ImageComparisonResultFrameCacheable), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'ImageComparisonResultFrameCacheable'
    
    
        call this%jm_setImageComparisonResult_1(j_imageComparisonResult)
        this%f_frame = j_frame
  end function

  recursive function ImageComparisonResultFrameCacheable_jm_getKey_0(this) result(jresult)
    class(ImageComparisonResultFrameCacheable), target :: this
    class(JObject), pointer :: jresult
        jresult => this%f_frame
        return
  end function

  recursive function ImageComparisonResultFrameCacheable_jm_getFrame_0(this) result(jresult)
    class(ImageComparisonResultFrameCacheable), target :: this
    integer(8) :: jresult
        jresult = this%f_frame
        return
  end function

  recursive subroutine ImageComparisonResultFrameCacheable_jm_setFrame_1(this, j_frame)
    class(ImageComparisonResultFrameCacheable), target :: this
    integer(8), value :: j_frame
        this%f_frame = j_frame
  end subroutine

  recursive function ImageComparisonResultFrameCacheable_jm_getImageCompari_2d0478e9(this) result(jresult)
    class(ImageComparisonResultFrameCacheable), target :: this
    class(ImageComparisonResult), pointer :: jresult
        jresult => this%f_imageComparisonResult
        return
  end function

  recursive subroutine ImageComparisonResultFrameCacheable_jm_setImageCompari_43345e5e(this, j_imageComparisonResult)
    class(ImageComparisonResultFrameCacheable), target :: this
    class(ImageComparisonResult), target, optional :: j_imageComparisonResult
        this%f_imageComparisonResult => j_imageComparisonResult
  end subroutine

  recursive function ImageComparisonResultFrameCacheable_jm_toString_0(this) result(jresult)
    class(ImageComparisonResultFrameCacheable), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jtemp1 = JR_className(this)
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp1)
        jdiscardRef => j_stringBuffer%jm_append_1(' Frame: ')
        jdiscardRef => j_stringBuffer%jm_appendlong_1(this%jm_getFrame_0())
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function
end module ImageComparisonResultFrameCacheable_m

