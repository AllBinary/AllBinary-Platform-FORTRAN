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
module TableTag_m
  use JR_m
  use TagHelperFactoryInterface_m
  use AbResponseHandler_m
  use LogUtil_m
  use SqlStrings_m
  use BooleanUtil_m
  use StringMaker_m
  use StringValidationUtil_m
  use LicensingException_m
  use PropertiesTag_m
  use GLOBALS2_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Integer_m
  use String_m
  implicit none

  type, extends(PropertiesTag) :: TableTag
    character(len=:), allocatable :: f_enabled
    class(TagHelperFactoryInterface), pointer :: f_tagHelperFactoryInterface => null()
    class(TagHelperFactoryInterface), pointer :: f_tagRequestHelperFactoryInterface => null()
    class(JObject), pointer :: f_requestObject => null()
    integer(4) :: f_current = 0
    integer(4) :: f_total = 0
  contains
    procedure :: jm_setIsSelected_1 => TableTag_jm_setIsSelected_1
    procedure :: jm_isEnabled_0 => TableTag_jm_isEnabled_0
    procedure :: jm_setTagHelperFactory_1 => TableTag_jm_setTagHelperFactory_1
    procedure :: jm_getTagHelperFactoryInterface_0 => TableTag_jm_getTagHelperFactoryInterface_0
    procedure :: jm_setTagRequestHelperFactory_1 => TableTag_jm_setTagRequestHelperFactory_1
    procedure :: jm_getTagRequestHelperFactoryInterface_0 => TableTag_jm_getTagRequestHelperFactoryInterface_0
    procedure :: jm_setCurrent_1 => TableTag_jm_setCurrent_1
    procedure :: jm_getCurrent_0 => TableTag_jm_getCurrent_0
    procedure :: jm_setTotal_1 => TableTag_jm_setTotal_1
    procedure :: jm_getTotal_0 => TableTag_jm_getTotal_0
    procedure :: jm_drop_0 => TableTag_jm_drop_0
    procedure :: jm_create_0 => TableTag_jm_create_0
    procedure :: jm_restore_0 => TableTag_jm_restore_0
    procedure :: jm_backup_0 => TableTag_jm_backup_0
    procedure :: jm_insert_0 => TableTag_jm_insert_0
    procedure :: jm_delete_0 => TableTag_jm_delete_0
    procedure :: jm_update_0 => TableTag_jm_update_0
    procedure :: jm_doStartTag_0 => TableTag_jm_doStartTag_0
  end type


contains

  function TableTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TableTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TableTag)
      jresult => object
    end select
  end function

  recursive function TableTag_jnew_0() result(this)
    class(TableTag), pointer :: this
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'TableTag'
    this%f_enabled = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
    
    
    
        associate (jstatic_N70888 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N70888%jm_contains_1(jtemp1%f_JSPTAG)) then
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
  end function

  recursive subroutine TableTag_jm_setIsSelected_1(this, j_enabled)
    class(TableTag), target :: this
    character(len=*), intent(in) :: j_enabled
        this%f_enabled = j_enabled
  end subroutine

  recursive function TableTag_jm_isEnabled_0(this) result(jresult)
    class(TableTag), target :: this
    logical :: jresult
    class(StringValidationUtil), pointer :: jtemp2
    class(BooleanUtil), pointer :: jtemp3
    logical :: jsc_N71156
        jtemp2 => StringValidationUtil_jm_getInstance_0()
        if ((.not. jtemp2%jm_isEmpty_1(this%f_enabled))) then
            jtemp3 => BooleanUtil_jm_getInstance_0()
            jsc_N71156 = jtemp3%jm_getFromString_1(this%f_enabled)
            if (.not. jsc_N71156) then
                jsc_N71156 = (JR_compareTo(this%f_enabled, 'on') == 0)
            end if
            if (jsc_N71156) then
                jresult = .true.
                return
            end if
        end if
        jresult = .false.
        return
  end function

  recursive subroutine TableTag_jm_setTagHelperFactory_1(this, j_tagHelperFactoryInterface)
    class(TableTag), target :: this
    class(TagHelperFactoryInterface), target, optional :: j_tagHelperFactoryInterface
        this%f_tagHelperFactoryInterface => j_tagHelperFactoryInterface
  end subroutine

  recursive function TableTag_jm_getTagHelperFactoryInterface_0(this) result(jresult)
    class(TableTag), target :: this
    class(TagHelperFactoryInterface), pointer :: jresult
        jresult => this%f_tagHelperFactoryInterface
        return
  end function

  recursive subroutine TableTag_jm_setTagRequestHelperFactory_1(this, j_tagHelperFactoryInterface)
    class(TableTag), target :: this
    class(TagHelperFactoryInterface), target, optional :: j_tagHelperFactoryInterface
        this%f_tagRequestHelperFactoryInterface => j_tagHelperFactoryInterface
  end subroutine

  recursive function TableTag_jm_getTagRequestHelperFactoryInterface_0(this) result(jresult)
    class(TableTag), target :: this
    class(TagHelperFactoryInterface), pointer :: jresult
        jresult => this%f_tagRequestHelperFactoryInterface
        return
  end function

  recursive subroutine TableTag_jm_setCurrent_1(this, j_current)
    class(TableTag), target :: this
    integer(4), value :: j_current
        this%f_current = j_current
  end subroutine

  recursive function TableTag_jm_getCurrent_0(this) result(jresult)
    class(TableTag), target :: this
    integer(4) :: jresult
        jresult = this%f_current
        return
  end function

  recursive subroutine TableTag_jm_setTotal_1(this, j_total)
    class(TableTag), target :: this
    integer(4), value :: j_total
        this%f_total = j_total
  end subroutine

  recursive function TableTag_jm_getTotal_0(this) result(jresult)
    class(TableTag), target :: this
    integer(4) :: jresult
        jresult = this%f_total
        return
  end function

  recursive function TableTag_jm_drop_0(this) result(jresult)
    class(TableTag), target :: this
    character(len=:), allocatable :: jresult
    class(JObject), pointer :: j_anyType
    character(len=:), allocatable :: j_addressHelperClass
    class(Method), pointer :: j_method
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(TagHelperFactoryInterface), pointer :: jtemp4
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp4 => this%jm_getTagHelperFactoryInterface_0()
            j_anyType => jtemp4%jm_getInstance_2(this%jm_getPropertiesHashMap_0(), this%f_pageContext)
            j_addressHelperClass = JR_className(j_anyType)
            j_method => j_addressHelperClass%jm_getMethod_2('drop', null())
            j_result = JR_toString(j_method%jm_invoke_2(j_anyType, null()))
            jresult = j_result
            return
  end function

  recursive function TableTag_jm_create_0(this) result(jresult)
    class(TableTag), target :: this
    character(len=:), allocatable :: jresult
    class(JObject), pointer :: j_anyType
    character(len=:), allocatable :: j_addressHelperClass
    class(Method), pointer :: j_method
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(TagHelperFactoryInterface), pointer :: jtemp6
    class(LogConfigTypeFactory), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp6 => this%jm_getTagHelperFactoryInterface_0()
            j_anyType => jtemp6%jm_getInstance_2(this%jm_getPropertiesHashMap_0(), this%f_pageContext)
            j_addressHelperClass = JR_className(j_anyType)
            j_method => j_addressHelperClass%jm_getMethod_2('create', null())
            j_result = JR_toString(j_method%jm_invoke_2(j_anyType, null()))
            jresult = j_result
            return
  end function

  recursive function TableTag_jm_restore_0(this) result(jresult)
    class(TableTag), target :: this
    character(len=:), allocatable :: jresult
    class(JObject), pointer :: j_anyType
    character(len=:), allocatable :: j_addressHelperClass
    class(Method), pointer :: j_method
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(TagHelperFactoryInterface), pointer :: jtemp8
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
            jtemp8 => this%jm_getTagHelperFactoryInterface_0()
            j_anyType => jtemp8%jm_getInstance_2(this%jm_getPropertiesHashMap_0(), this%f_pageContext)
            j_addressHelperClass = JR_className(j_anyType)
            j_method => j_addressHelperClass%jm_getMethod_2('restore', null())
            j_result = JR_toString(j_method%jm_invoke_2(j_anyType, null()))
            jresult = j_result
            return
  end function

  recursive function TableTag_jm_backup_0(this) result(jresult)
    class(TableTag), target :: this
    character(len=:), allocatable :: jresult
    class(JObject), pointer :: j_anyType
    character(len=:), allocatable :: j_addressHelperClass
    class(Method), pointer :: j_method
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(TagHelperFactoryInterface), pointer :: jtemp10
    class(LogConfigTypeFactory), pointer :: jtemp11
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp10 => this%jm_getTagHelperFactoryInterface_0()
            j_anyType => jtemp10%jm_getInstance_2(this%jm_getPropertiesHashMap_0(), this%f_pageContext)
            j_addressHelperClass = JR_className(j_anyType)
            j_method => j_addressHelperClass%jm_getMethod_2('backup', null())
            j_result = JR_toString(j_method%jm_invoke_2(j_anyType, null()))
            jresult = j_result
            return
  end function

  recursive function TableTag_jm_insert_0(this) result(jresult)
    class(TableTag), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_helperClass
    class(Method), pointer :: j_method
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(LogConfigTypeFactory), pointer :: jtemp12
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_helperClass = JR_className(this%f_requestObject)
            j_method => j_helperClass%jm_getMethod_2('insert', null())
            j_result = JR_toString(j_method%jm_invoke_2(this%f_requestObject, null()))
            jresult = j_result
            return
  end function

  recursive function TableTag_jm_delete_0(this) result(jresult)
    class(TableTag), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_helperClass
    class(Method), pointer :: j_method
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(LogConfigTypeFactory), pointer :: jtemp13
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_helperClass = JR_className(this%f_requestObject)
            j_method => j_helperClass%jm_getMethod_2(this%f_commonStrings%f_delete, null())
            j_result = JR_toString(j_method%jm_invoke_2(this%f_requestObject, null()))
            jresult = j_result
            return
  end function

  recursive function TableTag_jm_update_0(this) result(jresult)
    class(TableTag), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_helperClass
    class(Method), pointer :: j_method
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(LogConfigTypeFactory), pointer :: jtemp14
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_helperClass = JR_className(this%f_requestObject)
            j_method => j_helperClass%jm_getMethod_2('update', null())
            j_result = JR_toString(j_method%jm_invoke_2(this%f_requestObject, null()))
            jresult = j_result
            return
  end function

  recursive function TableTag_jm_doStartTag_0(this) result(jresult)
    class(TableTag), target :: this
    integer(4) :: jresult
    class(HttpServletRequest), pointer :: j_request
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_output
    class(LogConfigTypeFactory), pointer :: jtemp15
    character(len=:), allocatable :: jtemp16
    class(TagHelperFactoryInterface), pointer :: jtemp17
    class(LogConfigTypeFactory), pointer :: jtemp18
    class(LogConfigTypeFactory), pointer :: jtemp19
    character(len=:), allocatable :: jtemp20
    class(TagHelperFactoryInterface), pointer :: jtemp21
    class(LogConfigTypeFactory), pointer :: jtemp22
    character(len=:), allocatable :: jtemp23
    character(len=:), allocatable :: jtemp24
    class(SqlStrings), pointer :: jtemp25
    character(len=:), allocatable :: jtemp26
    character(len=:), allocatable :: jtemp27
    character(len=:), allocatable :: jtemp28
    class(SqlStrings), pointer :: jtemp29
    class(TagHelperFactoryInterface), pointer :: jtemp30
    character(len=:), allocatable :: jtemp31
    character(len=:), allocatable :: jtemp32
    class(SqlStrings), pointer :: jtemp33
    character(len=:), allocatable :: jtemp34
    character(len=:), allocatable :: jtemp35
    character(len=:), allocatable :: jtemp36
    class(SqlStrings), pointer :: jtemp37
    character(len=:), allocatable :: jtemp38
    character(len=:), allocatable :: jtemp39
    character(len=:), allocatable :: jtemp40
    character(len=:), allocatable :: jtemp41
    character(len=:), allocatable :: jtemp42
    character(len=:), allocatable :: jtemp43
    character(len=:), allocatable :: jtemp44
    class(LogConfigTypeFactory), pointer :: jtemp45
    class(JObject), pointer :: jtemp46
    class(LogConfigTypeFactory), pointer :: jtemp47
    class(JObject), pointer :: jtemp48
    class(LogConfigTypeFactory), pointer :: jtemp49
    class(JObject), pointer :: jtemp50
    class(LogConfigTypeFactory), pointer :: jtemp51
    class(JObject), pointer :: jtemp52
    class(LogConfigTypeFactory), pointer :: jtemp53
    class(JObject), pointer :: jtemp54
    class(HashMap), pointer :: jtemp55
    class(HashMap), pointer :: jtemp56
    class(LogConfigTypeFactory), pointer :: jtemp57
    class(JObject), pointer :: jtemp58
    class(LogConfigTypeFactory), pointer :: jtemp59
    class(JObject), pointer :: jtemp60
    logical :: jsc_N75945
    logical :: jsc_N75949
    logical :: jsc_N75953
    logical :: jsc_N75957
    logical :: jsc_N76295
    logical :: jsc_N76458
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            associate (jstatic_N75116 => LogConfigTypes_jstatic_LOGGING())
            jtemp15 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N75116%jm_contains_1(jtemp15%f_JSPTAG)) then
                j_request => HttpServletRequest_jcast(this%f_pageContext%jm_getRequest_0())
                j_stringBuffer => StringMaker_jnew_0()
                jdiscardRef => j_stringBuffer%jm_append_1('TableTag Helper: ')
                jtemp17 => this%jm_getTagHelperFactoryInterface_0()
                jtemp16 = JR_className(jtemp17)
                jdiscardRef => j_stringBuffer%jm_append_1(jtemp16)
                jdiscardRef => j_stringBuffer%jm_append_1(' Request URI: ')
                jdiscardRef => j_stringBuffer%jm_append_1(j_request%jm_getRequestURI_0())
                call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, this%f_tagStrings%f_DO_START_TAG)
            end if
            end associate
            if (associated(this%jm_getTagRequestHelperFactoryInterface_0())) then
                associate (jstatic_N75630 => LogConfigTypes_jstatic_LOGGING())
                jtemp19 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N75630%jm_contains_1(jtemp19%f_JSPTAG)) then
                    jtemp21 => this%jm_getTagRequestHelperFactoryInterface_0()
                    jtemp20 = JR_className(jtemp21)
                    call this%f_logUtil%jm_putF_3(('TableTag RequestHelper: ' // jtemp20), this, this%f_tagStrings%f_DO_START_TAG)
                end if
                end associate
            else
                associate (jstatic_N75509 => LogConfigTypes_jstatic_LOGGING())
                jtemp18 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N75509%jm_contains_1(jtemp18%f_JSPTAG)) then
                    call this%f_logUtil%jm_putF_3('TableTag RequestHelper: null', this, this%f_tagStrings%f_DO_START_TAG)
                end if
                end associate
            end if
            associate (jstatic_N75779 => LogConfigTypes_jstatic_LOGGING())
            jtemp22 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N75779%jm_contains_1(jtemp22%f_JSPTAG)) then
                call this%f_logUtil%jm_putF_3(('TableTag this.getCommand(): ' // this%jm_getCommand_0()), this, this%f_tagStrings%f_DO_START_TAG)
            end if
            end associate
            if (this%jm_isEnabled_0()) then
                if (associated(this%jm_getCommand_0())) then
                    jtemp23 = this%jm_getCommand_0()
                    jsc_N75957 = (JR_compareTo(jtemp23, this%f_commonStrings%f_INSERT) == 0)
                    if (.not. jsc_N75957) then
                        jtemp24 = this%jm_getCommand_0()
                        jtemp25 => SqlStrings_jm_getInstance_0()
                        jsc_N75957 = (JR_compareTo(jtemp24, jtemp25%f_INSERT_INTO) == 0)
                    end if
                    jsc_N75953 = jsc_N75957
                    if (.not. jsc_N75953) then
                        jtemp26 = this%jm_getCommand_0()
                        jsc_N75953 = (JR_compareTo(jtemp26, this%f_commonStrings%f_DELETE) == 0)
                    end if
                    jsc_N75949 = jsc_N75953
                    if (.not. jsc_N75949) then
                        jtemp27 = this%jm_getCommand_0()
                        jsc_N75949 = (JR_compareTo(jtemp27, this%f_commonStrings%f_UPDATE) == 0)
                    end if
                    jsc_N75945 = jsc_N75949
                    if (.not. jsc_N75945) then
                        jtemp28 = this%jm_getCommand_0()
                        jtemp29 => SqlStrings_jm_getInstance_0()
                        jsc_N75945 = (JR_compareTo(jtemp28, jtemp29%f_UPDATE) == 0)
                    end if
                    if (jsc_N75945) then
                        jtemp30 => this%jm_getTagRequestHelperFactoryInterface_0()
                        this%f_requestObject => jtemp30%jm_getInstance_2(this%jm_getPropertiesHashMap_0(), this%f_pageContext)
                    end if
                    jtemp31 = this%jm_getCommand_0()
                    jsc_N76295 = (JR_compareTo(jtemp31, this%f_commonStrings%f_INSERT) == 0)
                    if (.not. jsc_N76295) then
                        jtemp32 = this%jm_getCommand_0()
                        jtemp33 => SqlStrings_jm_getInstance_0()
                        jsc_N76295 = (JR_compareTo(jtemp32, jtemp33%f_INSERT_INTO) == 0)
                    end if
                    if (jsc_N76295) then
                        jdiscardString = this%jm_insert_0()
                    else
                        jtemp34 = this%jm_getCommand_0()
                    if ((JR_compareTo(jtemp34, this%f_commonStrings%f_DELETE) == 0)) then
                        jdiscardString = this%jm_delete_0()
                    else
                        jtemp35 = this%jm_getCommand_0()
                    jsc_N76458 = (JR_compareTo(jtemp35, this%f_commonStrings%f_UPDATE) == 0)
                    if (.not. jsc_N76458) then
                        jtemp36 = this%jm_getCommand_0()
                        jtemp37 => SqlStrings_jm_getInstance_0()
                        jsc_N76458 = (JR_compareTo(jtemp36, jtemp37%f_UPDATE) == 0)
                    end if
                    if (jsc_N76458) then
                        jdiscardString = this%jm_update_0()
                    end if
                    end if
                    end if
                    jtemp38 = this%jm_getCommand_0()
                    if ((JR_compareTo(jtemp38, GLOBALS2_jstatic_BACKUP()) == 0)) then
                        j_output = this%jm_backup_0()
                        associate (jstatic_N78109 => LogConfigTypes_jstatic_LOGGING())
                        jtemp59 => LogConfigTypeFactory_jm_getInstance_0()
                        if (jstatic_N78109%jm_contains_1(jtemp59%f_JSPTAGEXTRAOUTPUT)) then
                            jtemp60 => this%f_pageContext%jm_getOut_0()
                            call jtemp60%jm_print_1((j_output // '<br />'))
                        end if
                        end associate
                        jresult = PropertiesTag_jstatic_SKIP_BODY()
                        return
                    else
                        jtemp39 = this%jm_getCommand_0()
                    if ((JR_compareTo(jtemp39, GLOBALS2_jstatic_RESTORE()) == 0)) then
                        jtemp55 => this%jm_getPropertiesHashMap_0()
                        jdiscardRef => jtemp55%jm_put_2('current', this%jm_getCurrent_0())
                        jtemp56 => this%jm_getPropertiesHashMap_0()
                        jdiscardRef => jtemp56%jm_put_2('total', this%jm_getTotal_0())
                        j_output = this%jm_restore_0()
                        associate (jstatic_N77938 => LogConfigTypes_jstatic_LOGGING())
                        jtemp57 => LogConfigTypeFactory_jm_getInstance_0()
                        if (jstatic_N77938%jm_contains_1(jtemp57%f_JSPTAGEXTRAOUTPUT)) then
                            jtemp58 => this%f_pageContext%jm_getOut_0()
                            call jtemp58%jm_print_1((j_output // '<br />'))
                        end if
                        end associate
                        jresult = PropertiesTag_jstatic_SKIP_BODY()
                        return
                    else
                        jtemp40 = this%jm_getCommand_0()
                    if ((JR_compareTo(jtemp40, this%f_commonStrings%f_DROP) == 0)) then
                        j_output = this%jm_drop_0()
                        associate (jstatic_N77685 => LogConfigTypes_jstatic_LOGGING())
                        jtemp53 => LogConfigTypeFactory_jm_getInstance_0()
                        if (jstatic_N77685%jm_contains_1(jtemp53%f_JSPTAGEXTRAOUTPUT)) then
                            jtemp54 => this%f_pageContext%jm_getOut_0()
                            call jtemp54%jm_print_1((j_output // '<br />'))
                        end if
                        end associate
                        jresult = PropertiesTag_jstatic_SKIP_BODY()
                        return
                    else
                        jtemp41 = this%jm_getCommand_0()
                    if ((JR_compareTo(jtemp41, this%f_commonStrings%f_CREATE) == 0)) then
                        j_output = this%jm_create_0()
                        associate (jstatic_N77514 => LogConfigTypes_jstatic_LOGGING())
                        jtemp51 => LogConfigTypeFactory_jm_getInstance_0()
                        if (jstatic_N77514%jm_contains_1(jtemp51%f_JSPTAGEXTRAOUTPUT)) then
                            jtemp52 => this%f_pageContext%jm_getOut_0()
                            call jtemp52%jm_print_1((j_output // '<br />'))
                        end if
                        end associate
                        jresult = PropertiesTag_jstatic_SKIP_BODY()
                        return
                    else
                        jtemp42 = this%jm_getCommand_0()
                    if ((JR_compareTo(jtemp42, this%f_commonStrings%f_INSERT) == 0)) then
                        j_output = this%jm_insert_0()
                        associate (jstatic_N77355 => LogConfigTypes_jstatic_LOGGING())
                        jtemp49 => LogConfigTypeFactory_jm_getInstance_0()
                        if (jstatic_N77355%jm_contains_1(jtemp49%f_JSPTAGEXTRAOUTPUT)) then
                            jtemp50 => this%f_pageContext%jm_getOut_0()
                            call jtemp50%jm_print_1((j_output // '<br />'))
                        end if
                        end associate
                    else
                        jtemp43 = this%jm_getCommand_0()
                    if ((JR_compareTo(jtemp43, this%f_commonStrings%f_DELETE) == 0)) then
                        j_output = this%jm_delete_0()
                        associate (jstatic_N77196 => LogConfigTypes_jstatic_LOGGING())
                        jtemp47 => LogConfigTypeFactory_jm_getInstance_0()
                        if (jstatic_N77196%jm_contains_1(jtemp47%f_JSPTAGEXTRAOUTPUT)) then
                            jtemp48 => this%f_pageContext%jm_getOut_0()
                            call jtemp48%jm_print_1((j_output // '<br />'))
                        end if
                        end associate
                    else
                        jtemp44 = this%jm_getCommand_0()
                    if ((JR_compareTo(jtemp44, this%f_commonStrings%f_UPDATE) == 0)) then
                        j_output = this%jm_update_0()
                        associate (jstatic_N77037 => LogConfigTypes_jstatic_LOGGING())
                        jtemp45 => LogConfigTypeFactory_jm_getInstance_0()
                        if (jstatic_N77037%jm_contains_1(jtemp45%f_JSPTAGEXTRAOUTPUT)) then
                            jtemp46 => this%f_pageContext%jm_getOut_0()
                            call jtemp46%jm_print_1((j_output // '<br />'))
                        end if
                        end associate
                    end if
                    end if
                    end if
                    end if
                    end if
                    end if
                    end if
                end if
            end if
            jresult = PropertiesTag_jstatic_EVAL_BODY_INCLUDE()
            return
  end function
end module TableTag_m

function TableTag_jnew_0_jext() result(this)
  use TableTag_m, only: JObject, TableTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => TableTag_jnew_0()
end function

