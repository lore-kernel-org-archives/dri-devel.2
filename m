Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B01B0606A33E
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 16:25:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fOSGAczy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3366510FB55;
	Tue, 22 Dec 2026 16:25:33 +0000 (UTC)
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com
 [209.85.221.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D48C110E851
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 16:25:08 +0000 (UTC)
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4efb90d8790so628742f8f.0
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 08:25:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1797956707;
 x=1798561507; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=isN958bYS5ie4AyMOgzqk8P/pOoBrP/ZYRMhj6tB2lg=;
 b=fOSGAczyG1UOTvmKmSZuqoqcxFdXn236h7319rsKps3b826rf0AmSXQOLIPcO/Rwds
 3FDKMupZGZwLI0gmQVPxQEukTFLjYaRWclb3XM291j+XOn6KhmcbjyTTfC9pPIcTqAGw
 6d+mjVZqHfY+1wb4VG5MA1tZUSD/ExnQRydTM51ykOF0LfbfC+tCRkPPJvyGdDRs46y4
 bn/3QrblYhAlCY+WlIOqs+Niz/vesahUmz0kQ5ghDkD0q4fjcTQ2s/JGSu5r2X9KyEw4
 g56q68vejmeYrYD0TsIfUQ6p+JSPAxYBx5cJt+XHI+n7fQ0BYJ2OP61yJUvRiLTbssKF
 Gvzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797956707; x=1798561507;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=isN958bYS5ie4AyMOgzqk8P/pOoBrP/ZYRMhj6tB2lg=;
 b=h5/VCXmdOI0wMyPv7htTcc9ODotSMqxH0c41wzLevqalyKMeUdFIOeMoSOuvUyU/pQ
 S25PtR1eOBa+IFzyE23laAFTPGlZEUwaMTDROvj2bj49PBYKmVoExNggZJLyL3pGHiKM
 6Am8Z0sIrsD+i38zs9WeYASWfScBklbOmlxQIwvxnTmPqqdEcSon3ufGS2aZnIyUzrVV
 k1kFrKFKw0/jZzwBlswvqhSV8JKyMuc43rFm5ypHQzEj8Wf5SxPQvcN2uGLjxmJcPSdF
 s2JhzL655oDtHnuU2lk4+GiJDEARyyPCdJFN7U9vvKmF59jjIHLRxJ8sNCfX11tbiGXt
 uHMA==
X-Forwarded-Encrypted: i=1;
 AL+hErEGV0ylJ6EggagguNuCH+oDYlP4Da6gviaudipTq4tYC2R2rtlhi6OsjXnd+oA1XKqVXnXQib8b/34=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH+rgdaiHipZYur15mwED/pnsv43gzg03TFxqiKZ3XSjK7gUiCv
 rkktjbg1iNSaZWLyflHHeamTeQbXQcaCb6ZgCI/LxI+gjJLoq0sNOmy+dcm3c8WLqDE=
X-Gm-Gg: AZFdTZdbxpsCJfJrspd4eblNotF/q/nA4/Hafqjta5awnG3EGwGTcNvKcD5njHQm2dj
 jXrUqotxBsojIW3tNJpXNvcUwBB9RdUh/Fnu7P0tkjrzslo2nsrDkAT68f+6hUaeKEM52j8Cvd6
 HExHSK4gcbzP+8HBdmPQssX64hyT3obKWJyy+ycUziKhv3ScIBPi/dxHD2Jp8L1DjLRa+bbZP2A
 /9LsQZ3+cqmwic87DjCshe8n2p87qVdNXMTHG/tCp5oBxh53VHGMqykVz5k3dJLM6h0bLoeAibJ
 IlMNw4srqboJ8/boqlGEKtXo9kpnOeTozUE/n/enWPkiAYewX+uDy+8DkSmtlCGcZGL34NFHNzx
 MTeN1dXBHj273V3kZ+m8Dfb80icvH5KFD/skKoHH5VyfYisaFYniYGABonyM8KGD5YA2wqbo6eT
 8Dj7StzIBVEbV9HMipaoU4HkQLc/mG9QA3e40757vonS9PYZJWzNmhXk4OcRDWw0M2w3+f2s6Q+
 wLicuR3W5qM/i2UIJjjUKjt2+vxu9s9Jo1YRZoV9ArwaPEQZyD2/1d6WCgJqEt2LoRqLszZ8Igt
 Zl2dHUZ60VfEVCXB0+S5PdEp4Ts83uo+lsWd0wCdvQ7GZlkd+gXgiobqAQwd8tbY8B77/147Iai
 tFA==
X-Received: by 2002:a05:6000:240b:b0:4ef:c756:a421 with SMTP id
 ffacd0b85a97d-4f005ffb974mr5444462f8f.18.1797956707049; 
 Tue, 22 Dec 2026 08:25:07 -0800 (PST)
Received: from mfleming-Dell-Pro-Max-14-Premium-MA14250..
 ([2a09:bac6:37aa:278::3f:cf]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efe6eb15bbsm14470322f8f.42.2026.12.22.08.25.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 08:25:06 -0800 (PST)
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
Subject: [PATCH v6 08/10] stackdepot: Remove stack_depot_fetch()
Date: Tue, 22 Dec 2026 16:24:49 +0000
Message-ID: <20261222162451.986282-9-matt@readmodwrite.com>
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

From: Matt Fleming <mfleming@cloudflare.com>

All callers now use stack_depot_fetch_into(), stack_depot_print() or
stack_depot_snprint(). stack_depot_fetch() hands out a pointer into
depot storage, which leaks how frames are stored internally by
stackdepot. This will be undesirable when compressed frame support
lands in a later patch.

Add a KUnit test that stack_depot_snprint() output and return value
match stack_trace_snprint(), including truncation.

Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
Reviewed-by: Alexander Potapenko <glider@google.com>
---
 include/linux/stackdepot.h   | 11 ------
 lib/stackdepot.c             | 68 ++++++++++++++++--------------------
 lib/tests/stackdepot_kunit.c | 48 +++++++++++++++++++++++++
 3 files changed, 78 insertions(+), 49 deletions(-)

diff --git a/include/linux/stackdepot.h b/include/linux/stackdepot.h
index 223d8fb7570a7..e6a53d0b84bf9 100644
--- a/include/linux/stackdepot.h
+++ b/include/linux/stackdepot.h
@@ -191,17 +191,6 @@ depot_stack_handle_t stack_depot_save(unsigned long *entries,
  */
 struct stack_record *__stack_depot_get_stack_record(depot_stack_handle_t handle);
 
-/**
- * stack_depot_fetch - Fetch a stack trace from stack depot
- *
- * @handle:	Stack depot handle returned from stack_depot_save()
- * @entries:	Pointer to store the address of the stack trace
- *
- * Return: Number of frames for the fetched stack
- */
-unsigned int stack_depot_fetch(depot_stack_handle_t handle,
-			       unsigned long **entries);
-
 /**
  * stack_depot_fetch_into - Fetch a stack trace into caller-owned storage
  *
diff --git a/lib/stackdepot.c b/lib/stackdepot.c
index b026494d9b097..9100b2388f44b 100644
--- a/lib/stackdepot.c
+++ b/lib/stackdepot.c
@@ -757,33 +757,14 @@ struct stack_record *__stack_depot_get_stack_record(depot_stack_handle_t handle)
 	return depot_fetch_stack(handle);
 }
 
-unsigned int stack_depot_fetch(depot_stack_handle_t handle,
-			       unsigned long **entries)
+/* Copy the first @nr_entries frames of @stack into @entries. */
+static void depot_copy_entries(const struct stack_record *stack,
+			       unsigned long *entries, unsigned int nr_entries)
 {
-	struct stack_record *stack;
-
-	*entries = NULL;
-	/*
-	 * Let KMSAN know *entries is initialized. This shall prevent false
-	 * positive reports if instrumented code accesses it.
-	 */
-	kmsan_unpoison_memory(entries, sizeof(*entries));
-
-	if (!handle || stack_depot_disabled)
-		return 0;
-
-	stack = depot_fetch_stack(handle);
-	/*
-	 * Should never be NULL, otherwise this is a use-after-put (or just a
-	 * corrupt handle).
-	 */
-	if (WARN(!stack, "corrupt handle or use after stack_depot_put()"))
-		return 0;
-
-	*entries = stack->entries;
-	return stack->size;
+	memcpy(entries, stack->entries, nr_entries * sizeof(*entries));
+	/* stackdepot.c is not instrumented; tell KMSAN the copy is initialized. */
+	kmsan_unpoison_memory(entries, nr_entries * sizeof(*entries));
 }
-EXPORT_SYMBOL_GPL(stack_depot_fetch);
 
 unsigned int stack_depot_fetch_into(depot_stack_handle_t handle,
 				    unsigned long *entries,
@@ -808,12 +789,27 @@ unsigned int stack_depot_fetch_into(depot_stack_handle_t handle,
 	if (WARN_ON_ONCE(nr_entries > max_entries))
 		return 0;
 
-	memcpy(entries, stack->entries, nr_entries * sizeof(*entries));
-	kmsan_unpoison_memory(entries, nr_entries * sizeof(*entries));
+	depot_copy_entries(stack, entries, nr_entries);
 	return nr_entries;
 }
 EXPORT_SYMBOL_GPL(stack_depot_fetch_into);
 
+static struct stack_record *depot_print_fetch(depot_stack_handle_t handle)
+{
+	struct stack_record *stack;
+
+	if (!handle || stack_depot_disabled)
+		return NULL;
+
+	stack = depot_fetch_stack(handle);
+	/*
+	 * Should never be NULL, otherwise this is a use-after-put (or just a
+	 * corrupt handle).
+	 */
+	WARN(!stack, "corrupt handle or use after stack_depot_put()");
+	return stack;
+}
+
 void stack_depot_put(depot_stack_handle_t handle)
 {
 	struct stack_record *stack;
@@ -834,26 +830,22 @@ void stack_depot_put(depot_stack_handle_t handle)
 }
 EXPORT_SYMBOL_GPL(stack_depot_put);
 
-void stack_depot_print(depot_stack_handle_t stack)
+void stack_depot_print(depot_stack_handle_t handle)
 {
-	unsigned long *entries;
-	unsigned int nr_entries;
+	struct stack_record *stack = depot_print_fetch(handle);
 
-	nr_entries = stack_depot_fetch(stack, &entries);
-	if (nr_entries > 0)
-		stack_trace_print(entries, nr_entries, 0);
+	if (stack)
+		stack_trace_print(stack->entries, stack->size, 0);
 }
 EXPORT_SYMBOL_GPL(stack_depot_print);
 
 int stack_depot_snprint(depot_stack_handle_t handle, char *buf, size_t size,
 		       int spaces)
 {
-	unsigned long *entries;
-	unsigned int nr_entries;
+	struct stack_record *stack = depot_print_fetch(handle);
 
-	nr_entries = stack_depot_fetch(handle, &entries);
-	return nr_entries ? stack_trace_snprint(buf, size, entries, nr_entries,
-						spaces) : 0;
+	return stack ? stack_trace_snprint(buf, size, stack->entries,
+					   stack->size, spaces) : 0;
 }
 EXPORT_SYMBOL_GPL(stack_depot_snprint);
 
diff --git a/lib/tests/stackdepot_kunit.c b/lib/tests/stackdepot_kunit.c
index 686d95b8626b0..572c4de2de7e8 100644
--- a/lib/tests/stackdepot_kunit.c
+++ b/lib/tests/stackdepot_kunit.c
@@ -3,9 +3,19 @@
 #include <kunit/test.h>
 #include <linux/array_size.h>
 #include <linux/gfp.h>
+#include <linux/minmax.h>
+#include <linux/stacktrace.h>
 #include <linux/stackdepot.h>
 #include <linux/string.h>
 
+#include <asm/sections.h>
+
+/* Stay below _stext to avoid filter_irq_stacks() truncating the trace. */
+static unsigned long stackdepot_test_frame(unsigned int i)
+{
+	return (unsigned long)_stext - (i + 1);
+}
+
 static void stackdepot_fetch_into_roundtrip(struct kunit *test)
 {
 	unsigned long entries[] = {
@@ -57,6 +67,43 @@ static void stackdepot_fetch_into_rejects_missing_stack(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, nr_entries, 0U);
 }
 
+/* stack_depot_snprint() must match stack_trace_snprint(), with truncation. */
+static void stackdepot_snprint_matches_stack_trace(struct kunit *test)
+{
+	const unsigned int nr = min(40, CONFIG_STACKDEPOT_MAX_FRAMES);
+	const size_t size = 4096;
+	unsigned long entries[40];
+	depot_stack_handle_t handle;
+	char *got, *want;
+	unsigned int i;
+	size_t trunc;
+	int len;
+
+	for (i = 0; i < nr; i++)
+		entries[i] = stackdepot_test_frame(0x300 + i);
+	got = kunit_kzalloc(test, size, GFP_KERNEL);
+	want = kunit_kzalloc(test, size, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, got);
+	KUNIT_ASSERT_NOT_NULL(test, want);
+
+	KUNIT_ASSERT_EQ(test, stack_depot_init(), 0);
+	handle = stack_depot_save(entries, nr, GFP_KERNEL);
+	KUNIT_ASSERT_NE(test, handle, (depot_stack_handle_t)0);
+
+	KUNIT_EXPECT_EQ(test, stack_depot_snprint(handle, got, size, 2),
+			stack_trace_snprint(want, size, entries, nr, 2));
+	KUNIT_EXPECT_STREQ(test, got, want);
+
+	/* Truncate half-way through the trace. */
+	trunc = stack_trace_snprint(want, size, entries, nr, 0) / 2;
+	memset(got, 0, size);
+	memset(want, 0, size);
+	len = stack_depot_snprint(handle, got, trunc, 0);
+	KUNIT_EXPECT_EQ(test, len, stack_trace_snprint(want, trunc, entries, nr, 0));
+	KUNIT_EXPECT_GE(test, (size_t)len, trunc);
+	KUNIT_EXPECT_STREQ(test, got, want);
+}
+
 /* Skip the tests if stack depot is disabled, e.g. stack_depot_disable=on. */
 static int stackdepot_test_init(struct kunit *test)
 {
@@ -69,6 +116,7 @@ static int stackdepot_test_init(struct kunit *test)
 static struct kunit_case stackdepot_test_cases[] = {
 	KUNIT_CASE(stackdepot_fetch_into_roundtrip),
 	KUNIT_CASE(stackdepot_fetch_into_rejects_missing_stack),
+	KUNIT_CASE(stackdepot_snprint_matches_stack_trace),
 	{}
 };
 
-- 
2.43.0

