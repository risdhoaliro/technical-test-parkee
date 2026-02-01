*** Settings ***
Documentation       Verification text messages for Parkee automation testing.
...                 Contains error messages, success messages, and general verification texts.


*** Variables ***
# Error Messages
${textEmptyEmail}           Email tidak boleh kosong
${textInvalidEmail}         Format email tidak valid
${textEmptyPassword}        Password tidak boleh kosong
${textInvalidPassword}      Password tidak valid
${textLoginFailed}          Login gagal

# Success Messages
${textLoginSuccess}         Login berhasil
${textLogoutSuccess}        Logout berhasil
${textRegisterSuccess}      Registrasi berhasil

# General Messages
${messageWelcome}           Selamat datang
${messageLoading}           Memuat...
