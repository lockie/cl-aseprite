(in-package #:cl-user)


(defpackage cl-aseprite.core
  (:use #:cl)
  (:import-from #:chipz #:decompress)
  (:import-from #:lisp-binary
                #:bit-field #:counted-string #:custom #:defbinary #:define-enum
                #:magic #:read-binary #:read-bytes #:read-counted-string
                #:read-integer))

(defpackage cl-aseprite
  (:documentation "`cl-aseprite` is a high-performance Common Lisp library for
parsing `.aseprite` files created with [Aseprite](https://aseprite.org) and
[LibreSprite](https://libresprite.github.io) programs into meaningful Lisp
structures.")
  (:nicknames #:aseprite #:ase)
  (:use #:cl #:let-plus)
  (:import-from #:alexandria #:format-symbol #:if-let)
  (:import-from #:lisp-binary #:read-binary)
  (:import-from #:trivial-types #:property-list)
  (:local-nicknames (#:core #:cl-aseprite.core))
  (:export
   ;; tag
   #:tag-first-frame
   #:tag-last-frame
   #:tag-name
   #:tag-direction
   #:tag-repeat
   #:tag-user-data
   ;; cel
   #:cel-duration
   #:cel-x
   #:cel-y
   #:cel-opacity
   #:cel-z-index
   #:cel-type
   #:cel-user-data
   #:cel-width
   #:cel-height
   #:cel-data
   #:cel-frame-position
   #:cel-id-bitmask
   #:cel-x-flip-bitmask
   #:cel-y-flip-bitmask
   #:cel-diagonal-flip-bitmask
   ;; layer
   #:layer-visiblep
   #:layer-backgroundp
   #:layer-continuousp
   #:layer-referencep
   #:layer-type
   #:layer-child-level
   #:layer-blend-mode
   #:layer-opacity
   #:layer-tileset-index
   #:layer-user-data
   #:layer-cels
   ;; sprite
   #:sprite-width
   #:sprite-height
   #:sprite-color-depth
   #:sprite-color-profile
   #:sprite-has-opacity-p
   #:sprite-transparent-index
   #:sprite-colors
   #:sprite-palette
   #:sprite-pixel-ratio
   #:sprite-user-data
   #:sprite-frames
   #:sprite-layers
   #:sprite-tags
   ;; functions
   #:load-sprite))
