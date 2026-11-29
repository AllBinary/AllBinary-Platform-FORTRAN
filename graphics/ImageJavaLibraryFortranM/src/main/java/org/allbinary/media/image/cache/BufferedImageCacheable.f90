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
module BufferedImageCacheable_m
  use JR_m
  use BufferedImage_m
  use StringMaker_m
  use CacheableInterface_m
  use BufferedImageInfo_m
  use Any_m
  implicit none

  type, extends(CacheableInterface) :: BufferedImageCacheable
    class(BufferedImageInfo), pointer :: f_key => null()
    class(BufferedImage), pointer :: f_bufferedImage => null()
  contains
    procedure :: jm_getKey_0 => BufferedImageCacheable_jm_getKey_0
    procedure :: jm_getBufferedImage_0 => BufferedImageCacheable_jm_getBufferedImage_0
    procedure :: jm_setBufferedImage_1 => BufferedImageCacheable_jm_setBufferedImage_1
    procedure :: jm_toString_0 => BufferedImageCacheable_jm_toString_0
  end type


contains

  function BufferedImageCacheable_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BufferedImageCacheable), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BufferedImageCacheable)
      jresult => object
    end select
  end function

  recursive function BufferedImageCacheable_jnew_1(j_key) result(this)
    class(BufferedImageInfo), target, optional :: j_key
    class(BufferedImageCacheable), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'BufferedImageCacheable'
    
    
        this%f_key => j_key
        call this%jm_setBufferedImage_1(BufferedImage_jnew_3(j_key%jm_getWidth_0(), j_key%jm_getHeight_0(), j_key%jm_getType_0()))
  end function

  recursive function BufferedImageCacheable_jm_getKey_0(this) result(jresult)
    class(BufferedImageCacheable), target :: this
    class(JObject), pointer :: jresult
        jresult => this%f_key
        return
  end function

  recursive function BufferedImageCacheable_jm_getBufferedImage_0(this) result(jresult)
    class(BufferedImageCacheable), target :: this
    class(BufferedImage), pointer :: jresult
        jresult => this%f_bufferedImage
        return
  end function

  recursive subroutine BufferedImageCacheable_jm_setBufferedImage_1(this, j_bufferedImage)
    class(BufferedImageCacheable), target :: this
    class(BufferedImage), target, optional :: j_bufferedImage
        this%f_bufferedImage => j_bufferedImage
  end subroutine

  recursive function BufferedImageCacheable_jm_toString_0(this) result(jresult)
    class(BufferedImageCacheable), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: jtemp1
    class(JObject), pointer :: jtemp2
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
        jdiscardRef => j_stringBuffer%jm_append_1(' ')
        jtemp2 => this%jm_getKey_0()
        jdiscardRef => j_stringBuffer%jm_append_1(JR_toString(jtemp2))
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function
end module BufferedImageCacheable_m

