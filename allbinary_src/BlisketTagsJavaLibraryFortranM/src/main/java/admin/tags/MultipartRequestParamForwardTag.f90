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
! package admin.tags
module MultipartRequestParamForwardTag_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use MultipartRequestParamForwardHelper_m
  use StdUtil_m
  use AbResponseHandler_m
  use LicensingException_m
  use CustomTagSupport_m
  use HelperTag_m
  use ParentInventoryTagHelper_m
  use AbTagData_m
  implicit none

  type, extends(CustomTagSupport) :: MultipartRequestParamForwardTag
    character(len=:), allocatable :: f_page
    character(len=:), allocatable :: f_command
    class(BasicArrayList), pointer :: f_paramVector => null()
  contains
    procedure :: jm_setPage_1 => MultipartRequestParamForwardTag_jm_setPage_1
    procedure :: jm_setCommand_1 => MultipartRequestParamForwardTag_jm_setCommand_1
    procedure :: jm_setParamVector_1 => MultipartRequestParamForwardTag_jm_setParamVector_1
    procedure :: jm_doStartTag_0 => MultipartRequestParamForwardTag_jm_doStartTag_0
  end type


contains

  function MultipartRequestParamForwardTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MultipartRequestParamForwardTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MultipartRequestParamForwardTag)
      jresult => object
    end select
  end function

  function MultipartRequestParamForwardTag_jnew_0() result(this)
    class(MultipartRequestParamForwardTag), pointer :: this
    allocate(this)
    this%jclass = 'MultipartRequestParamForwardTag'
    this%f_page = ''
    this%f_command = ''
    
    
    
  end function

  recursive subroutine MultipartRequestParamForwardTag_jm_setPage_1(this, j_page)
    class(MultipartRequestParamForwardTag), target :: this
    character(len=*), intent(in) :: j_page
        this%f_page = j_page
  end subroutine

  recursive subroutine MultipartRequestParamForwardTag_jm_setCommand_1(this, j_command)
    class(MultipartRequestParamForwardTag), target :: this
    character(len=*), intent(in) :: j_command
        this%f_command = j_command
  end subroutine

  recursive subroutine MultipartRequestParamForwardTag_jm_setParamVector_1(this, j_paramVector)
    class(MultipartRequestParamForwardTag), target :: this
    class(BasicArrayList), target, optional :: j_paramVector
        this%f_paramVector => j_paramVector
  end subroutine

  recursive function MultipartRequestParamForwardTag_jm_doStartTag_0(this) result(jresult)
    class(MultipartRequestParamForwardTag), target :: this
    integer(4) :: jresult
    class(HelperTag), pointer :: j_parentTag
    class(HashMap), pointer :: j_hashMap
    class(MultipartRequestParamForwardHelper), pointer :: j_multipartRequestParamForwardHelper
    class(ParentInventoryTagHelper), pointer :: jtemp1
    class(StdUtil), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_parentTag => HelperTag_jcast(this%jm_getParent_0())
            jtemp1 => ParentInventoryTagHelper_jm_getInstance_0()
            call jtemp1%jm_isValid_2(this, j_parentTag)
            jtemp2 => StdUtil_jm_getInstance_0()
            j_hashMap => jtemp2%jm_createHashMap_0()
            jdiscardRef => j_hashMap%jm_put_2(AbTagData_jstatic_PARENT(), j_parentTag)
            j_multipartRequestParamForwardHelper => MultipartRequestParamForwardHelper_jnew_5(j_parentTag, this%f_page, this%f_command, this%f_paramVector, this%f_pageContext)
            call j_multipartRequestParamForwardHelper%jm_forward_0()
            jresult = Tag_jstatic_SKIP_BODY()
            return
  end function
end module MultipartRequestParamForwardTag_m

function MultipartRequestParamForwardTag_jnew_0_jext() result(this)
  use MultipartRequestParamForwardTag_m, only: JObject, MultipartRequestParamForwardTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => MultipartRequestParamForwardTag_jnew_0()
end function

