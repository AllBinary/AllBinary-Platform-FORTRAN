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
! package org.allbinary.business.user.quoterequest
module QuoteRequest_m
  use JR_m
  use Calendar_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use EntryData_m
  use QuoteRequestData_m
  use UserData_m
  use QuoteRequestIdGenerator_m
  use StdUtil_m
  use LogUtil_m
  use AbSqlData_m
  use StringMaker_m
  use StringUtil_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Long_m
  use Boolean_m
  use Long_m
  implicit none

  type, extends(JObject) :: QuoteRequest
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    character(len=:), allocatable :: f_id
    character(len=:), allocatable :: f_userName
    character(len=:), allocatable :: f_projectInfo
    character(len=:), allocatable :: f_userComments
    character(len=:), allocatable :: f_budget
    character(len=:), allocatable :: f_timeFrame
    character(len=:), allocatable :: f_comments
  contains
    procedure :: jm_isValid_0 => QuoteRequest_jm_isValid_0
    procedure :: jm_validationInfo_0 => QuoteRequest_jm_validationInfo_0
    procedure :: jm_toVector_0 => QuoteRequest_jm_toVector_0
    procedure :: jm_toHashMap_0 => QuoteRequest_jm_toHashMap_0
    procedure :: jm_setUserName_1 => QuoteRequest_jm_setUserName_1
    procedure :: jm_setProjectInfo_1 => QuoteRequest_jm_setProjectInfo_1
    procedure :: jm_setUserComments_1 => QuoteRequest_jm_setUserComments_1
    procedure :: jm_setBudget_1 => QuoteRequest_jm_setBudget_1
    procedure :: jm_setTimeFrame_1 => QuoteRequest_jm_setTimeFrame_1
    procedure :: jm_setComments_1 => QuoteRequest_jm_setComments_1
    procedure :: jm_getUserName_0 => QuoteRequest_jm_getUserName_0
    procedure :: jm_getProjectInfo_0 => QuoteRequest_jm_getProjectInfo_0
    procedure :: jm_getUserComments_0 => QuoteRequest_jm_getUserComments_0
    procedure :: jm_getBudget_0 => QuoteRequest_jm_getBudget_0
    procedure :: jm_getTimeFrame_0 => QuoteRequest_jm_getTimeFrame_0
    procedure :: jm_getComments_0 => QuoteRequest_jm_getComments_0
  end type


contains

  function QuoteRequest_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(QuoteRequest), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (QuoteRequest)
      jresult => object
    end select
  end function

  recursive function QuoteRequest_jnew_2(j_userName, j_request) result(this)
    character(len=*), intent(in) :: j_userName
    class(HttpServletRequest), target, optional :: j_request
    class(QuoteRequest), pointer :: this
    class(QuoteRequestData), pointer :: j_quoteRequestData
    class(QuoteRequestIdGenerator), pointer :: jtemp1
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'QuoteRequest'
    this%f_id = ''
    this%f_userName = ''
    this%f_projectInfo = ''
    this%f_userComments = ''
    this%f_budget = ''
    this%f_timeFrame = ''
    this%f_comments = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    
    
    
    
    
        j_quoteRequestData => QuoteRequestData_jm_getInstance_0()
        jtemp1 => QuoteRequestIdGenerator_jnew_0()
        this%f_id = jtemp1%jm_getNext_0()
        call this%jm_setUserName_1(j_userName)
        call this%jm_setProjectInfo_1(JR_toString(j_request%jm_getParameter_1(j_quoteRequestData%f_PROJECT_INFO)))
        call this%jm_setUserComments_1(JR_toString(j_request%jm_getParameter_1(j_quoteRequestData%f_CUSTOMER_COMMENTS)))
        call this%jm_setBudget_1(JR_toString(j_request%jm_getParameter_1(j_quoteRequestData%f_BUDGET)))
        call this%jm_setTimeFrame_1(JR_toString(j_request%jm_getParameter_1(j_quoteRequestData%f_TIMEFRAME)))
        call this%jm_setComments_1(JR_toString(j_request%jm_getParameter_1(j_quoteRequestData%f_COMMENTS)))
        associate (jstatic_N72813 => LogConfigTypes_jstatic_LOGGING())
        jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N72813%jm_contains_1(jtemp2%f_TAGHELPER)) then
            call this%f_logUtil%jm_putF_3(('Created with: ' // JR_toString(this%jm_toHashMap_0())), this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
  end function

  recursive function QuoteRequest_jnew_1(j_hashMap) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(QuoteRequest), pointer :: this
    class(QuoteRequestData), pointer :: j_quoteRequestData
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'QuoteRequest'
    this%f_id = ''
    this%f_userName = ''
    this%f_projectInfo = ''
    this%f_userComments = ''
    this%f_budget = ''
    this%f_timeFrame = ''
    this%f_comments = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    
    
    
    
    
        j_quoteRequestData => QuoteRequestData_jm_getInstance_0()
        this%f_id = JR_toString(j_hashMap%jm_get_1(j_quoteRequestData%f_ID))
        call this%jm_setUserName_1(JR_toString(j_hashMap%jm_get_1(UserData_jstatic_USERNAME())))
        call this%jm_setProjectInfo_1(JR_toString(j_hashMap%jm_get_1(j_quoteRequestData%f_PROJECT_INFO)))
        call this%jm_setUserComments_1(JR_toString(j_hashMap%jm_get_1(j_quoteRequestData%f_CUSTOMER_COMMENTS)))
        call this%jm_setBudget_1(JR_toString(j_hashMap%jm_get_1(j_quoteRequestData%f_BUDGET)))
        call this%jm_setTimeFrame_1(JR_toString(j_hashMap%jm_get_1(j_quoteRequestData%f_TIMEFRAME)))
        call this%jm_setComments_1(JR_toString(j_hashMap%jm_get_1(j_quoteRequestData%f_COMMENTS)))
        associate (jstatic_N73513 => LogConfigTypes_jstatic_LOGGING())
        jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N73513%jm_contains_1(jtemp3%f_TAGHELPER)) then
            call this%f_logUtil%jm_putF_3(('Created with: ' // JR_toString(this%jm_toHashMap_0())), this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
  end function

  recursive function QuoteRequest_jm_isValid_0(this) result(jresult)
    class(QuoteRequest), target :: this
    logical :: jresult
    logical :: j_valid
    class(LogConfigTypeFactory), pointer :: jtemp4
    logical :: jsc_N73740
    logical :: jsc_N73744
    logical :: jsc_N73869
    logical :: jsc_N73873
    logical :: jsc_N74010
    logical :: jsc_N74014
    logical :: jsc_N74151
    logical :: jsc_N74155
    logical :: jsc_N74292
    logical :: jsc_N74296
    logical :: jsc_N74433
    logical :: jsc_N74437
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_valid = .true.
            jsc_N73744 = .false.
            if (.not. jsc_N73744) then
                jsc_N73744 = (len(this%f_userName) < 4)
            end if
            jsc_N73740 = jsc_N73744
            if (.not. jsc_N73740) then
                jsc_N73740 = (len(this%f_userName) > 250)
            end if
            if (jsc_N73740) then
                j_valid = .false.
            end if
            jsc_N73873 = .false.
            if (.not. jsc_N73873) then
                jsc_N73873 = (len(this%f_projectInfo) < 0)
            end if
            jsc_N73869 = jsc_N73873
            if (.not. jsc_N73869) then
                jsc_N73869 = (len(this%f_projectInfo) > AbSqlData_jstatic_MAXBLOB())
            end if
            if (jsc_N73869) then
                j_valid = .false.
            end if
            jsc_N74014 = .false.
            if (.not. jsc_N74014) then
                jsc_N74014 = (len(this%f_userComments) < 0)
            end if
            jsc_N74010 = jsc_N74014
            if (.not. jsc_N74010) then
                jsc_N74010 = (len(this%f_userComments) > AbSqlData_jstatic_MAXBLOB())
            end if
            if (jsc_N74010) then
                j_valid = .false.
            end if
            jsc_N74155 = .false.
            if (.not. jsc_N74155) then
                jsc_N74155 = (len(this%f_budget) < 0)
            end if
            jsc_N74151 = jsc_N74155
            if (.not. jsc_N74151) then
                jsc_N74151 = (len(this%f_budget) > AbSqlData_jstatic_MAXBLOB())
            end if
            if (jsc_N74151) then
                j_valid = .false.
            end if
            jsc_N74296 = .false.
            if (.not. jsc_N74296) then
                jsc_N74296 = (len(this%f_timeFrame) < 0)
            end if
            jsc_N74292 = jsc_N74296
            if (.not. jsc_N74292) then
                jsc_N74292 = (len(this%f_timeFrame) > AbSqlData_jstatic_MAXBLOB())
            end if
            if (jsc_N74292) then
                j_valid = .false.
            end if
            jsc_N74437 = .false.
            if (.not. jsc_N74437) then
                jsc_N74437 = (len(this%f_comments) < 0)
            end if
            jsc_N74433 = jsc_N74437
            if (.not. jsc_N74433) then
                jsc_N74433 = (len(this%f_comments) > AbSqlData_jstatic_MAXBLOB())
            end if
            if (jsc_N74433) then
                j_valid = .false.
            end if
            jresult = j_valid
            return
  end function

  recursive function QuoteRequest_jm_validationInfo_0(this) result(jresult)
    class(QuoteRequest), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(LogConfigTypeFactory), pointer :: jtemp5
    logical :: jsc_N74839
    logical :: jsc_N74843
    logical :: jsc_N74962
    logical :: jsc_N74966
    logical :: jsc_N75127
    logical :: jsc_N75131
    logical :: jsc_N75292
    logical :: jsc_N75296
    logical :: jsc_N75457
    logical :: jsc_N75461
    logical :: jsc_N75622
    logical :: jsc_N75626
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_stringBuffer => StringMaker_jnew_0()
            jsc_N74843 = .false.
            if (.not. jsc_N74843) then
                jsc_N74843 = (len(this%f_userName) < 4)
            end if
            jsc_N74839 = jsc_N74843
            if (.not. jsc_N74839) then
                jsc_N74839 = (len(this%f_userName) > 250)
            end if
            if (jsc_N74839) then
                jdiscardRef => j_stringBuffer%jm_append_1('Please enter a User Name with more than 4 characters.<br>')
            end if
            jsc_N74966 = .false.
            if (.not. jsc_N74966) then
                jsc_N74966 = (len(this%f_projectInfo) < 0)
            end if
            jsc_N74962 = jsc_N74966
            if (.not. jsc_N74962) then
                jsc_N74962 = (len(this%f_projectInfo) > AbSqlData_jstatic_MAXBLOB())
            end if
            if (jsc_N74962) then
                jdiscardRef => j_stringBuffer%jm_append_1((('Please enter Project Info with less than ' // JR_intString(AbSqlData_jstatic_MAXBLOB())) // ' characters.<br>'))
            end if
            jsc_N75131 = .false.
            if (.not. jsc_N75131) then
                jsc_N75131 = (len(this%f_userComments) < 0)
            end if
            jsc_N75127 = jsc_N75131
            if (.not. jsc_N75127) then
                jsc_N75127 = (len(this%f_userComments) > AbSqlData_jstatic_MAXBLOB())
            end if
            if (jsc_N75127) then
                jdiscardRef => j_stringBuffer%jm_append_1((('Please enter User Comments with less than ' // JR_intString(AbSqlData_jstatic_MAXBLOB())) // ' characters.<br>'))
            end if
            jsc_N75296 = .false.
            if (.not. jsc_N75296) then
                jsc_N75296 = (len(this%f_budget) < 0)
            end if
            jsc_N75292 = jsc_N75296
            if (.not. jsc_N75292) then
                jsc_N75292 = (len(this%f_budget) > AbSqlData_jstatic_MAXBLOB())
            end if
            if (jsc_N75292) then
                jdiscardRef => j_stringBuffer%jm_append_1((('Please enter Budget with less than ' // JR_intString(AbSqlData_jstatic_MAXBLOB())) // ' characters.<br>'))
            end if
            jsc_N75461 = .false.
            if (.not. jsc_N75461) then
                jsc_N75461 = (len(this%f_timeFrame) < 0)
            end if
            jsc_N75457 = jsc_N75461
            if (.not. jsc_N75457) then
                jsc_N75457 = (len(this%f_timeFrame) > AbSqlData_jstatic_MAXBLOB())
            end if
            if (jsc_N75457) then
                jdiscardRef => j_stringBuffer%jm_append_1((('Please enter time frame with less than ' // JR_intString(AbSqlData_jstatic_MAXBLOB())) // ' characters.<br>'))
            end if
            jsc_N75626 = .false.
            if (.not. jsc_N75626) then
                jsc_N75626 = (len(this%f_comments) < 0)
            end if
            jsc_N75622 = jsc_N75626
            if (.not. jsc_N75622) then
                jsc_N75622 = (len(this%f_comments) > AbSqlData_jstatic_MAXBLOB())
            end if
            if (jsc_N75622) then
                jdiscardRef => j_stringBuffer%jm_append_1((('Please enter comments with less than ' // JR_intString(AbSqlData_jstatic_MAXBLOB())) // ' characters.<br>'))
            end if
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function QuoteRequest_jm_toVector_0(this) result(jresult)
    class(QuoteRequest), target :: this
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_values
    class(Calendar), pointer :: j_calendar
    character(len=:), allocatable :: j_time
    integer(8) :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_values => BasicArrayListD_jnew_0()
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_id))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_userName))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_projectInfo))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_userComments))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_budget))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_timeFrame))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(this%f_comments))
        j_calendar => Calendar_jm_getInstance_0()
        jtemp6 = j_calendar%jm_getTimeInMillis_0()
        j_time = jtemp6%jm_toString_0()
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(j_time))
        jdiscardBoolean = j_values%jm_add_1(JR_boxString(j_time))
        jresult => j_values
        return
  end function

  recursive function QuoteRequest_jm_toHashMap_0(this) result(jresult)
    class(QuoteRequest), target :: this
    class(HashMap), pointer :: jresult
    class(QuoteRequestData), pointer :: j_quoteRequestData
    class(HashMap), pointer :: j_values
    class(Calendar), pointer :: j_calendar
    character(len=:), allocatable :: j_time
    class(StdUtil), pointer :: jtemp7
    integer(8) :: jtemp8
    class(EntryData), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_quoteRequestData => QuoteRequestData_jm_getInstance_0()
        jtemp7 => StdUtil_jm_getInstance_0()
        j_values => jtemp7%jm_createHashMap_0()
        jdiscardRef => j_values%jm_put_2(UserData_jstatic_USERNAME(), this%f_userName)
        jdiscardRef => j_values%jm_put_2(j_quoteRequestData%f_PROJECT_INFO, this%f_projectInfo)
        jdiscardRef => j_values%jm_put_2(j_quoteRequestData%f_CUSTOMER_COMMENTS, this%f_userComments)
        jdiscardRef => j_values%jm_put_2(j_quoteRequestData%f_BUDGET, this%f_budget)
        jdiscardRef => j_values%jm_put_2(j_quoteRequestData%f_TIMEFRAME, this%f_timeFrame)
        jdiscardRef => j_values%jm_put_2(j_quoteRequestData%f_COMMENTS, this%f_comments)
        j_calendar => Calendar_jm_getInstance_0()
        jtemp8 = j_calendar%jm_getTimeInMillis_0()
        j_time = jtemp8%jm_toString_0()
        jtemp9 => EntryData_jm_getInstance_0()
        jdiscardRef => j_values%jm_put_2(jtemp9%f_LASTMODIFIED, j_time)
        jresult => j_values
        return
  end function

  recursive subroutine QuoteRequest_jm_setUserName_1(this, j_value)
    class(QuoteRequest), target :: this
    character(len=*), intent(in) :: j_value
        this%f_userName = j_value
  end subroutine

  recursive subroutine QuoteRequest_jm_setProjectInfo_1(this, j_value)
    class(QuoteRequest), target :: this
    character(len=*), intent(in) :: j_value
        this%f_projectInfo = j_value
  end subroutine

  recursive subroutine QuoteRequest_jm_setUserComments_1(this, j_value)
    class(QuoteRequest), target :: this
    character(len=*), intent(in) :: j_value
        this%f_userComments = j_value
  end subroutine

  recursive subroutine QuoteRequest_jm_setBudget_1(this, j_value)
    class(QuoteRequest), target :: this
    character(len=*), intent(in) :: j_value
        this%f_budget = j_value
  end subroutine

  recursive subroutine QuoteRequest_jm_setTimeFrame_1(this, j_value)
    class(QuoteRequest), target :: this
    character(len=*), intent(in) :: j_value
        this%f_timeFrame = j_value
  end subroutine

  recursive subroutine QuoteRequest_jm_setComments_1(this, j_value)
    class(QuoteRequest), target :: this
    character(len=*), intent(in) :: j_value
    class(StringUtil), pointer :: j_stringUtil
        this%f_comments = j_value
        j_stringUtil => StringUtil_jm_getInstance_0()
        if (.false.) then
            this%f_comments = j_stringUtil%f_EMPTY_STRING
        end if
  end subroutine

  recursive function QuoteRequest_jm_getUserName_0(this) result(jresult)
    class(QuoteRequest), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_userName
        return
  end function

  recursive function QuoteRequest_jm_getProjectInfo_0(this) result(jresult)
    class(QuoteRequest), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_projectInfo
        return
  end function

  recursive function QuoteRequest_jm_getUserComments_0(this) result(jresult)
    class(QuoteRequest), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_userComments
        return
  end function

  recursive function QuoteRequest_jm_getBudget_0(this) result(jresult)
    class(QuoteRequest), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_budget
        return
  end function

  recursive function QuoteRequest_jm_getTimeFrame_0(this) result(jresult)
    class(QuoteRequest), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_timeFrame
        return
  end function

  recursive function QuoteRequest_jm_getComments_0(this) result(jresult)
    class(QuoteRequest), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_comments
        return
  end function
end module QuoteRequest_m

