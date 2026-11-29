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
! package org.allbinary.media.image.cache
module BufferedImageFrameCacheable_m
  use JR_m
  use BufferedImage_m
  use StringMaker_m
  use CacheableInterface_m
  use Long_m
  implicit none

  type, extends(CacheableInterface) :: BufferedImageFrameCacheable
    integer(8) :: f_frame = 0_8
    class(BufferedImage), pointer :: f_bufferedImage => null()
  contains
    procedure :: jm_getKey_0 => BufferedImageFrameCacheable_jm_getKey_0
    procedure :: jm_getBufferedImage_0 => BufferedImageFrameCacheable_jm_getBufferedImage_0
    procedure :: jm_setBufferedImage_1 => BufferedImageFrameCacheable_jm_setBufferedImage_1
    procedure :: jm_getFrame_0 => BufferedImageFrameCacheable_jm_getFrame_0
    procedure :: jm_setFrame_1 => BufferedImageFrameCacheable_jm_setFrame_1
    procedure :: jm_toString_0 => BufferedImageFrameCacheable_jm_toString_0
  end type


contains

  function BufferedImageFrameCacheable_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BufferedImageFrameCacheable), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BufferedImageFrameCacheable)
      jresult => object
    end select
  end function

  recursive function BufferedImageFrameCacheable_jnew_2(j_bufferedImage, j_frame) result(this)
    class(BufferedImage), target, optional :: j_bufferedImage
    integer(8), value :: j_frame
    class(BufferedImageFrameCacheable), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'BufferedImageFrameCacheable'
    
    
        this%f_frame = j_frame
        call this%jm_setBufferedImage_1(j_bufferedImage)
  end function

  recursive function BufferedImageFrameCacheable_jm_getKey_0(this) result(jresult)
    class(BufferedImageFrameCacheable), target :: this
    class(JObject), pointer :: jresult
        jresult => this%f_frame
        return
  end function

  recursive function BufferedImageFrameCacheable_jm_getBufferedImage_0(this) result(jresult)
    class(BufferedImageFrameCacheable), target :: this
    class(BufferedImage), pointer :: jresult
        jresult => this%f_bufferedImage
        return
  end function

  recursive subroutine BufferedImageFrameCacheable_jm_setBufferedImage_1(this, j_bufferedImage)
    class(BufferedImageFrameCacheable), target :: this
    class(BufferedImage), target, optional :: j_bufferedImage
        this%f_bufferedImage => j_bufferedImage
  end subroutine

  recursive function BufferedImageFrameCacheable_jm_getFrame_0(this) result(jresult)
    class(BufferedImageFrameCacheable), target :: this
    integer(8) :: jresult
        jresult = this%f_frame
        return
  end function

  recursive subroutine BufferedImageFrameCacheable_jm_setFrame_1(this, j_frame)
    class(BufferedImageFrameCacheable), target :: this
    integer(8), value :: j_frame
        this%f_frame = j_frame
  end subroutine

  recursive function BufferedImageFrameCacheable_jm_toString_0(this) result(jresult)
    class(BufferedImageFrameCacheable), target :: this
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
end module BufferedImageFrameCacheable_m

