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
! package org.allbinary.logic.visual.media
module MediaData_m
  use JR_m
  use HashMap_m
  use StdUtil_m
  use MediaTypeData_m
  use MediaDataFactory_m
  implicit none

  type, extends(JObject) :: MediaData
    character(len=:), allocatable :: f_name
    character(len=:), allocatable :: f_type
    character(len=:), allocatable :: f_extension
  contains
    procedure :: jm_getName_0 => MediaData_jm_getName_0
    procedure :: jm_getType_0 => MediaData_jm_getType_0
    procedure :: jm_getExtension_0 => MediaData_jm_getExtension_0
    procedure :: jm_isConvertableTo_1 => MediaData_jm_isConvertableTo_1
    procedure :: jm_toString_0 => MediaData_jm_toString_0
  end type

  class(HashMap), pointer, save :: MediaData_jcell_hashMap => null()
  logical, save :: MediaData_jset_hashMap = .false.

contains

  function MediaData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MediaData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MediaData)
      jresult => object
    end select
  end function

  function MediaData_jstatic_hashMap() result(jresult)
    class(HashMap), pointer :: jresult
    class(StdUtil), pointer :: jtemp1
    if (.not. MediaData_jset_hashMap) then
      MediaData_jset_hashMap = .true.
      jtemp1 => StdUtil_jm_getInstance_0()
    MediaData_jcell_hashMap => jtemp1%jm_createHashMap_0()
    end if
    jresult => MediaData_jcell_hashMap
  end function

  subroutine MediaData_jsetstatic_hashMap(jvalue)
    class(HashMap), target, optional :: jvalue
    MediaData_jset_hashMap = .true.
    if (present(jvalue)) then
      MediaData_jcell_hashMap => jvalue
    else
      MediaData_jcell_hashMap => null()
    end if
  end subroutine

  recursive function MediaData_jnew_1(j_a_Name) result(this)
    character(len=*), intent(in) :: j_a_Name
    class(MediaData), pointer :: this
    class(MediaTypeData), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'MediaData'
    this%f_name = ''
    this%f_type = ''
    this%f_extension = ''
    
    
    
        this%f_name = j_a_Name
        this%f_extension = ('.' // this%f_name)
        jtemp2 => MediaTypeData_jm_getInstance_0()
        this%f_type = jtemp2%f_NOT_RESIZABLE_MEDIA
        associate (jstaticref1 => MediaData_jstatic_hashMap())
        jdiscardRef => jstaticref1%jm_put_2(j_a_Name, this)
        end associate
  end function

  recursive function MediaData_jm_getName_0(this) result(jresult)
    class(MediaData), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_name
        return
  end function

  recursive function MediaData_jm_getType_0(this) result(jresult)
    class(MediaData), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_type
        return
  end function

  recursive function MediaData_jm_getExtension_0(this) result(jresult)
    class(MediaData), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_extension
        return
  end function

  recursive function MediaData_jm_isConvertableTo_1(this, j_mediaData) result(jresult)
    class(MediaData), target :: this
    class(MediaData), target, optional :: j_mediaData
    logical :: jresult
    class(MediaDataFactory), pointer :: jtemp3
    class(MediaDataFactory), pointer :: jtemp4
    logical :: jsc_N67619
        jtemp3 => MediaDataFactory_jm_getInstance_0()
        jsc_N67619 = (this == jtemp3%f_GIF)
        if (jsc_N67619) then
            jtemp4 => MediaDataFactory_jm_getInstance_0()
            jsc_N67619 = JR_same(j_mediaData, jtemp4%f_JPG)
        end if
        if (jsc_N67619) then
            jresult = .true.
            return
        end if
        jresult = .false.
        return
  end function

  recursive function MediaData_jm_toString_0(this) result(jresult)
    class(MediaData), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%jm_getName_0()
        return
  end function

  recursive function MediaData_jm_get_1(j_a_Name) result(jresult)
    character(len=*), intent(in) :: j_a_Name
    class(MediaData), pointer :: jresult
    class(MediaData), pointer :: j_mediaData
        associate (jstaticref2 => MediaData_jstatic_hashMap())
        j_mediaData => MediaData_jcast(jstaticref2%jm_get_1(j_a_Name))
        end associate
        if (associated(j_mediaData)) then
            jresult => j_mediaData
            return
        else
            error stop JR_toString(JR_newJObject('Exception'))
        end if
  end function

  recursive function MediaData_jm_getDefault_0() result(jresult)
    class(MediaData), pointer :: jresult
    class(MediaDataFactory), pointer :: jtemp5
        jtemp5 => MediaDataFactory_jm_getInstance_0()
        jresult => jtemp5%f_JPG
        return
  end function

  recursive function MediaData_jm_toHashMap_0() result(jresult)
    class(HashMap), pointer :: jresult
        jresult => MediaData_jstatic_hashMap()
        return
  end function
end module MediaData_m

