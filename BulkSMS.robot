*** Settings ***
Library         Selenium2Library
Library         Dialogs
Library         Collections
Library         DataDriver      file=Resources/Resource.csv
Documentation   Provide Role to Departments
Test Setup      Open the browser with the eHRMS url
Test Template   Send Bulk SMS to Office Admins
Test Teardown   Close the Browser Session
Resource        Resource.robot

*** Test Cases ***
Send Bulk to Department by selecting DepartmentID as ${Department_Id}, SubdepartmentID as ${SubDepartment_Id}, OfficeLevel as ${OfficeLevelId_Value}, District as  ${DistrictName}

*** Keywords ***
Send Bulk SMS to Office Admins
    [arguments]     ${Department_Id}        ${SubDepartment_Id}   ${OfficeLevelId_Value}  ${DistrictName}     ${OfficeName_Value}
    Fill the login Form     ${User_Name}        ${Password}
    Wait until it checks and allows to login   ${Dashboard_Name}
    Go to *Send Credentials* >> *Bulk SMS* Panel  ${Panel_Name}
    Send Bulk SMS to Office Admins of Department      ${Department_Id}        ${SubDepartment_Id}   ${OfficeLevelId_Value}  ${DistrictName}     ${OfficeName_Value}

Fill the login Form
    [arguments]     ${User_Name}        ${Password}
    Click Button    Login
    Click Link      Login With Username
    input text      id:username     ${User_Name}
    input password  id:password     ${Password}
#    Execute Manual Step    Please complete the CAPTCHA portion of the form.
    ${Captcha}=     get value from user   Enter Captcha
    input text      id:captcha   ${Captcha}

Wait until it checks and allows to login
    [arguments]     ${element}
    Click Button     Login
    Sleep   20s
    Element Text Should Be      ${element}     Admin Dashboard

Go to *Send Credentials* >> *Bulk SMS* Panel
    [arguments]     ${element}
    click link      Send Credentials
    sleep   5s
    click link      Bulk SMS
    sleep   5s
    #Click Button    Send Office Admin Credentials For Login
    Click Element    ${SelectOfficeAdminCredentials_Button}
    sleep   2s


Send Bulk SMS to Office Admins of Department
    [arguments]     ${Department_Id}        ${SubDepartment_Id}     ${OfficeLevelId_Value}  ${DistrictName}     ${OfficeName_Value}
    select from list by value       Department_Id           ${Department_Id}
    sleep   2s
    select from list by value       SubDepartment_Id        ${SubDepartment_Id}
    sleep   2s
    Select From List By Value       OfficeLevelId           ${OfficeLevelId_Value}
    sleep   2s
    Select From List By Value       ddlDynamic              ${DistrictName}
    Sleep   2s
    Select From List By Value       Office_Id               ${OfficeName_Value}
    Sleep   2s
    Click Button                                            ${Search_Button}
    Sleep   2s
    Scroll Element Into View                                ${Select_Checkbox}
    Select Checkbox                                         ${Select_Checkbox}
    Sleep   2s
    Click Button                    btnBULKSMS
    Sleep   2s
    Click Button                    Yes
    Wait Until Element Is Visible                          ${Popup_Window}
    Element Should Contain          ${Success_Title}       Success
    Element Should Contain          ${Success_Message}     Changes has been saved successfully.
    Click Button                    ${Popup_OK_Button}