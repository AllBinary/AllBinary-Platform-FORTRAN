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
module CategoryTag_m
  use JR_m
  use CategoryHelperFactory_m
  use CategoryRequestHelperFactory_m
  use CategoryData_m
  use AbResponseHandler_m
  use LogUtil_m
  use LicensingException_m
  use TransformInfoData_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use TableTag_m
  use String_m
  implicit none

  type, extends(TableTag) :: CategoryTag
    character(len=:), allocatable :: f_xsl
  contains
    procedure :: jm_setXsl_1 => CategoryTag_jm_setXsl_1
    procedure :: jm_viewCategory_0 => CategoryTag_jm_viewCategory_0
    procedure :: jm_viewCategories_0 => CategoryTag_jm_viewCategories_0
    procedure :: jm_doStartTag_0 => CategoryTag_jm_doStartTag_0
  end type


contains

  function CategoryTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CategoryTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CategoryTag)
      jresult => object
    end select
  end function

  recursive function CategoryTag_jnew_0() result(this)
    class(CategoryTag), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'CategoryTag'
    this%f_xsl = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        call this%jm_setTagHelperFactory_1(CategoryHelperFactory_jas_TagHelperFactoryInterface_jnew(CategoryHelperFactory_jnew_0()))
        call this%jm_setTagRequestHelperFactory_1(CategoryRequestHelperFactory_jas_TagHelperFactoryInterface_jnew(CategoryRequestHelperFactory_jnew_0()))
  end function

  recursive subroutine CategoryTag_jm_setXsl_1(this, j_value)
    class(CategoryTag), target :: this
    character(len=*), intent(in) :: j_value
        this%f_xsl = j_value
  end subroutine

  recursive function CategoryTag_jm_viewCategory_0(this) result(jresult)
    class(CategoryTag), target :: this
    character(len=:), allocatable :: jresult
    class(JObject), pointer :: j_anyType
    character(len=:), allocatable :: j_helperClass
    class(Method), pointer :: j_method
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(CategoryRequestHelperFactory), pointer :: jtemp1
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
            jtemp1 => CategoryRequestHelperFactory_jnew_0()
            j_anyType => jtemp1%jm_getInstance_2(this%jm_getPropertiesHashMap_0(), this%f_pageContext)
            j_helperClass = JR_className(j_anyType)
            j_method => j_helperClass%jm_getMethod_2('viewCategory', null())
            j_result = JR_toString(j_method%jm_invoke_2(j_anyType, null()))
            jresult = j_result
            return
  end function

  recursive function CategoryTag_jm_viewCategories_0(this) result(jresult)
    class(CategoryTag), target :: this
    character(len=:), allocatable :: jresult
    class(JObject), pointer :: j_anyType
    character(len=:), allocatable :: j_helperClass
    class(Method), pointer :: j_method
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(CategoryRequestHelperFactory), pointer :: jtemp3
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
            jtemp3 => CategoryRequestHelperFactory_jnew_0()
            j_anyType => jtemp3%jm_getInstance_2(this%jm_getPropertiesHashMap_0(), this%f_pageContext)
            j_helperClass = JR_className(j_anyType)
            j_method => j_helperClass%jm_getMethod_2('viewCategories', null())
            j_result = JR_toString(j_method%jm_invoke_2(j_anyType, null()))
            jresult = j_result
            return
  end function

  recursive function CategoryTag_jm_doStartTag_0(this) result(jresult)
    class(CategoryTag), target :: this
    integer(4) :: jresult
    character(len=:), allocatable :: j_output
    class(HashMap), pointer :: jtemp5
    class(TransformInfoData), pointer :: jtemp6
    character(len=:), allocatable :: jtemp7
    class(CategoryData), pointer :: jtemp8
    character(len=:), allocatable :: jtemp9
    class(CategoryData), pointer :: jtemp10
    class(LogConfigTypeFactory), pointer :: jtemp11
    class(JObject), pointer :: jtemp12
    class(LogConfigTypeFactory), pointer :: jtemp13
    class(JObject), pointer :: jtemp14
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
                    jtemp6 => TransformInfoData_jm_getInstance_0()
                    jtemp5 => this%jm_getPropertiesHashMap_0()
                    jdiscardRef => jtemp5%jm_put_2(jtemp6%f_TEMPLATEFILENAME, this%f_xsl)
                    jtemp8 => CategoryData_jm_getInstance_0()
                    jtemp7 = this%jm_getCommand_0()
                    if ((JR_compareTo(jtemp7, jtemp8%f_VIEW) == 0)) then
                        j_output = this%jm_viewCategory_0()
                        associate (jstatic_N71742 => LogConfigTypes_jstatic_LOGGING())
                        jtemp13 => LogConfigTypeFactory_jm_getInstance_0()
                        if (jstatic_N71742%jm_contains_1(jtemp13%f_JSPTAGEXTRAOUTPUT)) then
                            jtemp14 => this%f_pageContext%jm_getOut_0()
                            call jtemp14%jm_print_1(j_output)
                        end if
                        end associate
                    else
                        jtemp10 => CategoryData_jm_getInstance_0()
                    jtemp9 = this%jm_getCommand_0()
                    if ((JR_compareTo(jtemp9, jtemp10%f_VIEW) == 0)) then
                        j_output = this%jm_viewCategories_0()
                        associate (jstatic_N71595 => LogConfigTypes_jstatic_LOGGING())
                        jtemp11 => LogConfigTypeFactory_jm_getInstance_0()
                        if (jstatic_N71595%jm_contains_1(jtemp11%f_JSPTAGEXTRAOUTPUT)) then
                            jtemp12 => this%f_pageContext%jm_getOut_0()
                            call jtemp12%jm_print_1(j_output)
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
end module CategoryTag_m

function CategoryTag_jnew_0_jext() result(this)
  use CategoryTag_m, only: JObject, CategoryTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => CategoryTag_jnew_0()
end function

