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
! package org.allbinary.input.media.image
module InputImageType_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use StdUtil_m
  implicit none

  type, extends(JObject) :: InputImageType
    character(len=:), allocatable :: f_name
    integer(4) :: f_index = 0
  contains
    procedure :: jm_toString_0 => InputImageType_jm_toString_0
    procedure :: jm_getName_0 => InputImageType_jm_getName_0
    procedure :: jm_getIndex_0 => InputImageType_jm_getIndex_0
  end type

  class(HashMap), pointer, save :: InputImageType_jcell_hashMap => null()
  logical, save :: InputImageType_jset_hashMap = .false.
  class(BasicArrayList), pointer, save :: InputImageType_jcell_TYPE_VECTOR => null()
  logical, save :: InputImageType_jset_TYPE_VECTOR = .false.
  class(InputImageType), pointer, save :: InputImageType_jcell_CAPTURE => null()
  logical, save :: InputImageType_jset_CAPTURE = .false.
  class(InputImageType), pointer, save :: InputImageType_jcell_COMPARISON => null()
  logical, save :: InputImageType_jset_COMPARISON = .false.
  class(InputImageType), pointer, save :: InputImageType_jcell_MOTION => null()
  logical, save :: InputImageType_jset_MOTION = .false.

contains

  function InputImageType_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InputImageType), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InputImageType)
      jresult => object
    end select
  end function

  function InputImageType_jstatic_hashMap() result(jresult)
    class(HashMap), pointer :: jresult
    class(StdUtil), pointer :: jtemp1
    if (.not. InputImageType_jset_hashMap) then
      InputImageType_jset_hashMap = .true.
      jtemp1 => StdUtil_jm_getInstance_0()
    InputImageType_jcell_hashMap => jtemp1%jm_createHashMap_0()
    end if
    jresult => InputImageType_jcell_hashMap
  end function

  subroutine InputImageType_jsetstatic_hashMap(jvalue)
    class(HashMap), target, optional :: jvalue
    InputImageType_jset_hashMap = .true.
    if (present(jvalue)) then
      InputImageType_jcell_hashMap => jvalue
    else
      InputImageType_jcell_hashMap => null()
    end if
  end subroutine

  function InputImageType_jstatic_TYPE_VECTOR() result(jresult)
    class(BasicArrayList), pointer :: jresult
    if (.not. InputImageType_jset_TYPE_VECTOR) then
      InputImageType_jset_TYPE_VECTOR = .true.
      InputImageType_jcell_TYPE_VECTOR => BasicArrayListD_jnew_0()
    end if
    jresult => InputImageType_jcell_TYPE_VECTOR
  end function

  subroutine InputImageType_jsetstatic_TYPE_VECTOR(jvalue)
    class(BasicArrayList), target, optional :: jvalue
    InputImageType_jset_TYPE_VECTOR = .true.
    if (present(jvalue)) then
      InputImageType_jcell_TYPE_VECTOR => jvalue
    else
      InputImageType_jcell_TYPE_VECTOR => null()
    end if
  end subroutine

  function InputImageType_jstatic_CAPTURE() result(jresult)
    class(InputImageType), pointer :: jresult
    if (.not. InputImageType_jset_CAPTURE) then
      InputImageType_jset_CAPTURE = .true.
      InputImageType_jcell_CAPTURE => InputImageType_jnew_2('Capture', 0)
    end if
    jresult => InputImageType_jcell_CAPTURE
  end function

  subroutine InputImageType_jsetstatic_CAPTURE(jvalue)
    class(InputImageType), target, optional :: jvalue
    InputImageType_jset_CAPTURE = .true.
    if (present(jvalue)) then
      InputImageType_jcell_CAPTURE => jvalue
    else
      InputImageType_jcell_CAPTURE => null()
    end if
  end subroutine

  function InputImageType_jstatic_COMPARISON() result(jresult)
    class(InputImageType), pointer :: jresult
    if (.not. InputImageType_jset_COMPARISON) then
      InputImageType_jset_COMPARISON = .true.
      InputImageType_jcell_COMPARISON => InputImageType_jnew_2('Comparison', 1)
    end if
    jresult => InputImageType_jcell_COMPARISON
  end function

  subroutine InputImageType_jsetstatic_COMPARISON(jvalue)
    class(InputImageType), target, optional :: jvalue
    InputImageType_jset_COMPARISON = .true.
    if (present(jvalue)) then
      InputImageType_jcell_COMPARISON => jvalue
    else
      InputImageType_jcell_COMPARISON => null()
    end if
  end subroutine

  function InputImageType_jstatic_MOTION() result(jresult)
    class(InputImageType), pointer :: jresult
    if (.not. InputImageType_jset_MOTION) then
      InputImageType_jset_MOTION = .true.
      InputImageType_jcell_MOTION => InputImageType_jnew_2('Motion', 2)
    end if
    jresult => InputImageType_jcell_MOTION
  end function

  subroutine InputImageType_jsetstatic_MOTION(jvalue)
    class(InputImageType), target, optional :: jvalue
    InputImageType_jset_MOTION = .true.
    if (present(jvalue)) then
      InputImageType_jcell_MOTION => jvalue
    else
      InputImageType_jcell_MOTION => null()
    end if
  end subroutine

  recursive function InputImageType_jnew_2(j_name, j_index) result(this)
    character(len=*), intent(in) :: j_name
    integer(4), value :: j_index
    class(InputImageType), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'InputImageType'
    this%f_name = ''
    
    
        this%f_name = j_name
        this%f_index = j_index
        associate (jstatic_N67751 => InputImageType_jstatic_TYPE_VECTOR())
        jdiscardBoolean = jstatic_N67751%jm_add_1(this)
        end associate
        associate (jstaticref1 => InputImageType_jstatic_hashMap())
        jdiscardRef => jstaticref1%jm_put_2(this%jm_getName_0(), this)
        end associate
  end function

  recursive function InputImageType_jm_toString_0(this) result(jresult)
    class(InputImageType), target :: this
    character(len=:), allocatable :: jresult
        jresult = ('ImageType: ' // this%jm_getName_0())
        return
  end function

  recursive function InputImageType_jm_getName_0(this) result(jresult)
    class(InputImageType), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_name
        return
  end function

  recursive function InputImageType_jm_getInstance_1(j_imageTypeString) result(jresult)
    character(len=*), intent(in) :: j_imageTypeString
    class(InputImageType), pointer :: jresult
        associate (jstaticref2 => InputImageType_jstatic_hashMap())
        jresult => InputImageType_jcast(jstaticref2%jm_get_1(j_imageTypeString))
        end associate
        return
  end function

  recursive function InputImageType_jm_getAllAsVector_0() result(jresult)
    class(BasicArrayList), pointer :: jresult
        jresult => InputImageType_jstatic_TYPE_VECTOR()
        return
  end function

  recursive function InputImageType_jm_getIndex_0(this) result(jresult)
    class(InputImageType), target :: this
    integer(4) :: jresult
        jresult = this%f_index
        return
  end function
end module InputImageType_m

