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
! package org.allbinary.logic.communication.http.file.upload
module HttpFileUploadUtil_m
  use JR_m
  use LogUtil_m
  use ClassUtil_m
  use StringMaker_m
  use CommonSeps_m
  use FileItem_m
  use FileItemStream_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(JObject) :: HttpFileUploadUtil
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_isValid_1 => HttpFileUploadUtil_jm_isValid_1
  end type

  class(HttpFileUploadUtil), pointer, save :: HttpFileUploadUtil_jcell_instance => null()
  logical, save :: HttpFileUploadUtil_jset_instance = .false.

contains

  function HttpFileUploadUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(HttpFileUploadUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (HttpFileUploadUtil)
      jresult => object
    end select
  end function

  function HttpFileUploadUtil_jstatic_instance() result(jresult)
    class(HttpFileUploadUtil), pointer :: jresult
    if (.not. HttpFileUploadUtil_jset_instance) then
      HttpFileUploadUtil_jset_instance = .true.
      HttpFileUploadUtil_jcell_instance => HttpFileUploadUtil_jnew_0()
    end if
    jresult => HttpFileUploadUtil_jcell_instance
  end function

  subroutine HttpFileUploadUtil_jsetstatic_instance(jvalue)
    class(HttpFileUploadUtil), target, optional :: jvalue
    HttpFileUploadUtil_jset_instance = .true.
    if (present(jvalue)) then
      HttpFileUploadUtil_jcell_instance => jvalue
    else
      HttpFileUploadUtil_jcell_instance => null()
    end if
  end subroutine

  recursive function HttpFileUploadUtil_jnew_0() result(this)
    class(HttpFileUploadUtil), pointer :: this
    allocate(this)
    this%jclass = 'HttpFileUploadUtil'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function HttpFileUploadUtil_jm_getInstance_0() result(jresult)
    class(HttpFileUploadUtil), pointer :: jresult
        jresult => HttpFileUploadUtil_jstatic_instance()
        return
  end function

  recursive function HttpFileUploadUtil_jm_isValid_1(this, j_anyType) result(jresult)
    class(HttpFileUploadUtil), target :: this
    class(JObject), target, optional :: j_anyType
    logical :: jresult
    class(CommonSeps), pointer :: jtemp1
        if ((present(j_anyType) .and. (.not. ((JR_className(j_anyType) == 'String'))))) then
            if ((JR_className(j_anyType) == 'FileItem')) then
                jresult = .true.
                return
            else
                jtemp1 => CommonSeps_jm_getInstance_0()
                error stop JR_toString(JR_newJObject('Exception'))
            end if
        end if
        jresult = .false.
        return
  end function

  recursive subroutine HttpFileUploadUtil_jm_log_1(j_fileItem)
    class(FileItemStream), target, optional :: j_fileItem
    class(LogUtil), pointer :: j_logUtil
    class(StringMaker), pointer :: j_stringBuffer
    class(CommonSeps), pointer :: j_commonSeps
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_logUtil => LogUtil_jm_getInstance_0()
        j_stringBuffer => StringMaker_jnew_0()
        j_commonSeps => CommonSeps_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1('FileItem Log:')
        jdiscardRef => j_stringBuffer%jm_append_1(j_commonSeps%f_NEW_LINE)
        jdiscardRef => j_stringBuffer%jm_append_1('Content Type:')
        jdiscardRef => j_stringBuffer%jm_append_1(j_fileItem%jm_getContentType_0())
        jdiscardRef => j_stringBuffer%jm_append_1(j_commonSeps%f_NEW_LINE)
        jdiscardRef => j_stringBuffer%jm_append_1('Field Name:')
        jdiscardRef => j_stringBuffer%jm_append_1(j_fileItem%jm_getFieldName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(j_commonSeps%f_NEW_LINE)
        jdiscardRef => j_stringBuffer%jm_append_1('Name:')
        jdiscardRef => j_stringBuffer%jm_append_1(j_fileItem%jm_getName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(j_commonSeps%f_NEW_LINE)
        jdiscardRef => j_stringBuffer%jm_append_1('Size:')
        jdiscardRef => j_stringBuffer%jm_append_1(' Not Calculated Yet')
        associate (jstatic_N69182 => LogConfigTypes_jstatic_LOGGING())
        jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N69182%jm_contains_1(jtemp2%f_HTTP)) then
            call j_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), HttpFileUploadUtil_jm_getInstance_0(), 'log()')
        end if
        end associate
  end subroutine

  recursive subroutine HttpFileUploadUtil_jm_log_1b(j_fileItem)
    class(FileItem), target, optional :: j_fileItem
    class(LogUtil), pointer :: j_logUtil
    class(StringMaker), pointer :: j_stringBuffer
    class(CommonSeps), pointer :: j_commonSeps
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_logUtil => LogUtil_jm_getInstance_0()
        j_stringBuffer => StringMaker_jnew_0()
        j_commonSeps => CommonSeps_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1('FileItem Log:')
        jdiscardRef => j_stringBuffer%jm_append_1(j_commonSeps%f_NEW_LINE)
        jdiscardRef => j_stringBuffer%jm_append_1('Content Type:')
        jdiscardRef => j_stringBuffer%jm_append_1(j_fileItem%jm_getContentType_0())
        jdiscardRef => j_stringBuffer%jm_append_1(j_commonSeps%f_NEW_LINE)
        jdiscardRef => j_stringBuffer%jm_append_1('Field Name:')
        jdiscardRef => j_stringBuffer%jm_append_1(j_fileItem%jm_getFieldName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(j_commonSeps%f_NEW_LINE)
        jdiscardRef => j_stringBuffer%jm_append_1('Name:')
        jdiscardRef => j_stringBuffer%jm_append_1(j_fileItem%jm_getName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(j_commonSeps%f_NEW_LINE)
        jdiscardRef => j_stringBuffer%jm_append_1('Size:')
        jdiscardRef => j_stringBuffer%jm_appendlong_1(int(j_fileItem%jm_getSize_0(), 8))
        associate (jstatic_N69948 => LogConfigTypes_jstatic_LOGGING())
        jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N69948%jm_contains_1(jtemp3%f_HTTPREQUEST)) then
            call j_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), HttpFileUploadUtil_jm_getInstance_0(), 'log()')
        end if
        end associate
  end subroutine
end module HttpFileUploadUtil_m

