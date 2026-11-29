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
! package org.allbinary.logic.system.security.licensing
module LicenseClientAndServerTest_m
  use JR_m
  use File_m
  use FileReader_m
  use LineNumberReader_m
  use StringMaker_m
  use LicenseInitInfo_m
  use LicenseInitInfoUtil_m
  use LogUtil_m
  use XmlRpcAbeLicenseRetrievalClient_m
  use PATH_GLOBALS_m
  use BasicArrayList_m
  use CommonStrings_m
  use BasicArrayListD_m
  use PrintLicenseInitInfo_m
  use AbeClientInformationInterfaceFactory_m
  use AbeClientInformationInterface_m
  use AbeLicenseInterface_m
  implicit none

  type, extends(JObject) :: LicenseClientAndServerTest
    class(LogUtil), pointer :: f_logUtil => null()
    class(BasicArrayList), pointer :: f_vector => null()
  contains
    procedure :: jm_test_0 => LicenseClientAndServerTest_jm_test_0
  end type


contains

  function LicenseClientAndServerTest_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LicenseClientAndServerTest), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LicenseClientAndServerTest)
      jresult => object
    end select
  end function

  recursive function LicenseClientAndServerTest_jnew_1(j_options) result(this)
    type(JString) :: j_options(:)
    class(LicenseClientAndServerTest), pointer :: this
    integer(4) :: j_index
    class(File), pointer :: j_file
    class(FileReader), pointer :: j_reader
    class(LineNumberReader), pointer :: j_lineNumberReader
    class(LicenseInitInfoUtil), pointer :: jtemp1
    class(PATH_GLOBALS), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'LicenseClientAndServerTest'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_vector => BasicArrayListD_jnew_0()
        jtemp2 => PATH_GLOBALS_jm_getInstance_0()
        jtemp1 => LicenseInitInfoUtil_jm_getInstance_0()
        call jtemp1%jm_setFilePath_1((PrintLicenseInitInfo_jstatic_PATH() // jtemp2%f_INIT_PATH))
        j_index = 1
        do while ((j_index < size(j_options, 1)))
            jdiscardBoolean = this%f_vector%jm_add_1(JR_boxString(j_options((j_index) + 1)%v))
            j_index = j_index + 1
        end do
        if ((size(j_options, 1) < 2)) then
            j_file => File_jnew_1((PrintLicenseInitInfo_jstatic_PATH() // 'testlicenseservers.txt'))
            j_reader => FileReader_jnew_1(j_file)
            j_lineNumberReader => LineNumberReader_jnew_1(j_reader)
            do while (j_lineNumberReader%jm_ready_0())
                jdiscardBoolean = this%f_vector%jm_add_1(j_lineNumberReader%jm_readLine_0())
            end do
        end if
  end function

  recursive subroutine LicenseClientAndServerTest_jm_test_0(this)
    class(LicenseClientAndServerTest), target :: this
    class(StringMaker), pointer :: j_stringBuffer
    class(BasicArrayList), pointer :: j_list
    character(len=:), allocatable :: j_TESTING
    character(len=:), allocatable :: j_PROCESSING
    character(len=:), allocatable :: j_END
    character(len=:), allocatable :: j_RESULT
    integer(4) :: j_size
    character(len=:), allocatable :: j_serverName
    class(LicenseInitInfo), pointer :: j_licenseInitInfo
    class(AbeClientInformationInterface), pointer :: j_abeClientInformation
    class(XmlRpcAbeLicenseRetrievalClient), pointer :: j_xmlRpcAbeLicenseClient
    class(AbeLicenseInterface), pointer :: j_abeLicenseInterface
    integer(4) :: j_index
    class(LicenseInitInfoUtil), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        continue ! try
            j_list => BasicArrayListD_jnew_0()
            j_TESTING = 'Testing with new licence:<br/>'
            j_PROCESSING = 'Processing: <br/>'
            j_END = '<br/>End<br/>'
            j_RESULT = 'Test Result: '
            j_size = this%f_vector%jm_size_0()
            j_index = 0
            do while ((j_index < j_size))
                jdiscardRef => j_stringBuffer%jm_append_1(j_TESTING)
                j_serverName = JR_toString(this%f_vector%jm_get_1(j_index))
                continue ! try
                    j_licenseInitInfo => LicenseInitInfo_jnew_0()
                    call j_licenseInitInfo%jm_addServer_1(j_serverName)
                    jtemp3 => LicenseInitInfoUtil_jm_getInstance_0()
                    call jtemp3%jm_write_1(j_licenseInitInfo)
                    j_abeClientInformation => AbeClientInformationInterfaceFactory_jm_getInstance_0()
                    j_xmlRpcAbeLicenseClient => XmlRpcAbeLicenseRetrievalClient_jnew_1(j_abeClientInformation)
                    j_abeLicenseInterface => AbeLicenseInterface_jcast(j_xmlRpcAbeLicenseClient%jm_get_1(null()))
                    if (associated(j_abeLicenseInterface)) then
                        jdiscardRef => j_stringBuffer%jm_append_1(j_PROCESSING)
                        jdiscardRef => j_stringBuffer%jm_append_1(j_abeLicenseInterface%jm_toString_0())
                    end if
                    jdiscardRef => j_stringBuffer%jm_append_1(j_END)
                    call this%f_logUtil%jm_putF_3((j_RESULT // j_stringBuffer%jm_toString_0()), this, 'test')
                    jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
                j_index = j_index + 1
            end do
            call this%f_logUtil%jm_putF_3(((('Total Servers Failed: ' // JR_intString(j_list%jm_size_0())) // ' Failed Servers: ') // j_list%jm_toString_0()), this, 'test')
  end subroutine

  recursive subroutine LicenseClientAndServerTest_jm_main_1(j_args)
    type(JString) :: j_args(:)
    class(LicenseClientAndServerTest), pointer :: j_licensingTest
    class(LogUtil), pointer :: j_logUtil
    class(CommonStrings), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_licensingTest => LicenseClientAndServerTest_jnew_1(j_args)
            call j_licensingTest%jm_test_0()
  end subroutine
end module LicenseClientAndServerTest_m

