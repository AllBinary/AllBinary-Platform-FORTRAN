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
! package org.allbinary.media.image.io
module IIOImageCacheable_m
  use JR_m
  use BufferedImage_m
  use StringMaker_m
  use CacheableInterface_m
  implicit none

  type, extends(CacheableInterface) :: IIOImageCacheable
    character(len=:), allocatable :: f_key
    class(IIOImage), pointer :: f_iioImage => null()
  contains
    procedure :: jm_getKey_0 => IIOImageCacheable_jm_getKey_0
    procedure :: jm_setBufferedImage_1 => IIOImageCacheable_jm_setBufferedImage_1
    procedure :: jm_getIioImage_0 => IIOImageCacheable_jm_getIioImage_0
    procedure :: jm_setIioImage_1 => IIOImageCacheable_jm_setIioImage_1
    procedure :: jm_toString_0 => IIOImageCacheable_jm_toString_0
  end type


contains

  function IIOImageCacheable_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(IIOImageCacheable), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (IIOImageCacheable)
      jresult => object
    end select
  end function

  recursive function IIOImageCacheable_jnew_1(j_key) result(this)
    character(len=*), intent(in) :: j_key
    class(IIOImageCacheable), pointer :: this
    allocate(this)
    this%jclass = 'IIOImageCacheable'
    this%f_key = ''
    
    
        this%f_key = j_key
  end function

  recursive function IIOImageCacheable_jm_getKey_0(this) result(jresult)
    class(IIOImageCacheable), target :: this
    class(JObject), pointer :: jresult
        jresult => JR_boxString(this%f_key)
        return
  end function

  recursive subroutine IIOImageCacheable_jm_setBufferedImage_1(this, j_bufferedImage)
    class(IIOImageCacheable), target :: this
    class(BufferedImage), target, optional :: j_bufferedImage
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_setIioImage_1(IIOImage_jnew_3(j_bufferedImage, null(), null()))
  end subroutine

  recursive function IIOImageCacheable_jm_getIioImage_0(this) result(jresult)
    class(IIOImageCacheable), target :: this
    class(IIOImage), pointer :: jresult
        jresult => this%f_iioImage
        return
  end function

  recursive subroutine IIOImageCacheable_jm_setIioImage_1(this, j_iioImage)
    class(IIOImageCacheable), target :: this
    class(IIOImage), target, optional :: j_iioImage
        this%f_iioImage => j_iioImage
  end subroutine

  recursive function IIOImageCacheable_jm_toString_0(this) result(jresult)
    class(IIOImageCacheable), target :: this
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
        jdiscardRef => j_stringBuffer%jm_append_1(' Reusable IIOImage')
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function
end module IIOImageCacheable_m

