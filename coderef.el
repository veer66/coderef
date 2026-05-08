;;; code-ref.el --- Copy reference to region or file  -*- lexical-binding: t; -*-

;; Copyright (C) 2026 Vee Satayamas


;; Author: Vee Satayamas <veerpub@pm.me>
;; Maintainer: Vee Satayamas <veerpub@pm.me>
;; Created: 21 Mar 2026

;; Keywords: tools, files, region, references
;; URL: https://codeberg.org/veer66/coderef
;; Package-Requires: ((emacs "30.1"))


;; This program is free software; you can redistribute it and/or modify
;; it under the terms of the GNU General Public License as published by
;; the Free Software Foundation, either version 3 of the License, or
;; (at your option) any later version.

;; This program is distributed in the hope that it will be useful,
;; but WITHOUT ANY WARRANTY; without even the implied warranty of
;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
;; GNU General Public License for more details.

;; You should have received a copy of the GNU General Public License
;; along with this program.  If not, see <https://www.gnu.org/licenses/>.

;;; Commentary:

;; Copy a reference to file or a region in a project

;;; Code:

(defun coderef--get-file-path ()
  (file-relative-name (buffer-file-name)
		      (project-root (project-current))))

(defun coderef--get-region-ref ()
  (let ((first-line (line-number-at-pos (region-beginning)))
	(last-line (line-number-at-pos (1- (region-end)))))
    (if (= first-line last-line)
	(format "line %d" first-line)
	(format "lines %d to %d" first-line last-line))))

;;;###autoload
(defun coderef ()
  "Copy reference to the current region or file"
  (interactive)
  (let ((prompt (concat "@"
			(if (use-region-p)
			    (concat (coderef--get-file-path)
				    " "
				    (coderef--get-region-ref))
			  (coderef--get-file-path))
			";")))
	(kill-new prompt)
	(message "Copied to clipboard: %s" prompt)))

(provide 'coderef)
;;; coderef.el ends here
