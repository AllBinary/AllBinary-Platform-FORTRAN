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
module StaticPagesTag_m
  use JR_m
  use StaticPagesHelperFactory_m
  use StaticPagesRequestHelperFactory_m
  use AbResponseHandler_m
  use LogUtil_m
  use SearchData_m
  use LicensingException_m
  use TransformInfoData_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use TableTag_m
  use String_m
  implicit none

  type, extends(TableTag) :: StaticPagesTag
    character(len=:), allocatable :: f_xslFile
  contains
    procedure :: jm_setXsl_1 => StaticPagesTag_jm_setXsl_1
    procedure :: jm_generateStaticPages_0 => StaticPagesTag_jm_generateStaticPages_0
    procedure :: jm_makePublic_0 => StaticPagesTag_jm_makePublic_0
    procedure :: jm_doStartTag_0 => StaticPagesTag_jm_doStartTag_0
  end type


contains

  function StaticPagesTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StaticPagesTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StaticPagesTag)
      jresult => object
    end select
  end function

  recursive function StaticPagesTag_jnew_0() result(this)
    class(StaticPagesTag), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'StaticPagesTag'
    this%f_xslFile = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        call this%jm_setTagHelperFactory_1(StaticPagesHelperFactory_jas_TagHelperFactoryInterface_jnew(StaticPagesHelperFactory_jnew_0()))
        call this%jm_setTagRequestHelperFactory_1(StaticPagesRequestHelperFactory_jas_TagHelperFactoryIn_80ad1f1d(StaticPagesRequestHelperFactory_jnew_0()))
  end function

  recursive subroutine StaticPagesTag_jm_setXsl_1(this, j_value)
    class(StaticPagesTag), target :: this
    character(len=*), intent(in) :: j_value
        this%f_xslFile = j_value
  end subroutine

  recursive function StaticPagesTag_jm_generateStaticPages_0(this) result(jresult)
    class(StaticPagesTag), target :: this
    character(len=:), allocatable :: jresult
    class(JObject), pointer :: j_anyType
    character(len=:), allocatable :: j_helperClass
    class(Method), pointer :: j_method
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(StaticPagesRequestHelperFactory), pointer :: jtemp1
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
            jtemp1 => StaticPagesRequestHelperFactory_jnew_0()
            j_anyType => jtemp1%jm_getInstance_2(this%jm_getPropertiesHashMap_0(), this%f_pageContext)
            j_helperClass = JR_className(j_anyType)
            j_method => j_helperClass%jm_getMethod_2('generateStaticPages', null())
            j_result = JR_toString(j_method%jm_invoke_2(j_anyType, null()))
            jresult = j_result
            return
  end function

  recursive function StaticPagesTag_jm_makePublic_0(this) result(jresult)
    class(StaticPagesTag), target :: this
    character(len=:), allocatable :: jresult
    class(JObject), pointer :: j_anyType
    character(len=:), allocatable :: j_helperClass
    class(Method), pointer :: j_method
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(StaticPagesRequestHelperFactory), pointer :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp3 => StaticPagesRequestHelperFactory_jnew_0()
            j_anyType => jtemp3%jm_getInstance_2(this%jm_getPropertiesHashMap_0(), this%f_pageContext)
            j_helperClass = JR_className(j_anyType)
            j_method => j_helperClass%jm_getMethod_2('makePublic', null())
            j_result = JR_toString(j_method%jm_invoke_2(j_anyType, null()))
            jresult = j_result
            return
  end function

  recursive function StaticPagesTag_jm_doStartTag_0(this) result(jresult)
    class(StaticPagesTag), target :: this
    integer(4) :: jresult
    character(len=:), allocatable :: j_output
    character(len=:), allocatable :: jtemp5
    character(len=:), allocatable :: jtemp6
    class(LogConfigTypeFactory), pointer :: jtemp7
    class(JObject), pointer :: jtemp8
    class(HashMap), pointer :: jtemp9
    class(TransformInfoData), pointer :: jtemp10
    class(LogConfigTypeFactory), pointer :: jtemp11
    class(JObject), pointer :: jtemp12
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
                    jtemp5 = this%jm_getCommand_0()
                    if ((JR_compareTo(jtemp5, SearchData_jstatic_GENERATESTATICPAGES()) == 0)) then
                        jtemp10 => TransformInfoData_jm_getInstance_0()
                        jtemp9 => this%jm_getPropertiesHashMap_0()
                        jdiscardRef => jtemp9%jm_put_2(jtemp10%f_TEMPLATEFILENAME, this%f_xslFile)
                        j_output = this%jm_generateStaticPages_0()
                        associate (jstatic_N71806 => LogConfigTypes_jstatic_LOGGING())
                        jtemp11 => LogConfigTypeFactory_jm_getInstance_0()
                        if (jstatic_N71806%jm_contains_1(jtemp11%f_JSPTAGEXTRAOUTPUT)) then
                            jtemp12 => this%f_pageContext%jm_getOut_0()
                            call jtemp12%jm_print_1(j_output)
                        end if
                        end associate
                    else
                        jtemp6 = this%jm_getCommand_0()
                    if ((JR_compareTo(jtemp6, SearchData_jstatic_MAKEPUBLIC()) == 0)) then
                        j_output = this%jm_makePublic_0()
                        associate (jstatic_N71588 => LogConfigTypes_jstatic_LOGGING())
                        jtemp7 => LogConfigTypeFactory_jm_getInstance_0()
                        if (jstatic_N71588%jm_contains_1(jtemp7%f_JSPTAGEXTRAOUTPUT)) then
                            jtemp8 => this%f_pageContext%jm_getOut_0()
                            call jtemp8%jm_print_1(j_output)
                        end if
                        end associate
                    else
                        jresult = this%TableTag%jm_doStartTag_0()
                        return
                    end if
                    end if
                end if
            end if
            jresult = TableTag_jstatic_SKIP_BODY()
            return
  end function
end module StaticPagesTag_m

function StaticPagesTag_jnew_0_jext() result(this)
  use StaticPagesTag_m, only: JObject, StaticPagesTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => StaticPagesTag_jnew_0()
end function

