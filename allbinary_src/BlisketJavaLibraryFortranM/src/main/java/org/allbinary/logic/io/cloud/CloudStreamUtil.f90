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
! package org.allbinary.logic.io
module CloudStreamUtil_m
  use JR_m
  use InputStream_m
  use LogUtil_m
  use AbFile_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use AbFileInputStream_m
  use AbFileLocalInputStream_m
  implicit none

  type, extends(JObject) :: CloudStreamUtil
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_getFile_1 => CloudStreamUtil_jm_getFile_1
    procedure :: jm_getFileAnyWhere_1 => CloudStreamUtil_jm_getFileAnyWhere_1
    procedure :: jm_getFileLocal_1 => CloudStreamUtil_jm_getFileLocal_1
  end type

  class(CloudStreamUtil), pointer, save :: CloudStreamUtil_jcell_instance => null()
  logical, save :: CloudStreamUtil_jset_instance = .false.

contains

  function CloudStreamUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CloudStreamUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CloudStreamUtil)
      jresult => object
    end select
  end function

  function CloudStreamUtil_jstatic_instance() result(jresult)
    class(CloudStreamUtil), pointer :: jresult
    if (.not. CloudStreamUtil_jset_instance) then
      CloudStreamUtil_jset_instance = .true.
      CloudStreamUtil_jcell_instance => CloudStreamUtil_jnew_0()
    end if
    jresult => CloudStreamUtil_jcell_instance
  end function

  subroutine CloudStreamUtil_jsetstatic_instance(jvalue)
    class(CloudStreamUtil), target, optional :: jvalue
    CloudStreamUtil_jset_instance = .true.
    if (present(jvalue)) then
      CloudStreamUtil_jcell_instance => jvalue
    else
      CloudStreamUtil_jcell_instance => null()
    end if
  end subroutine

  function CloudStreamUtil_jnew_0() result(this)
    class(CloudStreamUtil), pointer :: this
    allocate(this)
    this%jclass = 'CloudStreamUtil'
    this%f_logUtil => LogUtil_jm_getInstance_0()
  end function

  recursive function CloudStreamUtil_jm_getInstance_0() result(jresult)
    class(CloudStreamUtil), pointer :: jresult
        jresult => CloudStreamUtil_jstatic_instance()
        return
  end function

  recursive function CloudStreamUtil_jm_getFile_1(this, j_file) result(jresult)
    class(CloudStreamUtil), target :: this
    class(AbFile), target, optional :: j_file
    class(InputStream), pointer :: jresult
    class(InputStream), pointer :: j_inputStream
    integer(4) :: j_available
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_inputStream => AbFileInputStream_jm_createFromAbFile_1(j_file)
        j_available = j_inputStream%jm_available_0()
        if ((j_available > 0)) then
            associate (jstatic_N70574 => LogConfigTypes_jstatic_LOGGING())
            jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N70574%jm_contains_1(jtemp1%f_VIEW)) then
                call this%f_logUtil%jm_putF_3(('Cloud File Bytes: ' // JR_intString(j_available)), this, 'processRequest()')
            end if
            end associate
        end if
        jresult => j_inputStream
        return
  end function

  recursive function CloudStreamUtil_jm_getFileAnyWhere_1(this, j_file) result(jresult)
    class(CloudStreamUtil), target :: this
    class(AbFile), target, optional :: j_file
    class(InputStream), pointer :: jresult
    class(InputStream), pointer :: j_inputStream
    integer(4) :: j_available
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_inputStream => AbFileLocalInputStream_jnew_1(j_file)
        j_available = j_inputStream%jm_available_0()
        if ((j_available > 0)) then
            associate (jstatic_N71100 => LogConfigTypes_jstatic_LOGGING())
            jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N71100%jm_contains_1(jtemp3%f_VIEW)) then
                call this%f_logUtil%jm_putF_3(('Local File Bytes: ' // JR_intString(j_available)), this, 'processRequest()')
            end if
            end associate
        else
            j_inputStream => AbFileInputStream_jm_createFromAbFile_1(j_file)
            j_available = j_inputStream%jm_available_0()
            if ((j_available > 0)) then
                associate (jstatic_N70978 => LogConfigTypes_jstatic_LOGGING())
                jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N70978%jm_contains_1(jtemp2%f_VIEWERROR)) then
                    call this%f_logUtil%jm_putF_3(('Cloud File Bytes: ' // JR_intString(j_available)), this, 'processRequest()')
                end if
                end associate
            end if
        end if
        jresult => j_inputStream
        return
  end function

  recursive function CloudStreamUtil_jm_getFileLocal_1(this, j_file) result(jresult)
    class(CloudStreamUtil), target :: this
    class(AbFile), target, optional :: j_file
    class(InputStream), pointer :: jresult
    class(InputStream), pointer :: j_inputStream
    integer(4) :: j_available
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_inputStream => AbFileLocalInputStream_jnew_1(j_file)
        j_available = j_inputStream%jm_available_0()
        if ((j_available > 0)) then
            associate (jstatic_N71402 => LogConfigTypes_jstatic_LOGGING())
            jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N71402%jm_contains_1(jtemp4%f_VIEW)) then
                call this%f_logUtil%jm_putF_3(('Local File Bytes: ' // JR_intString(j_available)), this, 'processRequest()')
            end if
            end associate
        end if
        jresult => j_inputStream
        return
  end function
end module CloudStreamUtil_m

