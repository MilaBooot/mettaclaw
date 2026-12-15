; Regression test for OMEGA-612 / PeTTa#325: importing Omega must not require
; credentials for PeTTa's unused OpenAI client.
!(import! &self ./lib/openai_env.py)
!(py-call (openai_env.unset_openai_credentials))

; Mirror run.metta's library initialization while registering this checkout
; instead of cloning the remote default branch into a nested repos directory.
!(import! &self (library lib_import))
!(test
  (let True
    (translatePredicate (absolute_file_name ".." $repos))
    (git-import! "https://github.com/singnet/Omega.git" "" $repos))
  True)

; Both the import result and an Omega-specific function must be available.
!(test (import! &self (library Omega lib_omega)) True)
!(test (pin omega-import-regression) PIN-SUCCESS)
