(defsystem "http-encoding-zstd"
  :version "0.1.3"
  :description "zstd Content-Encoding adapter over compression-protocol"
  :author "Nikolai Matiushev"
  :license "MIT"
  :depends-on ("http-protocol" (:version "compression-protocol" "0.6.0")
               (:version "cl-stack-zstd" "1.5.7.6"))

  :serial t
  :pathname "src"
  :components ((:file "package")
               (:file "backend"))
  :in-order-to ((test-op (test-op "http-encoding-zstd/tests"))))

(defsystem "http-encoding-zstd/tests"
  :depends-on ("http-encoding-zstd" "http-protocol/conformance" "compression-protocol/testing" (:version "rove" "0.15.1") (:version "rove-fixtures" "0.1.2"))
  :pathname "tests"
  :serial t
  :components ((:file "package")
               (:file "conformance")
               (:file "streaming-test"))
  :perform (test-op (o c)
             (unless (and (symbol-call :http-encoding-zstd/tests :run-conformance)
                          (symbol-call :rove :run c))
               (error "http-protocol/conformance failed for zstd"))))
