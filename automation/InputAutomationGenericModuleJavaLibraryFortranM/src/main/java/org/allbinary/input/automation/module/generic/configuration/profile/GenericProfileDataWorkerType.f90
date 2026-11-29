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
! package org.allbinary.input.automation.module.generic.configuration.profile
module GenericProfileDataWorkerType_m
  use JR_m
  use HashMap_m
  use DomNodeHelper_m
  use ModDomHelper_m
  use InputImageType_m
  use StdUtil_m
  use Document_m
  use Node_m
  use GenericProfileDataWorkerTypeInterface_m
  use SavedCaptureGenericProfileDataWorkerType_m
  use GenericProfileDataWorkerData_m
  implicit none

  type, extends(GenericProfileDataWorkerTypeInterface) :: GenericProfileDataWorkerType
    character(len=:), allocatable :: f_name
  contains
    procedure :: jm_getName_0 => GenericProfileDataWorkerType_jm_getName_0
    procedure :: jm_setName_1 => GenericProfileDataWorkerType_jm_setName_1
    procedure :: jm_toXmlNode_1 => GenericProfileDataWorkerType_jm_toXmlNode_1
    procedure :: jm_toString_0 => GenericProfileDataWorkerType_jm_toString_0
  end type

  class(HashMap), pointer, save :: GenericProfileDataWorkerType_jcell_hashMap => null()
  logical, save :: GenericProfileDataWorkerType_jset_hashMap = .false.
  class(GenericProfileDataWorkerType), pointer, save :: GenericProfileDataWorkerType_jcell_SAVED_CAPTURE => null()
  logical, save :: GenericProfileDataWorkerType_jset_SAVED_CAPTURE = .false.
  class(GenericProfileDataWorkerType), pointer, save :: GenericProfileDataWorkerType_jcell_SCREEN_CAPTURE => null()
  logical, save :: GenericProfileDataWorkerType_jset_SCREEN_CAPTURE = .false.
  class(GenericProfileDataWorkerType), pointer, save :: GenericProfileDataWorkerType_jcell_COMPARISON => null()
  logical, save :: GenericProfileDataWorkerType_jset_COMPARISON = .false.
  class(GenericProfileDataWorkerType), pointer, save :: GenericProfileDataWorkerType_jcell_MOTION => null()
  logical, save :: GenericProfileDataWorkerType_jset_MOTION = .false.

contains

  function GenericProfileDataWorkerType_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GenericProfileDataWorkerType), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GenericProfileDataWorkerType)
      jresult => object
    end select
  end function

  function GenericProfileDataWorkerType_jstatic_hashMap() result(jresult)
    class(HashMap), pointer :: jresult
    class(StdUtil), pointer :: jtemp1
    if (.not. GenericProfileDataWorkerType_jset_hashMap) then
      GenericProfileDataWorkerType_jset_hashMap = .true.
      jtemp1 => StdUtil_jm_getInstance_0()
    GenericProfileDataWorkerType_jcell_hashMap => jtemp1%jm_createHashMap_0()
    end if
    jresult => GenericProfileDataWorkerType_jcell_hashMap
  end function

  subroutine GenericProfileDataWorkerType_jsetstatic_hashMap(jvalue)
    class(HashMap), target, optional :: jvalue
    GenericProfileDataWorkerType_jset_hashMap = .true.
    if (present(jvalue)) then
      GenericProfileDataWorkerType_jcell_hashMap => jvalue
    else
      GenericProfileDataWorkerType_jcell_hashMap => null()
    end if
  end subroutine

  function GenericProfileDataWorkerType_jstatic_SAVED_CAPTURE() result(jresult)
    class(GenericProfileDataWorkerType), pointer :: jresult
    if (.not. GenericProfileDataWorkerType_jset_SAVED_CAPTURE) then
      GenericProfileDataWorkerType_jset_SAVED_CAPTURE = .true.
      GenericProfileDataWorkerType_jcell_SAVED_CAPTURE => SavedCaptureGenericProfileDataWorkerType_jstatic_SAVED_CAPTURE()
    end if
    jresult => GenericProfileDataWorkerType_jcell_SAVED_CAPTURE
  end function

  subroutine GenericProfileDataWorkerType_jsetstatic_SAVED_CAPTURE(jvalue)
    class(GenericProfileDataWorkerType), target, optional :: jvalue
    GenericProfileDataWorkerType_jset_SAVED_CAPTURE = .true.
    if (present(jvalue)) then
      GenericProfileDataWorkerType_jcell_SAVED_CAPTURE => jvalue
    else
      GenericProfileDataWorkerType_jcell_SAVED_CAPTURE => null()
    end if
  end subroutine

  function GenericProfileDataWorkerType_jstatic_SCREEN_CAPTURE() result(jresult)
    class(GenericProfileDataWorkerType), pointer :: jresult
    if (.not. GenericProfileDataWorkerType_jset_SCREEN_CAPTURE) then
      GenericProfileDataWorkerType_jset_SCREEN_CAPTURE = .true.
      GenericProfileDataWorkerType_jcell_SCREEN_CAPTURE => GenericProfileDataWorkerType_jnew_1(('Screen ' // jstatic_N68350%jm_getName_0()))
    end if
    jresult => GenericProfileDataWorkerType_jcell_SCREEN_CAPTURE
  end function

  subroutine GenericProfileDataWorkerType_jsetstatic_SCREEN_CAPTURE(jvalue)
    class(GenericProfileDataWorkerType), target, optional :: jvalue
    GenericProfileDataWorkerType_jset_SCREEN_CAPTURE = .true.
    if (present(jvalue)) then
      GenericProfileDataWorkerType_jcell_SCREEN_CAPTURE => jvalue
    else
      GenericProfileDataWorkerType_jcell_SCREEN_CAPTURE => null()
    end if
  end subroutine

  function GenericProfileDataWorkerType_jstatic_COMPARISON() result(jresult)
    class(GenericProfileDataWorkerType), pointer :: jresult
    if (.not. GenericProfileDataWorkerType_jset_COMPARISON) then
      GenericProfileDataWorkerType_jset_COMPARISON = .true.
      GenericProfileDataWorkerType_jcell_COMPARISON => GenericProfileDataWorkerType_jnew_1(jstatic_N68424%jm_getName_0())
    end if
    jresult => GenericProfileDataWorkerType_jcell_COMPARISON
  end function

  subroutine GenericProfileDataWorkerType_jsetstatic_COMPARISON(jvalue)
    class(GenericProfileDataWorkerType), target, optional :: jvalue
    GenericProfileDataWorkerType_jset_COMPARISON = .true.
    if (present(jvalue)) then
      GenericProfileDataWorkerType_jcell_COMPARISON => jvalue
    else
      GenericProfileDataWorkerType_jcell_COMPARISON => null()
    end if
  end subroutine

  function GenericProfileDataWorkerType_jstatic_MOTION() result(jresult)
    class(GenericProfileDataWorkerType), pointer :: jresult
    if (.not. GenericProfileDataWorkerType_jset_MOTION) then
      GenericProfileDataWorkerType_jset_MOTION = .true.
      GenericProfileDataWorkerType_jcell_MOTION => GenericProfileDataWorkerType_jnew_1(jstatic_N68497%jm_getName_0())
    end if
    jresult => GenericProfileDataWorkerType_jcell_MOTION
  end function

  subroutine GenericProfileDataWorkerType_jsetstatic_MOTION(jvalue)
    class(GenericProfileDataWorkerType), target, optional :: jvalue
    GenericProfileDataWorkerType_jset_MOTION = .true.
    if (present(jvalue)) then
      GenericProfileDataWorkerType_jcell_MOTION => jvalue
    else
      GenericProfileDataWorkerType_jcell_MOTION => null()
    end if
  end subroutine

  recursive function GenericProfileDataWorkerType_jnew_1(j_name) result(this)
    character(len=*), intent(in) :: j_name
    class(GenericProfileDataWorkerType), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'GenericProfileDataWorkerType'
    this%f_name = ''
    
        call this%jm_setName_1(j_name)
        associate (jstaticref1 => GenericProfileDataWorkerType_jstatic_hashMap())
        jdiscardRef => jstaticref1%jm_put_2(this%jm_getName_0(), this)
        end associate
  end function

  recursive function GenericProfileDataWorkerType_jm_getName_0(this) result(jresult)
    class(GenericProfileDataWorkerType), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_name
        return
  end function

  recursive subroutine GenericProfileDataWorkerType_jm_setName_1(this, j_name)
    class(GenericProfileDataWorkerType), target :: this
    character(len=*), intent(in) :: j_name
        this%f_name = j_name
  end subroutine

  recursive function GenericProfileDataWorkerType_jm_toXmlNode_1(this, j_document) result(jresult)
    class(GenericProfileDataWorkerType), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
        j_node => ModDomHelper_jm_createTextNode_3(j_document, GenericProfileDataWorkerData_jstatic_NAME(), this%f_name)
        jresult => j_node
        return
  end function

  recursive function GenericProfileDataWorkerType_jm_toString_0(this) result(jresult)
    class(GenericProfileDataWorkerType), target :: this
    character(len=:), allocatable :: jresult
        jresult = ('GenericProfileDataWorkerType: ' // this%jm_getName_0())
        return
  end function

  recursive function GenericProfileDataWorkerType_jm_getInstance_1(j_node) result(jresult)
    class(Node), target, optional :: j_node
    class(GenericProfileDataWorkerType), pointer :: jresult
    character(len=:), allocatable :: j_name
        j_name = DomNodeHelper_jm_getTextNodeValue_1(j_node)
        associate (jstaticref2 => GenericProfileDataWorkerType_jstatic_hashMap())
        jresult => GenericProfileDataWorkerType_jcast(jstaticref2%jm_get_1(j_name))
        end associate
        return
  end function
end module GenericProfileDataWorkerType_m

