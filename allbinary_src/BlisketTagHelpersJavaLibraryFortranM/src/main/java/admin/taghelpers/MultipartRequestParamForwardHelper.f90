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
! package admin.taghelpers
module MultipartRequestParamForwardHelper_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use GLOBALS2_m
  use RequestMapInterface_m
  use LogUtil_m
  use StringMaker_m
  use StringValidationUtil_m
  use CommonSeps_m
  use CommonStrings_m
  use HelperTag_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use InventoryItemViewParentTagHelper_m
  implicit none

  type, extends(JObject) :: MultipartRequestParamForwardHelper
    class(LogUtil), pointer :: f_logUtil => null()
    class(PageContext), pointer :: f_pageContext => null()
    class(RequestMapInterface), pointer :: f_requestMapInterface => null()
    character(len=:), allocatable :: f_page
    character(len=:), allocatable :: f_command
    class(BasicArrayList), pointer :: f_paramVector => null()
  contains
    procedure :: jm_forward_0 => MultipartRequestParamForwardHelper_jm_forward_0
    procedure :: jm_getParams_0 => MultipartRequestParamForwardHelper_jm_getParams_0
    procedure :: jm_shouldForward_0 => MultipartRequestParamForwardHelper_jm_shouldForward_0
  end type


contains

  function MultipartRequestParamForwardHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MultipartRequestParamForwardHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MultipartRequestParamForwardHelper)
      jresult => object
    end select
  end function

  recursive function MultipartRequestParamForwardHelper_jnew_5(j_parentHelperTag, j_page, j_command, j_paramVector, j_pageContext) result(this)
    class(HelperTag), target, optional :: j_parentHelperTag
    character(len=*), intent(in) :: j_page
    character(len=*), intent(in) :: j_command
    class(BasicArrayList), target, optional :: j_paramVector
    class(PageContext), target, optional :: j_pageContext
    class(MultipartRequestParamForwardHelper), pointer :: this
    class(InventoryItemViewParentTagHelper), pointer :: jtemp1
    allocate(this)
    this%jclass = 'MultipartRequestParamForwardHelper'
    this%f_page = ''
    this%f_command = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
    
    
        this%f_pageContext => j_pageContext
        this%f_page = j_page
        this%f_command = j_command
        this%f_paramVector => j_paramVector
        jtemp1 => InventoryItemViewParentTagHelper_jm_getInstance_0()
        this%f_requestMapInterface => jtemp1%jm_getRequestMapInterface_1(j_parentHelperTag)
  end function

  recursive subroutine MultipartRequestParamForwardHelper_jm_forward_0(this)
    class(MultipartRequestParamForwardHelper), target :: this
    character(len=:), allocatable :: j_params
    class(StringMaker), pointer :: j_stringBuffer
    class(CommonStrings), pointer :: j_commonStrings
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            if (this%jm_shouldForward_0()) then
                j_params = this%jm_getParams_0()
                j_stringBuffer => StringMaker_jnew_0()
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_page)
                jdiscardRef => j_stringBuffer%jm_append_1(j_params)
                call this%f_pageContext%jm_forward_1(j_stringBuffer%jm_toString_0())
            end if
  end subroutine

  recursive function MultipartRequestParamForwardHelper_jm_getParams_0(this) result(jresult)
    class(MultipartRequestParamForwardHelper), target :: this
    character(len=:), allocatable :: jresult
    class(CommonSeps), pointer :: j_commonSeps
    character(len=:), allocatable :: j_AMP
    character(len=:), allocatable :: j_QUESTION
    character(len=:), allocatable :: j_EQUALS
    class(HashMap), pointer :: j_hashMap
    class(StringMaker), pointer :: j_stringBuffer
    integer(4) :: j_size
    character(len=:), allocatable :: j_key
    character(len=:), allocatable :: j_value
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_commonSeps => CommonSeps_jm_getInstance_0()
        j_AMP = j_commonSeps%f_AMPERSAND
        j_QUESTION = j_commonSeps%f_QUESTION
        j_EQUALS = j_commonSeps%f_EQUALS
        j_hashMap => this%f_requestMapInterface%jm_getRequestHashMap_0()
        j_stringBuffer => StringMaker_jnew_0()
        j_size = this%f_paramVector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_key = JR_toString(this%f_paramVector%jm_get_1(j_index))
            j_value = JR_toString(j_hashMap%jm_get_1(j_key))
            if ((j_index /= 0)) then
                jdiscardRef => j_stringBuffer%jm_append_1(j_AMP)
            else
                jdiscardRef => j_stringBuffer%jm_append_1(j_QUESTION)
            end if
            jdiscardRef => j_stringBuffer%jm_append_1(j_key)
            jdiscardRef => j_stringBuffer%jm_append_1(j_EQUALS)
            jdiscardRef => j_stringBuffer%jm_append_1(j_value)
            j_index = j_index + 1
        end do
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function MultipartRequestParamForwardHelper_jm_shouldForward_0(this) result(jresult)
    class(MultipartRequestParamForwardHelper), target :: this
    logical :: jresult
    class(HashMap), pointer :: j_hashMap
    character(len=:), allocatable :: j_requestCommand
    class(StringValidationUtil), pointer :: jtemp3
    class(StringValidationUtil), pointer :: jtemp4
    logical :: jsc_N71747
    logical :: jsc_N71792
        j_hashMap => this%f_requestMapInterface%jm_getRequestHashMap_0()
        j_requestCommand = JR_toString(j_hashMap%jm_get_1(GLOBALS2_jstatic_ADMINCOMMAND()))
        jtemp3 => StringValidationUtil_jm_getInstance_0()
        jsc_N71747 = jtemp3%jm_isEmpty_1(this%f_command)
        if (.not. jsc_N71747) then
            jtemp4 => StringValidationUtil_jm_getInstance_0()
            jsc_N71792 = (.not. jtemp4%jm_isEmpty_1(j_requestCommand))
            if (jsc_N71792) then
                jsc_N71792 = (JR_compareTo(this%f_command, j_requestCommand) == 0)
            end if
            jsc_N71747 = (jsc_N71792)
        end if
        if (jsc_N71747) then
            jresult = .true.
            return
        end if
        jresult = .false.
        return
  end function
end module MultipartRequestParamForwardHelper_m

