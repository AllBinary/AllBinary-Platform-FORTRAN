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
module AbFileUploadFactory_m
  use JR_m
  use ArrayList_m
  use List_m
  use AbFileItemFactory_m
  use LogUtil_m
  use CommonStrings_m
  use FileItemIterator_m
  use FileItemStream_m
  use FileItemUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use AbFileUpload_m
  use HttpFileUploadUtil_m
  use AbFileItem_m
  implicit none

  type, extends(JObject) :: AbFileUploadFactory
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_getFileItemStreamList_1 => AbFileUploadFactory_jm_getFileItemStreamList_1
    procedure :: jm_getFileItemList_1 => AbFileUploadFactory_jm_getFileItemList_1
  end type

  class(AbFileUploadFactory), pointer, save :: AbFileUploadFactory_jcell_instance => null()
  logical, save :: AbFileUploadFactory_jset_instance = .false.

contains

  function AbFileUploadFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AbFileUploadFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AbFileUploadFactory)
      jresult => object
    end select
  end function

  function AbFileUploadFactory_jstatic_instance() result(jresult)
    class(AbFileUploadFactory), pointer :: jresult
    if (.not. AbFileUploadFactory_jset_instance) then
      AbFileUploadFactory_jset_instance = .true.
      AbFileUploadFactory_jcell_instance => AbFileUploadFactory_jnew_0()
    end if
    jresult => AbFileUploadFactory_jcell_instance
  end function

  subroutine AbFileUploadFactory_jsetstatic_instance(jvalue)
    class(AbFileUploadFactory), target, optional :: jvalue
    AbFileUploadFactory_jset_instance = .true.
    if (present(jvalue)) then
      AbFileUploadFactory_jcell_instance => jvalue
    else
      AbFileUploadFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function AbFileUploadFactory_jnew_0() result(this)
    class(AbFileUploadFactory), pointer :: this
    allocate(this)
    this%jclass = 'AbFileUploadFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function AbFileUploadFactory_jm_getInstance_0() result(jresult)
    class(AbFileUploadFactory), pointer :: jresult
        jresult => AbFileUploadFactory_jstatic_instance()
        return
  end function

  recursive function AbFileUploadFactory_jm_getFileItemStreamList_1(this, j_httpServletRequest) result(jresult)
    class(AbFileUploadFactory), target :: this
    class(HttpServletRequest), target, optional :: j_httpServletRequest
    class(JObject), pointer :: jresult
    class(AbFileUpload), pointer :: j_fileUpload
    class(FileItemIterator), pointer :: j_iterator
    class(JObject), pointer :: j_items
    class(FileItemStream), pointer :: j_fileItemStream
    class(AbFileItem), pointer :: j_fileItem
    class(CommonStrings), pointer :: j_commonStrings
    class(FileItemUtil), pointer :: jtemp1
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
            j_fileUpload => AbFileUpload_jnew_1(AbFileItemFactory_jnew_0())
            j_iterator => j_fileUpload%jm_getItemIterator_1(j_httpServletRequest)
            j_items => ArrayList_jnew_0()
            do while (j_iterator%jm_hasNext_0())
                j_fileItemStream => j_iterator%jm_next_0()
                call HttpFileUploadUtil_jm_log_1(j_fileItemStream)
                jtemp1 => FileItemUtil_jm_getInstance_0()
                j_fileItem => AbFileItem_jnew_3(j_fileItemStream%jm_getName_0(), j_fileItemStream%jm_getFieldName_0(), jtemp1%jm_getBytes_1(j_fileItemStream))
                call j_items%jm_add_1(j_fileItem)
            end do
            jresult => j_items
            return
  end function

  recursive function AbFileUploadFactory_jm_getFileItemList_1(this, j_httpServletRequest) result(jresult)
    class(AbFileUploadFactory), target :: this
    class(HttpServletRequest), target, optional :: j_httpServletRequest
    class(JObject), pointer :: jresult
    class(AbFileUpload), pointer :: j_abFileUpload
    class(CommonStrings), pointer :: j_commonStrings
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
            j_abFileUpload => AbFileUpload_jnew_1(AbFileItemFactory_jnew_0())
            jresult => j_abFileUpload%jm_parseRequest_1(j_httpServletRequest)
            return
  end function
end module AbFileUploadFactory_m

