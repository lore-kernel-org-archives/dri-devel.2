Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5C92606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 16:26:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NjXtzGO3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1AF3010EA08;
	Tue, 22 Dec 2026 16:26:06 +0000 (UTC)
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com
 [209.85.128.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B22BF10E955
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 16:24:58 +0000 (UTC)
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bd85564de9so8078175e9.2
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 08:24:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1797956697;
 x=1798561497; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NwjhEEFN9PbwPkEZlk9hIeCuMY0q7gAjs7pPS2/4gr0=;
 b=NjXtzGO3NMyR7ISSnm92iVpKMYVNoMb3MMHJomBqXRMHG0NGyelBUfoxdQ5i0z+Cv/
 sTU3LVkeG47ansJDfmZY2grPyRMofE8/r5SEQnhqkiyx/lliNKjnZqPc3roLvJbdo4hd
 l1MEon+ztW2fHqjy0jEhFQloX2r7Qpcn75g+jBjLL/ZdUetjre1bFtkOf7+vF7jMKyol
 VHeVMS8mCCB1RvOhNtrd0/tAg/QLElO+x0GZulunEFTsfJ6rvV7jxL0fSJJ3yZRzslwV
 dYblkEw6mJF3twBqtLwRhXLsb1qpWBpC8/Bpjr+FCMM0Tg1ZESK9ML9QXKFUIWZ9rMCn
 R7cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797956697; x=1798561497;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=NwjhEEFN9PbwPkEZlk9hIeCuMY0q7gAjs7pPS2/4gr0=;
 b=IvFDi12AXZ3/R09W85XdaxckeKC2eH3ZA4ELP3P6d6xKAmS4bEl67dzWCsohlRpTH8
 Zar0LzqJ1mMW9jQxyYhejFwxtBx6ODaKTh1GAMRjSoaAHbzpsaWCvm4Heg92kVQDvrEx
 582HmgKMYoILSPxMgAGnDuOiUt+nRS89TTqg48F4IFLg0BQepGi+TbpaK0zRaluEqTbr
 4DfqBJfNXbt4ZnTaP10q24RGtZVgS4AFkLK2FG+q3fJXSmLt+QUbmbLmAeUNEJFcSI8m
 fzDfnHEj8gWRBDWtvzke3LWgj8svmDJxXKWA9S5Tg1ZEdglD1AEe36g+E9sOYDtfMXZ5
 +qFg==
X-Forwarded-Encrypted: i=1;
 AL+hErEOaZn6PVmL6JMllLLkpijheEjgeH/lN93gIqYqKH2Lkp/66yfkyi0XnhVoJKd6pjJ4r9dVe9OgybQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHCv6sIVhiQMDNxk9dyxRzqUa8ohqlUOxIw3A6egcTMdJnTPHXO
 0iusfQ0sZGmlP8T9OGWr/iR2PeJzBT+S3dx/fQH5ty6Sy6aH6UztTrw84bt2j0WetX8=
X-Gm-Gg: AZFdTZfN2B70oCmYFAJ5OMtap5r62q0WF4cjCfwScCitsBpWPm64p31KsmE+jAd+eoG
 SHNJI0vuvNYc/6ijV9RuFKDsUI8mzNtqfwJXTOQe5YMOt47p6V4UIDq/N0ajKmfhEetvwd55Thk
 USaGkN33cPMmyeIUV2iME9U1ifSG13fxSDshesNjdJ4yZL6ornmF74cdTLZbBt1rlQGR8BjT8Va
 bjcrMV6tFhSnV5VoXrmkjL++2VCwgI/svXKPbfuKOFEYNnop7cFlOIbb2oth4FizRcfSvAAJfsp
 2dHmTsHgSq0d1JSujNhxx6B0gcYnt6ZmLXIjAT+Fzwvlu+hiU4hCTXGPVQDFBTcZn4KMkBh7vBl
 lhUQ/EDFmF5sOuU+z62EfLZFdBqY9x7qk96cX7Bk9ZUqRt1mDFo4aLi2d5S5IkpfKdWaMHvYGnT
 jKHDgerNnSrca8hM5m0kZRftgQXI0pnSJOaXo9PMxHelkDDo/bJcMkJNIpXq9XS5Jz4m+mhIoVn
 WDb3kLwyCKAmJCQxkLyYjk5MNuumxBOP+XTxJesAqS6DnDZBh6dfGV0s5i6yCtfl8TRYq0Tr7zQ
 6I+dOzNk4zpUb7yIvABKTqaZlfwYEe4AO4vssuxvowY6mKTj18gGHRTDdmypiUKQ8RAm0x/Lu6r
 b3Q==
X-Received: by 2002:a05:600c:6287:b0:4bc:19d3:778a with SMTP id
 5b1f17b1804b1-4bdcf80af8bmr52517935e9.0.1797956697018; 
 Tue, 22 Dec 2026 08:24:57 -0800 (PST)
Received: from mfleming-Dell-Pro-Max-14-Premium-MA14250..
 ([2a09:bac6:37aa:278::3f:cf]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efe6eb15bbsm14470322f8f.42.2026.12.22.08.24.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 08:24:56 -0800 (PST)
From: Matt Fleming <matt@readmodwrite.com>
To: Andrew Morton <akpm@linux-foundation.org>, Marco Elver <elver@google.com>
Cc: Alexander Potapenko <glider@google.com>,
 Andrey Konovalov <andreyknvl@gmail.com>,
 Dmitry Vyukov <dvyukov@google.com>, Oscar Salvador <osalvador@suse.de>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
 David Rientjes <rientjes@google.com>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Jani Nikula <jani.nikula@intel.com>,
 Jan Kiszka <jan.kiszka@siemens.com>, Kieran Bingham <kbingham@kernel.org>,
 Omar Sandoval <osandov@osandov.com>, Caleb Kan <calebkan1106@gmail.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 kasan-dev@googlegroups.com, dri-devel@lists.freedesktop.org,
 kernel-team@cloudflare.com
Subject: [PATCH v6 02/10] stackdepot: add caller-owned stack trace fetching
Date: Tue, 22 Dec 2026 16:24:43 +0000
Message-ID: <20261222162451.986282-3-matt@readmodwrite.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222162451.986282-1-matt@readmodwrite.com>
References: <20261222162451.986282-1-matt@readmodwrite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Caleb Kan <ckan@cloudflare.com>

stack_depot_fetch() returns a pointer to contiguous storage owned by stack
depot. That cannot work once a later patch stores compressed frames, so
callers need an interface that copies the trace.

Add stack_depot_fetch_into() to copy a complete trace into caller-owned
storage. Leave the destination unchanged when it is too small, keep a zero
handle as a no-op, and document that callers must keep the handle valid
while copying it. Warn and return 0 if a caller passes a NULL buffer, zero
capacity or a buffer that is too small for a valid handle.

Unpoison the copied entries before returning them because
lib/stackdepot.c is not instrumented by KMSAN. Add built-in KUnit tests for
exact and oversized destinations and zero handles.
Later patches add tests for stack depot internals.

Signed-off-by: Caleb Kan <ckan@cloudflare.com>
[mfleming: reworded for compressed frames, WARN on undersized buffers,
 expose stack_depot_disabled for the tests]
Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
Reviewed-by: Alexander Potapenko <glider@google.com>
---
 include/linux/stackdepot.h   | 38 ++++++++++++++++
 lib/Kconfig.debug            | 16 +++++++
 lib/stackdepot.c             | 31 ++++++++++++-
 lib/tests/Makefile           |  1 +
 lib/tests/stackdepot_kunit.c | 85 ++++++++++++++++++++++++++++++++++++
 5 files changed, 170 insertions(+), 1 deletion(-)
 create mode 100644 lib/tests/stackdepot_kunit.c

diff --git a/include/linux/stackdepot.h b/include/linux/stackdepot.h
index 2cc21ffcdaf9e..223d8fb7570a7 100644
--- a/include/linux/stackdepot.h
+++ b/include/linux/stackdepot.h
@@ -110,6 +110,9 @@ typedef u32 depot_flags_t;
  * initializes stack depot via one of the ways listed above.
  */
 #ifdef CONFIG_STACKDEPOT
+/* Set by stack_depot_disable=on, or if stack depot failed to initialize. */
+extern bool stack_depot_disabled;
+
 int stack_depot_init(void);
 
 void __init stack_depot_request_early_init(void);
@@ -199,6 +202,41 @@ struct stack_record *__stack_depot_get_stack_record(depot_stack_handle_t handle)
 unsigned int stack_depot_fetch(depot_stack_handle_t handle,
 			       unsigned long **entries);
 
+/**
+ * stack_depot_fetch_into - Fetch a stack trace into caller-owned storage
+ *
+ * @handle:	Stack depot handle
+ * @entries:	Caller-owned buffer to copy the stack trace into
+ * @max_entries:	Number of frames that fit in @entries
+ *
+ * Copies the stored frames into caller-owned @entries. If fewer frames are
+ * stored than @max_entries, only the stored frames are written and their count
+ * is returned. If more frames are stored than @max_entries, the copy is skipped
+ * entirely and 0 is returned.
+ *
+ * Passing a NULL @entries buffer, zero @max_entries, or @max_entries smaller
+ * than the number of stored frames for a valid @handle is invalid. Callers must
+ * provide storage for @max_entries frames and size @entries to at least the
+ * save-side stack depth cap (for example, %CONFIG_STACKDEPOT_MAX_FRAMES or the
+ * local stack_trace_save() limit).
+ *
+ * A non-zero invalid @handle, including a post-put handle, may WARN. Its return
+ * value and copied contents are undefined because the record may have been
+ * reused for another stack.
+ *
+ * Callers must ensure @handle remains valid for the duration of this call.
+ * Persistent handles saved without %STACK_DEPOT_FLAG_GET require no extra
+ * reference; handles saved with %STACK_DEPOT_FLAG_GET require a held reference.
+ * Callers must not call stack_depot_put() on persistent handles.
+ * Racing this helper with stack_depot_put() on the same handle is invalid.
+ *
+ * Return: Number of frames copied, 0 if @handle is 0, stack depot is disabled,
+ * or @max_entries is less than the number of stored frames.
+ */
+unsigned int stack_depot_fetch_into(depot_stack_handle_t handle,
+				    unsigned long *entries,
+				    unsigned int max_entries);
+
 /**
  * stack_depot_print - Print a stack trace from stack depot
  *
diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
index 2d22638ec13a6..861d0caf93913 100644
--- a/lib/Kconfig.debug
+++ b/lib/Kconfig.debug
@@ -2818,6 +2818,22 @@ config RESOURCE_KUNIT_TEST
 
 	  If unsure, say N.
 
+config STACKDEPOT_KUNIT_TEST
+	bool "KUnit test for stack depot" if !KUNIT_ALL_TESTS
+	depends on KUNIT=y && STACKDEPOT
+	depends on STACKDEPOT_MAX_FRAMES >= 3
+	default KUNIT_ALL_TESTS
+	help
+	  Enable this option to test stack depot API behavior at boot.
+	  This test is built in, so KUNIT must also be built in.
+
+	  KUnit tests run during boot and output the results to the debug log
+	  in TAP format (https://testanything.org/). Only useful for kernel
+	  developers running the KUnit test harness, and not intended for
+	  inclusion into a production build.
+
+	  If unsure, say N.
+
 config SYSCTL_KUNIT_TEST
 	tristate "KUnit test for sysctl" if !KUNIT_ALL_TESTS
 	depends on KUNIT
diff --git a/lib/stackdepot.c b/lib/stackdepot.c
index 90c52f2e0d3f4..b026494d9b097 100644
--- a/lib/stackdepot.c
+++ b/lib/stackdepot.c
@@ -42,7 +42,7 @@
 static unsigned int stack_max_pools __read_mostly =
 	MIN((1LL << DEPOT_POOL_INDEX_BITS) - 1, 8192);
 
-static bool stack_depot_disabled;
+bool stack_depot_disabled;
 static bool __stack_depot_early_init_requested __initdata = IS_ENABLED(CONFIG_STACKDEPOT_ALWAYS_INIT);
 static bool __stack_depot_early_init_passed __initdata;
 
@@ -785,6 +785,35 @@ unsigned int stack_depot_fetch(depot_stack_handle_t handle,
 }
 EXPORT_SYMBOL_GPL(stack_depot_fetch);
 
+unsigned int stack_depot_fetch_into(depot_stack_handle_t handle,
+				    unsigned long *entries,
+				    unsigned int max_entries)
+{
+	struct stack_record *stack;
+	unsigned int nr_entries;
+
+	if (!handle)
+		return 0;
+	if (stack_depot_disabled)
+		return 0;
+	if (WARN_ON_ONCE(!entries || !max_entries))
+		return 0;
+
+	stack = depot_fetch_stack(handle);
+	if (!stack)
+		return 0;
+	nr_entries = stack->size;
+	if (WARN_ON_ONCE(!nr_entries))
+		return 0;
+	if (WARN_ON_ONCE(nr_entries > max_entries))
+		return 0;
+
+	memcpy(entries, stack->entries, nr_entries * sizeof(*entries));
+	kmsan_unpoison_memory(entries, nr_entries * sizeof(*entries));
+	return nr_entries;
+}
+EXPORT_SYMBOL_GPL(stack_depot_fetch_into);
+
 void stack_depot_put(depot_stack_handle_t handle)
 {
 	struct stack_record *stack;
diff --git a/lib/tests/Makefile b/lib/tests/Makefile
index df0537e1b91fa..bc6532d881505 100644
--- a/lib/tests/Makefile
+++ b/lib/tests/Makefile
@@ -49,6 +49,7 @@ obj-$(CONFIG_RANDSTRUCT_KUNIT_TEST) += randstruct_kunit.o
 obj-$(CONFIG_SCANF_KUNIT_TEST) += scanf_kunit.o
 obj-$(CONFIG_SEQ_BUF_KUNIT_TEST) += seq_buf_kunit.o
 obj-$(CONFIG_SLUB_KUNIT_TEST) += slub_kunit.o
+obj-$(CONFIG_STACKDEPOT_KUNIT_TEST) += stackdepot_kunit.o
 obj-$(CONFIG_TEST_SORT) += test_sort.o
 CFLAGS_stackinit_kunit.o += $(call cc-disable-warning, switch-unreachable)
 obj-$(CONFIG_STACKINIT_KUNIT_TEST) += stackinit_kunit.o
diff --git a/lib/tests/stackdepot_kunit.c b/lib/tests/stackdepot_kunit.c
new file mode 100644
index 0000000000000..686d95b8626b0
--- /dev/null
+++ b/lib/tests/stackdepot_kunit.c
@@ -0,0 +1,85 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include <kunit/test.h>
+#include <linux/array_size.h>
+#include <linux/gfp.h>
+#include <linux/stackdepot.h>
+#include <linux/string.h>
+
+static void stackdepot_fetch_into_roundtrip(struct kunit *test)
+{
+	unsigned long entries[] = {
+		0x101000UL,
+		0x102000UL,
+		0x103000UL,
+	};
+	unsigned long exact[ARRAY_SIZE(entries)] = {};
+	unsigned long fetched[ARRAY_SIZE(entries) + 1] = {
+		[ARRAY_SIZE(entries)] = 0xa5a5a5a5UL,
+	};
+	unsigned long expected_tail = fetched[ARRAY_SIZE(entries)];
+	depot_stack_handle_t handle;
+	unsigned int nr_entries;
+
+	KUNIT_ASSERT_EQ(test, stack_depot_init(), 0);
+
+	handle = stack_depot_save(entries, ARRAY_SIZE(entries), GFP_KERNEL);
+	KUNIT_ASSERT_NE(test, handle, (depot_stack_handle_t)0);
+
+	nr_entries = stack_depot_fetch_into(handle, exact, ARRAY_SIZE(exact));
+	KUNIT_EXPECT_EQ(test, nr_entries, (unsigned int)ARRAY_SIZE(entries));
+	KUNIT_EXPECT_MEMEQ(test, exact, entries, sizeof(entries));
+
+	nr_entries = stack_depot_fetch_into(handle, fetched, ARRAY_SIZE(fetched));
+	KUNIT_EXPECT_EQ(test, nr_entries, (unsigned int)ARRAY_SIZE(entries));
+	KUNIT_EXPECT_MEMEQ(test, fetched, entries, sizeof(entries));
+	KUNIT_EXPECT_EQ(test, fetched[ARRAY_SIZE(entries)], expected_tail);
+}
+
+static void stackdepot_fetch_into_rejects_missing_stack(struct kunit *test)
+{
+	unsigned long fetched[] = {
+		0xa1a1a1a1UL,
+		0xb2b2b2b2UL,
+		0xc3c3c3c3UL,
+	};
+	unsigned long expected[ARRAY_SIZE(fetched)];
+	unsigned int nr_entries;
+
+	KUNIT_ASSERT_EQ(test, stack_depot_init(), 0);
+	memcpy(expected, fetched, sizeof(expected));
+
+	nr_entries = stack_depot_fetch_into(0, fetched, ARRAY_SIZE(fetched));
+	KUNIT_EXPECT_EQ(test, nr_entries, 0U);
+	KUNIT_EXPECT_MEMEQ(test, fetched, expected, sizeof(expected));
+
+	nr_entries = stack_depot_fetch_into(0, NULL, 0);
+	KUNIT_EXPECT_EQ(test, nr_entries, 0U);
+}
+
+/* Skip the tests if stack depot is disabled, e.g. stack_depot_disable=on. */
+static int stackdepot_test_init(struct kunit *test)
+{
+	KUNIT_ASSERT_EQ(test, stack_depot_init(), 0);
+	if (stack_depot_disabled)
+		kunit_skip(test, "stack depot is disabled");
+	return 0;
+}
+
+static struct kunit_case stackdepot_test_cases[] = {
+	KUNIT_CASE(stackdepot_fetch_into_roundtrip),
+	KUNIT_CASE(stackdepot_fetch_into_rejects_missing_stack),
+	{}
+};
+
+static struct kunit_suite stackdepot_test_suite = {
+	.name = "stackdepot",
+	.init = stackdepot_test_init,
+	.test_cases = stackdepot_test_cases,
+};
+
+kunit_test_suite(stackdepot_test_suite);
+
+MODULE_DESCRIPTION("KUnit tests for stack depot");
+MODULE_AUTHOR("Caleb Kan <ckan@cloudflare.com>");
+MODULE_LICENSE("GPL");
-- 
2.43.0

