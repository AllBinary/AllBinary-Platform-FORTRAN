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
! package org.allbinary.logic.communication.http.request
module MultipartRequestParams_m
  use JR_m
  use HashMap_m
  use List_m
  use StdUtil_m
  use AbFileUploadFactory_m
  use LogUtil_m
  use StringValidationUtil_m
  use FileItem_m
  use InvalidContentTypeException_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use RequestParams_m
  implicit none

  type, extends(RequestParams) :: MultipartRequestParams
    logical :: f_special = .false.
  contains
    procedure :: jm_setSpecial_0 => MultipartRequestParams_jm_setSpecial_0
    procedure :: jm_processMultipartRequest_1 => MultipartRequestParams_jm_processMultipartRequest_1
    procedure :: jm_toHashMap_0 => MultipartRequestParams_jm_toHashMap_0
  end type


contains

  function MultipartRequestParams_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MultipartRequestParams), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MultipartRequestParams)
      jresult => object
    end select
  end function

  recursive function MultipartRequestParams_jnew_1(j_request) result(this)
    class(HttpServletRequest), target, optional :: j_request
    class(MultipartRequestParams), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'MultipartRequestParams'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_special = .false.
        continue ! super()
        call this%jm_processMultipartRequest_1(j_request)
  end function

  recursive function MultipartRequestParams_jnew_1b(j_pageContext) result(this)
    class(PageContext), target, optional :: j_pageContext
    class(MultipartRequestParams), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'MultipartRequestParams'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_special = .false.
        continue ! super()
        call this%jm_processMultipartRequest_1(HttpServletRequest_jcast(j_pageContext%jm_getRequest_0()))
  end function

  recursive subroutine MultipartRequestParams_jm_setSpecial_0(this)
    class(MultipartRequestParams), target :: this
        this%f_special = .true.
  end subroutine

  recursive subroutine MultipartRequestParams_jm_processMultipartRequest_1(this, j_request)
    class(MultipartRequestParams), target :: this
    class(HttpServletRequest), target, optional :: j_request
    class(HashMap), pointer :: j_specialRequest
    class(JObject), pointer :: j_multipartRequestList
    type(JRef), allocatable :: j_fileItemArray(:)
    integer(4) :: j_size
    class(FileItem), pointer :: j_fileItem
    character(len=:), allocatable :: j_name
    integer(4) :: j_index
    class(StdUtil), pointer :: jtemp1
    class(AbFileUploadFactory), pointer :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(StringValidationUtil), pointer :: jtemp4
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(LogConfigTypeFactory), pointer :: jtemp6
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
            jtemp1 => StdUtil_jm_getInstance_0()
            j_specialRequest => jtemp1%jm_createHashMap_0()
            jtemp2 => AbFileUploadFactory_jm_getInstance_0()
            j_multipartRequestList => jtemp2%jm_getFileItemStreamList_1(j_request)
            if (associated(j_multipartRequestList)) then
                associate (jstatic_N78939 => LogConfigTypes_jstatic_LOGGING())
                jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N78939%jm_contains_1(jtemp3%f_HTTPREQUEST)) then
                    call this%f_logUtil%jm_putF_3(('FileItem List Size: ' // JR_intString(j_multipartRequestList%jm_size_0())), this, 'processMultipartRequest()')
                end if
                end associate
                j_fileItemArray = j_multipartRequestList%jm_toArray_0()
                j_size = size(j_fileItemArray, 1)
                j_index = 0
                do while ((j_index < j_size))
                    j_fileItem => FileItem_jcast(j_fileItemArray((j_index) + 1)%v)
                    j_name = j_fileItem%jm_getName_0()
                    jtemp4 => StringValidationUtil_jm_getInstance_0()
                    if (jtemp4%jm_isEmpty_1(j_name)) then
                        jdiscardRef => j_specialRequest%jm_put_2(j_fileItem%jm_getFieldName_0(), j_fileItem%jm_getString_0())
                    else
                        jdiscardRef => j_specialRequest%jm_put_2(j_fileItem%jm_getFieldName_0(), j_fileItem)
                    end if
                    j_index = j_index + 1
                end do
                associate (jstatic_N79495 => LogConfigTypes_jstatic_LOGGING())
                jtemp5 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N79495%jm_contains_1(jtemp5%f_HTTPREQUEST)) then
                    call this%f_logUtil%jm_putF_3(('Special Request Data: ' // j_specialRequest%jm_toString_0()), this, 'processMultipartRequest()')
                end if
                end associate
                call this%jm_setSpecial_0()
                call this%jm_setMap_1(j_specialRequest)
            end if
  end subroutine

  recursive function MultipartRequestParams_jm_toHashMap_0(this) result(jresult)
    class(MultipartRequestParams), target :: this
    class(HashMap), pointer :: jresult
        if (this%f_special) then
            jresult => HashMap_jcast(this%jm_getMap_0())
            return
        else
            jresult => this%RequestParams%jm_toHashMap_0()
            return
        end if
  end function
end module MultipartRequestParams_m

