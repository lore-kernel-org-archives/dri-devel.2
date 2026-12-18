Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31008606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 22:48:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L2eZtK3C
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 87BF810F26C;
	Fri, 18 Dec 2026 22:47:59 +0000 (UTC)
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com
 [209.85.221.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B01A110E640
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 22:47:53 +0000 (UTC)
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4ed8035aad4so636617f8f.2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 14:47:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797634072; x=1798238872; darn=lists.freedesktop.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:sender:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JQ28T1ocg15Vf2OUnbSBNvVCZ39vGAdwg1jPriseJfo=;
 b=L2eZtK3C8LLlR5YjmAwpGckzRE3jAu1FEHaD0aZ0cf2/VYyty9k7ifKRXBgjDb/eeG
 IF7T3FnzSWWuN4/sYIic8iWDdUWpAyv8JU4mE+SrO34wkjx6z9XBt3Sx9Mk2azStH5LD
 Fg7n1APvXkVZbTTKNCJ6yGDtzDtkmZlZQx5Vs7RIJmWWBWojjHvUGJkf2lqVhZETHN3f
 mkergFUoRCHr6k6SicLEzzbXiLXitTGKYYnW0ObR1Ch4srClw2XKogVVCvnSjvWe7rPe
 zgv2IJe1sDGzquX2op/BDBD7Z+0HXCwtDEn9vipSa6mUxXnJ0iLXnO4J3x5xt3q3iR2b
 +23Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797634072; x=1798238872;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:sender:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=JQ28T1ocg15Vf2OUnbSBNvVCZ39vGAdwg1jPriseJfo=;
 b=Q+qQAv+7lnSJH9qq6jGig0aw+4bjSEBkB9+OjJFKybYcSC+M7DHLHMdyyQSFfriSep
 zXxnx5fzXRBfXo/RMxK5O1tm4aWY0QKNb4MIpJs69553pgeVQS/siwOs8fAW3kt7zifZ
 eAVRFu1rxUQqPBrIKdb/xrziP4vpjbQpEWBJ96aws80iYKct++avb7/bOy+tYotUoOAa
 Ck2Ul0z0U5KpMhki+u4puaSsEMRSt49UPazG3etv9qurCdjMimmbpvuB4M7YWKJ2Xbev
 nEQ7L3M5eYXmIfoE7NeH08zgIfHlWn6p3OuZJDBO6NCFprwQUKb4znfUNT4uovrjFB+s
 wKtg==
X-Forwarded-Encrypted: i=1;
 AL+hErFp1mu5gAk79DkxfPQzbv7xLXRnUXCH2kNOgZchiJgYBt7W4UibA6tDr98IZjzBywwooPyAmKwQQZM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEt0UIBU3eGiQgaXYXsM28XdTYRoaTKv5OVV2Q5S56QOEVOxh4a
 QJa9waUbz+rAJ1TJR2m/EmSv7VvBkJv94FbexL27fSR3Mr0KBfG3XFlv
X-Gm-Gg: AZFdTZfZOiAEsquMAabNkYv1E9ZXlMyIQ1UD3pSg1jGavkVDjZMz4/C+g8zcJqN/sAI
 UFySaouEQTi8zWjOq0hF5KwCH820Hscg/0bDI0f7jEIBQUkdJsr+LiEyWUCNh2XeuIQncVdOJnS
 J5E8RrIwtI6Ou/p/TlzCvvSGgvk6CeuPRUL/8EVLUyXUI4dRLTE4BiLSAYUQo438xc+Ee5KZAUs
 nBS2r3WfTBLHKwDKhauS0RwdmzVmOQ4Fo4YWDCs0HGkf6lm9ijiGjJrIAuotx4FMFeMpbmlsYOy
 KIsT8tRdPfACQlCoTXHg7H3SI5tv8xzKNNN6pg4Hm6kCJf4uAAvA0HKnWQoZxgE1O8FCKviSkH2
 r5iq5S64Yll2Tgn5JVZbCRxPl9Ry0dcpP0tKmIAMzoJT5x8H9d4o49063drg25Cb1IRmPcdTYx0
 ZaU/49mx86PvXEyVP0YEKGtW2/KgpaBE3btqkWzI8fQDhY0DUUhDJEIUCgYIuPgn5Diz2c9zBpK
 evbdXH0dO/4AQ3gQcjdW4SCOzEg31ZpsumLQGFSiyK+l9dkV21tHAfk1XZtwUhiYPAvMn4vCvK7
 kGH1D3c7HdE7e5YIdG99xE2esBWo8xG85vl9a5+D37RyrZoX+B2xUXVvy7xjN/40lnr/kR/Hnjc
 TWMAxEcf3HQJVWz5OK8OcrmYbxTnfp4m8SSEciA==
X-Received: by 2002:a05:6000:25c3:b0:4a8:2fb7:e610 with SMTP id
 ffacd0b85a97d-4ec1a8836c8mr11888648f8f.2.1797634071701; 
 Fri, 18 Dec 2026 14:47:51 -0800 (PST)
Received: from [127.0.0.2] (195-23-151-163.net.novis.pt. [195.23.151.163])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ec0ebf1df6sm12879158f8f.56.2026.12.18.14.47.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 14:47:51 -0800 (PST)
From: Julian Braha <julianbraha@gmail.com>
Date: Fri, 18 Dec 2026 22:46:34 +0000
Subject: [PATCH] kconfig: allow but ignore dependencies for transitional
 options
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-transitional_ignore_deps-v1-1-ff0056697757@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMUQqDMBBEryL73VATWtFepRRJdNRtJUo2FkG8e
 2P9Gt4w8zYSBIbQI9so4MvCk0+gLxk1g/U9FLeJyeSm0EaXKgbrhWOa2bHm3k8BdYtZlLmjqNC
 VVX7TlO5zQMfrX/18nSyLe6OJh+9YOCtQLvma4ag+buGxvZ6hPNaoFi/RuhG07z/2cRw8qgAAA
 A==
X-Change-ID: 20261218-transitional_ignore_deps-25e69ef89041
To: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, jani.nikula@intel.com, 
 kees@kernel.org, vegard.nossum@oracle.com, intel-gfx@lists.freedesktop.org, 
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kbuild@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=10364;
 i=julianbraha@gmail.com; h=from:subject:message-id;
 bh=hPFwyFk5s9fXuMmEoQ4BG/J6pYI6DKG8xWZWnY2cJkg=;
 b=owGbwMvMwCV2ZGrzIdbiQgXG02pJDNmqO0SZHuk0z2/quvBI9eGk29rHPnQrbGAVnPIvf8Kcx
 dohlcKnOkpZGMS4GGTFFFl+rbJM/f3aQ1ywxtcZZg4rE8gQBi5OAZhI9HaGf5p6744Y/57Zp861
 a3GX50mHeTvnfu299O7S7OuPbpWcuX+N4a/QSidRR0PBWjPm+5XXjjpzLPgQlMPlf0lC+M9dYd9
 CHUYA
X-Developer-Key: i=julianbraha@gmail.com; a=openpgp;
 fpr=DEF5E89D3A6C6B7C39450AA90664101D2FC252D1
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

'transitional' options are intended not to be used with other properties,
but rather to act as simple passthrough options. However, as reported by
Jani, this has led 'transitional' to be unusable within if..endif block
dependencies, thus making it entirely unusable in some subsystems, like
DRM.

Allow 'transitional' options to have dependencies, but ignore them for
everything other than submenu rendering, ensuring that subsequent options
with the same dependency continue to render properly.

Warn for 'transitional' options with an explicit 'depends on', as this is
most likely a mistake on the user's part.

Update tests and docs, accordingly.

Reported-by: Jani Nikula <jani.nikula@intel.com>
Closes: https://lore.kernel.org/linux-kbuild/782a2b14339bf1c3406375d8750d27af38175f5d@intel.com/
Signed-off-by: Julian Braha <julianbraha@gmail.com>
---
Kconfig is complicated, so here's how this works:

To allow transitional options to have dependencies, we remove the existing
dependency check in transitional_check_sanity(). Then, to ensure they are
ignored i.e. to prevent recursive dependency false alarms, we clear the
dependencies in conf_parse(), after submenu rendering used them in
menu_finalize().

To warn on an explicit 'depends on' used with 'transitional', we move the
call to transitional_check_sanity() earlier (right before menu_finalize()),
where dependencies get inherited from elsewhere (like 'menu' and
'if..endif').
---
 Documentation/kbuild/kconfig-language.rst          |  1 +
 scripts/kconfig/parser.y                           | 32 ++++++++++++++--------
 scripts/kconfig/tests/auto_submenu/Kconfig         | 12 +++++++-
 scripts/kconfig/tests/err_transitional/Kconfig     |  2 +-
 scripts/kconfig/tests/err_transitional/__init__.py |  5 ++--
 .../kconfig/tests/err_transitional/expected_stderr |  4 +--
 scripts/kconfig/tests/transitional/Kconfig         | 30 +++++++++++++++++---
 scripts/kconfig/tests/transitional/__init__.py     |  2 ++
 scripts/kconfig/tests/transitional/expected_config |  1 +
 scripts/kconfig/tests/transitional/initial_config  |  1 +
 10 files changed, 69 insertions(+), 21 deletions(-)

diff --git a/Documentation/kbuild/kconfig-language.rst b/Documentation/kbuild/kconfig-language.rst
index 00402d43e0dc..dc84a613c183 100644
--- a/Documentation/kbuild/kconfig-language.rst
+++ b/Documentation/kbuild/kconfig-language.rst
@@ -265,6 +265,7 @@ applicable everywhere (see syntax).
   - Is processed normally during configuration (values are read and used)
   - Can be referenced in default expressions of other symbols
   - Is not written to new .config files
+  - Dependencies are possible for submenu rendering, but otherwise ignored
   - Cannot have any other properties (it is a pass-through option)
 
   Example migration from OLD_NAME to NEW_NAME::
diff --git a/scripts/kconfig/parser.y b/scripts/kconfig/parser.y
index ecb18c213d83..074c7656a99d 100644
--- a/scripts/kconfig/parser.y
+++ b/scripts/kconfig/parser.y
@@ -504,14 +504,9 @@ static int transitional_check_sanity(const struct menu *menu)
 	if (!menu->sym || !(menu->sym->flags & SYMBOL_TRANS))
 		return 0;
 
-	/* Check for depends and visible conditions. */
-	if ((menu->dep && !expr_is_yes(menu->dep)) ||
-	    (menu->visibility && !expr_is_yes(menu->visibility))) {
-		fprintf(stderr, "%s:%d: error: %s",
-			menu->filename, menu->lineno,
-			"transitional symbols can only have help sections\n");
-		return -1;
-	}
+	if (menu->dep)
+		menu_warn(menu, "dependencies will not affect transitional '%s'",
+			  menu->sym->name);
 
 	/* Check for any property other than "help". */
 	for (prop = menu->sym->prop; prop; prop = prop->next) {
@@ -593,17 +588,32 @@ void conf_parse(const char *name)
 		menu_add_prompt(P_MENU, "Main menu", NULL);
 	}
 
+	menu_for_each_entry(menu) {
+		if (transitional_check_sanity(menu))
+			yynerrs++;
+	}
+
 	yynerrs += menu_finalize();
 
+	/*
+	 * The dependencies of transitional options have been necessary for
+	 * proper submenu rendering of subsequent entries. Now clear them,
+	 * because dependencies have no effect on transitional options.
+	 */
+	menu_for_each_entry(menu) {
+		if (!menu->sym || !(menu->sym->flags & SYMBOL_TRANS))
+			continue;
+
+		menu->dep = NULL;
+		menu->sym->dir_dep.expr = NULL;
+	}
+
 	menu_for_each_entry(menu) {
 		struct menu *child;
 
 		if (menu->sym && sym_check_deps(menu->sym))
 			yynerrs++;
 
-		if (transitional_check_sanity(menu))
-			yynerrs++;
-
 		if (menu->sym && sym_is_choice(menu->sym)) {
 			menu_for_each_sub_entry(child, menu)
 				if (child->sym && choice_check_sanity(child))
diff --git a/scripts/kconfig/tests/auto_submenu/Kconfig b/scripts/kconfig/tests/auto_submenu/Kconfig
index b20761edc2f4..f60af1ae18dd 100644
--- a/scripts/kconfig/tests/auto_submenu/Kconfig
+++ b/scripts/kconfig/tests/auto_submenu/Kconfig
@@ -18,9 +18,17 @@ config A0_0
 	  Submenus are created recursively.
 	  This should be a submenu of A0.
 
+if A
+
+config OLD_A
+	bool
+	transitional
+	help
+	  OLD_A should not be rendered in the submenu of A, but later entry A1
+	  should be.
+
 config A1
 	bool "A1"
-	depends on A
 	default y
 	help
 	  This should line up with A0.
@@ -39,6 +47,8 @@ config A1_1
 
 endchoice
 
+endif # A
+
 config B
 	bool "B"
 	help
diff --git a/scripts/kconfig/tests/err_transitional/Kconfig b/scripts/kconfig/tests/err_transitional/Kconfig
index a75ed3b2fe5e..682828e37e0e 100644
--- a/scripts/kconfig/tests/err_transitional/Kconfig
+++ b/scripts/kconfig/tests/err_transitional/Kconfig
@@ -34,7 +34,7 @@ config BAD_DEPENDS
 	transitional
 	depends on OTHER_SYMBOL
 	help
-	  This transitional symbol illegally has a depends.
+	  Dependencies do nothing on transitional symbols.
 
 config BAD_RANGE
 	int
diff --git a/scripts/kconfig/tests/err_transitional/__init__.py b/scripts/kconfig/tests/err_transitional/__init__.py
index 7dffb5b0833f..3d7aae019870 100644
--- a/scripts/kconfig/tests/err_transitional/__init__.py
+++ b/scripts/kconfig/tests/err_transitional/__init__.py
@@ -2,8 +2,9 @@
 """
 Test that transitional symbols with invalid properties are rejected.
 
-Transitional symbols can only have help sections. Any other properties
-(default, select, depends, etc.) should cause a parser error.
+Transitional symbols should only have help sections. 'depends on' should
+cause a warning. Any other properties (default, select, etc.) should cause
+a parser error.
 """
 
 def test(conf):
diff --git a/scripts/kconfig/tests/err_transitional/expected_stderr b/scripts/kconfig/tests/err_transitional/expected_stderr
index ba317850c043..dac29a1b3527 100644
--- a/scripts/kconfig/tests/err_transitional/expected_stderr
+++ b/scripts/kconfig/tests/err_transitional/expected_stderr
@@ -1,7 +1,7 @@
-Kconfig:46: warning: config symbol defined without type
 Kconfig:7: error: transitional symbols can only have help sections
 Kconfig:14: error: transitional symbols can only have help sections
 Kconfig:21: error: transitional symbols can only have help sections
 Kconfig:28: error: transitional symbols can only have help sections
-Kconfig:32: error: transitional symbols can only have help sections
+Kconfig:32: warning: dependencies will not affect transitional 'BAD_DEPENDS'
 Kconfig:42: error: transitional symbols can only have help sections
+Kconfig:46: warning: config symbol defined without type
diff --git a/scripts/kconfig/tests/transitional/Kconfig b/scripts/kconfig/tests/transitional/Kconfig
index faa4d396f828..ffd00d19bf6c 100644
--- a/scripts/kconfig/tests/transitional/Kconfig
+++ b/scripts/kconfig/tests/transitional/Kconfig
@@ -12,10 +12,6 @@ config NEW_BOOL
 	bool "New bool option"
 	default OLD_BOOL
 
-config OLD_BOOL
-	bool
-	transitional
-
 config NEW_TRISTATE
 	tristate "New tristate option"
 	default OLD_TRISTATE
@@ -130,3 +126,29 @@ config OLD_CONDITIONAL_DEFAULT
 
 config REGULAR_OPTION
 	bool "Regular option"
+
+# Test that transitional ignores dependencies
+
+config DISABLED
+	bool
+	default n
+
+if DISABLED
+
+config OLD_BOOL
+	bool
+	transitional
+
+endif
+
+config NEW_NOT_RECURSIVE
+	bool "New option"
+	default OLD_NOT_RECURSIVE
+
+if NEW_NOT_RECURSIVE
+
+config OLD_NOT_RECURSIVE
+	bool
+	transitional
+
+endif
diff --git a/scripts/kconfig/tests/transitional/__init__.py b/scripts/kconfig/tests/transitional/__init__.py
index b50ba2397548..26c0ccdb24f3 100644
--- a/scripts/kconfig/tests/transitional/__init__.py
+++ b/scripts/kconfig/tests/transitional/__init__.py
@@ -9,11 +9,13 @@ This tests that:
 - NEW_* options with defaults from transitional symbols are not prompted
 - All Kconfig types work correctly: bool, tristate, string, hex, int
 - User-set NEW values take precedence over conflicting OLD transitional values
+- Dependencies are ignored
 """
 
 def test(conf):
     # Run olddefconfig to process the migration with the initial config
     assert conf.olddefconfig(dot_config='initial_config') == 0
+    assert not conf.stderr
 
     # Check that the configuration matches expected output
     assert conf.config_contains('expected_config')
diff --git a/scripts/kconfig/tests/transitional/expected_config b/scripts/kconfig/tests/transitional/expected_config
index e01f5f070a26..a8676fbcb02b 100644
--- a/scripts/kconfig/tests/transitional/expected_config
+++ b/scripts/kconfig/tests/transitional/expected_config
@@ -13,3 +13,4 @@ CONFIG_NEW_INT_PRECEDENCE=100
 # CONFIG_DEPENDENCY_TEST is not set
 # CONFIG_NEW_CONDITIONAL_DEFAULT is not set
 # CONFIG_REGULAR_OPTION is not set
+CONFIG_NEW_NOT_RECURSIVE=y
diff --git a/scripts/kconfig/tests/transitional/initial_config b/scripts/kconfig/tests/transitional/initial_config
index 68b7da672426..f9ffb6b7d543 100644
--- a/scripts/kconfig/tests/transitional/initial_config
+++ b/scripts/kconfig/tests/transitional/initial_config
@@ -18,3 +18,4 @@ CONFIG_OLD_INT_PRECEDENCE=200
 # CONFIG_OLD_DISABLED_UNSAVED is not set
 # CONFIG_DEPENDENCY_TEST is not set
 CONFIG_OLD_CONDITIONAL_DEFAULT=y
+CONFIG_OLD_NOT_RECURSIVE=y

---
base-commit: fc3c7379797c51771f3a6f02cd4d275ea7c78bfc
change-id: 20261218-transitional_ignore_deps-25e69ef89041

Best regards,
--  
Julian Braha

