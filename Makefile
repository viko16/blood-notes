APP := build/Blood Notes.app
CONTENTS := $(APP)/Contents

.PHONY: app test archive
app:
	mkdir -p "$(CONTENTS)/MacOS" "$(CONTENTS)/Resources"
	cp Info.plist "$(CONTENTS)/Info.plist"
	cp AppIcon.icns "$(CONTENTS)/Resources/AppIcon.icns"
	test ! -f "$(CONTENTS)/Resources/Blood.txt" || trash "$(CONTENTS)/Resources/Blood.txt"
	cp LICENSE "$(CONTENTS)/Resources/LICENSE"
	blood build --release --opt z --lto full -o "$(CONTENTS)/MacOS/BloodNotes"
	codesign --force --sign - "$(APP)"

test:
	blood test

archive: app
	codesign --verify --strict "$(APP)"
	ditto -c -k --keepParent --norsrc --noextattr --noacl "$(APP)" build/Blood-Notes-macOS-arm64.zip
