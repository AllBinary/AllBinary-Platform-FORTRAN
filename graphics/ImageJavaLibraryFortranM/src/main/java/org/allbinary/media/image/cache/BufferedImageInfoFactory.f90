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
module BufferedImageInfoFactory_m
  use JR_m
  use HashMap_m
  use StdUtil_m
  use StringMaker_m
  use BufferedImageInfo_m
  implicit none

  type, extends(JObject) :: BufferedImageInfoFactory
  end type

  class(HashMap), pointer, save :: BufferedImageInfoFactory_jcell_hashMap => null()
  logical, save :: BufferedImageInfoFactory_jset_hashMap = .false.

contains

  function BufferedImageInfoFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BufferedImageInfoFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BufferedImageInfoFactory)
      jresult => object
    end select
  end function

  function BufferedImageInfoFactory_jstatic_hashMap() result(jresult)
    class(HashMap), pointer :: jresult
    class(StdUtil), pointer :: jtemp1
    if (.not. BufferedImageInfoFactory_jset_hashMap) then
      BufferedImageInfoFactory_jset_hashMap = .true.
      jtemp1 => StdUtil_jm_getInstance_0()
    BufferedImageInfoFactory_jcell_hashMap => jtemp1%jm_createHashMap_0()
    end if
    jresult => BufferedImageInfoFactory_jcell_hashMap
  end function

  subroutine BufferedImageInfoFactory_jsetstatic_hashMap(jvalue)
    class(HashMap), target, optional :: jvalue
    BufferedImageInfoFactory_jset_hashMap = .true.
    if (present(jvalue)) then
      BufferedImageInfoFactory_jcell_hashMap => jvalue
    else
      BufferedImageInfoFactory_jcell_hashMap => null()
    end if
  end subroutine

  recursive function BufferedImageInfoFactory_jnew_0() result(this)
    class(BufferedImageInfoFactory), pointer :: this
    allocate(this)
    this%jclass = 'BufferedImageInfoFactory'
        continue
  end function

  recursive function BufferedImageInfoFactory_jm_getInstance_3(j_width, j_height, j_type) result(jresult)
    integer(4), value :: j_width
    integer(4), value :: j_height
    integer(4), value :: j_type
    class(BufferedImageInfo), pointer :: jresult
    class(StringMaker), pointer :: j_stringbuffer
    character(len=:), allocatable :: j_key
    class(BufferedImageInfo), pointer :: j_bufferedImageInfo
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringbuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringbuffer%jm_appendint_1(j_width)
        jdiscardRef => j_stringbuffer%jm_appendint_1(j_height)
        jdiscardRef => j_stringbuffer%jm_appendint_1(j_type)
        j_key = j_stringbuffer%jm_toString_0()
        associate (jstaticref1 => BufferedImageInfoFactory_jstatic_hashMap())
        j_bufferedImageInfo => BufferedImageInfo_jcast(jstaticref1%jm_get_1(j_key))
        end associate
        if ((.not. associated(j_bufferedImageInfo))) then
            j_bufferedImageInfo => BufferedImageInfo_jnew_3(j_width, j_height, j_type)
            associate (jstaticref2 => BufferedImageInfoFactory_jstatic_hashMap())
            jdiscardRef => jstaticref2%jm_put_2(j_key, j_bufferedImageInfo)
            end associate
        end if
        jresult => j_bufferedImageInfo
        return
  end function
end module BufferedImageInfoFactory_m

