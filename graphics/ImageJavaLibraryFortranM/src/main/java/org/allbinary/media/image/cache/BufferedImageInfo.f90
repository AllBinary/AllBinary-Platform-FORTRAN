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
module BufferedImageInfo_m
  use JR_m
  use StringMaker_m
  use CommonLabels_m
  implicit none

  type, extends(JObject) :: BufferedImageInfo
    integer(4) :: f_width = 0
    integer(4) :: f_height = 0
    integer(4) :: f_type = 0
  contains
    procedure :: jm_getWidth_0 => BufferedImageInfo_jm_getWidth_0
    procedure :: jm_setWidth_1 => BufferedImageInfo_jm_setWidth_1
    procedure :: jm_getHeight_0 => BufferedImageInfo_jm_getHeight_0
    procedure :: jm_setHeight_1 => BufferedImageInfo_jm_setHeight_1
    procedure :: jm_getType_0 => BufferedImageInfo_jm_getType_0
    procedure :: jm_setType_1 => BufferedImageInfo_jm_setType_1
    procedure :: jm_toString_0 => BufferedImageInfo_jm_toString_0
  end type


contains

  function BufferedImageInfo_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BufferedImageInfo), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BufferedImageInfo)
      jresult => object
    end select
  end function

  recursive function BufferedImageInfo_jnew_3(j_width, j_height, j_type) result(this)
    integer(4), value :: j_width
    integer(4), value :: j_height
    integer(4), value :: j_type
    class(BufferedImageInfo), pointer :: this
    allocate(this)
    this%jclass = 'BufferedImageInfo'
    
    
    
        this%f_width = j_width
        this%f_height = j_height
        this%f_type = j_type
  end function

  recursive function BufferedImageInfo_jm_getWidth_0(this) result(jresult)
    class(BufferedImageInfo), target :: this
    integer(4) :: jresult
        jresult = this%f_width
        return
  end function

  recursive subroutine BufferedImageInfo_jm_setWidth_1(this, j_width)
    class(BufferedImageInfo), target :: this
    integer(4), value :: j_width
        this%f_width = j_width
  end subroutine

  recursive function BufferedImageInfo_jm_getHeight_0(this) result(jresult)
    class(BufferedImageInfo), target :: this
    integer(4) :: jresult
        jresult = this%f_height
        return
  end function

  recursive subroutine BufferedImageInfo_jm_setHeight_1(this, j_height)
    class(BufferedImageInfo), target :: this
    integer(4), value :: j_height
        this%f_height = j_height
  end subroutine

  recursive function BufferedImageInfo_jm_getType_0(this) result(jresult)
    class(BufferedImageInfo), target :: this
    integer(4) :: jresult
        jresult = this%f_type
        return
  end function

  recursive subroutine BufferedImageInfo_jm_setType_1(this, j_type)
    class(BufferedImageInfo), target :: this
    integer(4), value :: j_type
        this%f_type = j_type
  end subroutine

  recursive function BufferedImageInfo_jm_toString_0(this) result(jresult)
    class(BufferedImageInfo), target :: this
    character(len=:), allocatable :: jresult
    class(CommonLabels), pointer :: j_commonLabels
    class(StringMaker), pointer :: j_stringBuffer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_commonLabels => CommonLabels_jm_getInstance_0()
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1('BufferedImageInfo -')
        jdiscardRef => j_stringBuffer%jm_append_1(j_commonLabels%f_WIDTH_LABEL)
        jdiscardRef => j_stringBuffer%jm_appendint_1(this%jm_getWidth_0())
        jdiscardRef => j_stringBuffer%jm_append_1(j_commonLabels%f_HEIGHT_LABEL)
        jdiscardRef => j_stringBuffer%jm_appendint_1(this%jm_getHeight_0())
        jdiscardRef => j_stringBuffer%jm_append_1(' Type: ')
        jdiscardRef => j_stringBuffer%jm_appendint_1(this%jm_getType_0())
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function
end module BufferedImageInfo_m

