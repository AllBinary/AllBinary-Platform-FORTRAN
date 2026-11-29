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
module StoreFrontsTag_m
  use JR_m
  use StoreFrontsHelperFactory_m
  use StoreFrontsRequestHelperFactory_m
  use StoreFrontData_m
  use AbResponseHandler_m
  use LogUtil_m
  use LicensingException_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use TableTag_m
  use TagHelperFactoryInterface_m
  use Class_m
  use String_m
  use Integer_m
  implicit none

  type, extends(TableTag) :: StoreFrontsTag
  contains
    procedure :: jm_generateSelect_0 => StoreFrontsTag_jm_generateSelect_0
    procedure :: jm_install_0 => StoreFrontsTag_jm_install_0
    procedure :: jm_sendStoreCreatedEmails_0 => StoreFrontsTag_jm_sendStoreCreatedEmails_0
    procedure :: jm_doStartTag_0 => StoreFrontsTag_jm_doStartTag_0
  end type


contains

  function StoreFrontsTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreFrontsTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreFrontsTag)
      jresult => object
    end select
  end function

  recursive function StoreFrontsTag_jnew_0() result(this)
    class(StoreFrontsTag), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'StoreFrontsTag'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        call this%jm_setTagHelperFactory_1(StoreFrontsHelperFactory_jas_TagHelperFactoryInterface_jnew(StoreFrontsHelperFactory_jnew_0()))
        call this%jm_setTagRequestHelperFactory_1(StoreFrontsRequestHelperFactory_jas_TagHelperFactoryIn_d729bdc8(StoreFrontsRequestHelperFactory_jnew_0()))
  end function

  recursive function StoreFrontsTag_jm_generateSelect_0(this) result(jresult)
    class(StoreFrontsTag), target :: this
    character(len=:), allocatable :: jresult
    class(JObject), pointer :: j_anyType
    class(Method), pointer :: j_method
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(TagHelperFactoryInterface), pointer :: jtemp1
    character(len=:), allocatable :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp1 => this%jm_getTagHelperFactoryInterface_0()
            j_anyType => jtemp1%jm_getInstance_2(this%jm_getPropertiesHashMap_0(), this%f_pageContext)
            jtemp2 = JR_className(j_anyType)
            j_method => jtemp2%jm_getMethod_2('generateSelect', null())
            j_result = JR_toString(j_method%jm_invoke_2(j_anyType, null()))
            jresult = j_result
            return
  end function

  recursive function StoreFrontsTag_jm_install_0(this) result(jresult)
    class(StoreFrontsTag), target :: this
    character(len=:), allocatable :: jresult
    class(JObject), pointer :: j_anyType
    class(Method), pointer :: j_method
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(TagHelperFactoryInterface), pointer :: jtemp4
    character(len=:), allocatable :: jtemp5
    class(LogConfigTypeFactory), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp4 => this%jm_getTagRequestHelperFactoryInterface_0()
            j_anyType => jtemp4%jm_getInstance_2(this%jm_getPropertiesHashMap_0(), this%f_pageContext)
            jtemp5 = JR_className(j_anyType)
            j_method => jtemp5%jm_getMethod_2('install', null())
            j_result = JR_toString(j_method%jm_invoke_2(j_anyType, null()))
            jresult = j_result
            return
  end function

  recursive function StoreFrontsTag_jm_sendStoreCreatedEmails_0(this) result(jresult)
    class(StoreFrontsTag), target :: this
    character(len=:), allocatable :: jresult
    class(JObject), pointer :: j_anyType
    class(Method), pointer :: j_method
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(TagHelperFactoryInterface), pointer :: jtemp7
    character(len=:), allocatable :: jtemp8
    class(LogConfigTypeFactory), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp7 => this%jm_getTagRequestHelperFactoryInterface_0()
            j_anyType => jtemp7%jm_getInstance_2(this%jm_getPropertiesHashMap_0(), this%f_pageContext)
            jtemp8 = JR_className(j_anyType)
            j_method => jtemp8%jm_getMethod_2('sendStoreCreatedEmails', null())
            j_result = JR_toString(j_method%jm_invoke_2(j_anyType, null()))
            jresult = j_result
            return
  end function

  recursive function StoreFrontsTag_jm_doStartTag_0(this) result(jresult)
    class(StoreFrontsTag), target :: this
    integer(4) :: jresult
    class(StoreFrontData), pointer :: j_storeFrontData
    character(len=:), allocatable :: jtemp10
    character(len=:), allocatable :: jtemp11
    character(len=:), allocatable :: jtemp12
    class(HashMap), pointer :: jtemp13
    class(HashMap), pointer :: jtemp14
    integer(4) :: jtemp15
    integer(4) :: jtemp16
    class(JObject), pointer :: jtemp17
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            if (this%jm_isEnabled_0()) then
                if (associated(this%jm_getCommand_0())) then
                    j_storeFrontData => StoreFrontData_jm_getInstance_0()
                    jtemp10 = this%jm_getCommand_0()
                    if ((JR_compareTo(jtemp10, j_storeFrontData%f_SELECT) == 0)) then
                        jtemp17 => this%f_pageContext%jm_getOut_0()
                        call jtemp17%jm_print_1(this%jm_generateSelect_0())
                    else
                        jtemp11 = this%jm_getCommand_0()
                    if ((JR_compareTo(jtemp11, j_storeFrontData%f_INSTALL) == 0)) then
                        jtemp13 => this%jm_getPropertiesHashMap_0()
                        jdiscardRef => jtemp13%jm_put_2('current', this%jm_getCurrent_0())
                        jtemp14 => this%jm_getPropertiesHashMap_0()
                        jdiscardRef => jtemp14%jm_put_2('total', this%jm_getTotal_0())
                        jtemp15 = this%jm_getCurrent_0()
                        jtemp16 = this%jm_getTotal_0()
                        if ((int(jtemp15, 4) == int(jtemp16, 4))) then
                            jresult = TagSupport_jstatic_EVAL_BODY_INCLUDE()
                            return
                        end if
                        jdiscardString = this%jm_install_0()
                    else
                        jtemp12 = this%jm_getCommand_0()
                    if ((JR_compareTo(jtemp12, j_storeFrontData%f_INSTALL_COMPLETE) == 0)) then
                        jdiscardString = this%jm_sendStoreCreatedEmails_0()
                    else
                        jresult = this%TableTag%jm_doStartTag_0()
                        return
                    end if
                    end if
                    end if
                end if
            end if
            jresult = TableTag_jstatic_SKIP_BODY()
            return
  end function
end module StoreFrontsTag_m

function StoreFrontsTag_jnew_0_jext() result(this)
  use StoreFrontsTag_m, only: JObject, StoreFrontsTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => StoreFrontsTag_jnew_0()
end function

