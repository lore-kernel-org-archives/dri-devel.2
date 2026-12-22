Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBE9E606A334
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 16:25:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=IM23osZm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 704C510EA85;
	Tue, 22 Dec 2026 16:25:15 +0000 (UTC)
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com
 [209.85.128.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2387D10E851
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 16:25:02 +0000 (UTC)
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4a2000d5fb1so5669305e9.1
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 08:25:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1797956700;
 x=1798561500; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QRPb1bdPEJaSuViM8MiNbfK3TSX7/6vAYykVhh9RMZs=;
 b=IM23osZmZfMyZjubkmXDXzYMXRI8EUr1PPoe5xp9Fie9P4D/qySWRPnKLZmyXWNwbb
 jNv8R7fF5VcjMd7dnSGG6YQZJPBRXnpMt5WdEkcfAR6J+LOBIwtNVaaU16v9/a1LL2BG
 T8bM9uu11wQDd1dV2fetN7x7iQelJIl/u31xjMm4TwSsJ5gPPzx44htYELuPF/zKbCwn
 iVGmMZJLRcYqjoP1SYkIO2u1+lLUQfAjnKfe/KFD5twrneMoy3ITL+ibSXRPA+dbRIco
 ZU0xJUstk/UvtBFtFCKBqt34p3dTJCoa/sbTqOck6mdrtei4BPi2R1tUJZ/cP/JajRJf
 q/mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797956700; x=1798561500;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=QRPb1bdPEJaSuViM8MiNbfK3TSX7/6vAYykVhh9RMZs=;
 b=l7srqzy6rDZZgrgCd6cY5I+D8gEKhq+LC9Tw4k01+ptmDUpFMU5QUAWSnqHZWLA2Ez
 GqcTIdOWBYJCLN0F8e1KvtMIMBXMurzeuyskCghpi2FcIPVkUTtr0HrsBk/8jsQYkpwV
 I3YfAiky7WuUxp94nT2nrlG8BOeD4gSvlKqgS4RWBOTMrFNsPW6LWL2w3u4G0tZ5hDeA
 lfcsTCRqH6jImWubec6mQmHQ+OjqLNI/i7TNbNsz/qIsEb28xeb45UKy/ZfHRiHyDC7V
 559pyUS4JFay18BzzCnyDKGEW3JiAiJojkz00BPj5pCIZaFK+kzzXMaidH2TxQmgaJrw
 /g/Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFbp4p4hlCTX0mFAX1BcJlD20xPKYjB7V9SMRi5y1bfb7WQ2wGChNAvmZkk0Z/9dINtOIuUOZIwN6c=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF6i8deTGE7G3DHNrbdvaFKXQmo4qF1e0gBAzVJt08qitZP4sOQ
 WQl+a5WLgiEXQPNiVOf7A5GMJ+KPu74v1NXFcEGaJfG3C+AyjkaWlpSjbWtKNcQvMP8=
X-Gm-Gg: AZFdTZcbfodEMLdilOGRlQcWVkurEz1J81MG54vaRsvi65JXWmR558upvV6svtvoZse
 rXHrWgZTX0S3/GuYnYIRKt9eTvW7HP1NvJnlzqNLVZGjcw25I6v9sfyioXR2iehsJH/kYIo2g2g
 sl+lJTC6/h9FLXER/R2hOUHQnqoP0pbLykQ5g8BQP2nsGqB8c6o6BZNUFHZI55lxVrDhfBEik8A
 SOph++YVcUfK4Hdx9Yygy4Zih60ErhVPGvpoZNB/O1LCv1mGPOvd6Hj6pTNJ+quMvAi8vlaInlu
 4SkTV0+23TECI8x8b/hUU4QbOBF4HW5OKejReLAY4RnezugRG/t6pGqDrtmmCckJkAbtPkdIYZC
 lAVMaV7UlGzhIf/oIEUAkcwWImBkJ8vZSiH6AedpvvJA72LKIDrLMpSgrQKZShlH0KRjJu/AJlu
 oRrs8mleOV0QnMS7QOJ24MVDfbMetq6am8zFTLD74K0g1WkzsgZcuvpMeE4WSWBCTjyfcAa6/WX
 RHxh1oCQX3HmqNSXccHldsuiay39zqFRlpeHcgXS1Na3EdrQJzATTNLVFD/+MK4upjo1XeAfCFp
 tfKLt4JakZkTEBGHtHCe+SRK1TqJSVJNmZvLiHWLIfAbCfnEjLEgyCPZBBOGQrIUH3ok5yYTUPX
 e4g==
X-Received: by 2002:a05:600c:c4a7:b0:4bc:3081:996 with SMTP id
 5b1f17b1804b1-4bdcf8b9130mr50537595e9.25.1797956700144; 
 Tue, 22 Dec 2026 08:25:00 -0800 (PST)
Received: from mfleming-Dell-Pro-Max-14-Premium-MA14250..
 ([2a09:bac6:37aa:278::3f:cf]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efe6eb15bbsm14470322f8f.42.2026.12.22.08.24.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 08:24:59 -0800 (PST)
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
Subject: [PATCH v6 04/10] kmsan: use stack_depot_fetch_into() for origin
 reports
Date: Tue, 22 Dec 2026 16:24:45 +0000
Message-ID: <20261222162451.986282-5-matt@readmodwrite.com>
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

KMSAN stores ordinary origin stacks and synthetic alloca and chain origins
in stack depot and retains the resulting persistent handles. Once a later
patch stores compressed frames, these handles can refer to records whose
frames must be decompressed before use, while kmsan_print_origin() still
relies on the pointer-returning stack_depot_fetch() API.

Use one KMSAN_STACK_DEPTH array to materialize each origin and chained
stack in turn. Preserve the chain's head and next-origin handles before
reusing the array for the chained stack. The array covers both the regular
save limit and the smaller synthetic records.

Pass the scratch array into a common origin-printing helper. Keep local
storage for standalone kmsan_print_origin() calls, but let kmsan_report()
reuse its existing stack_entries array after printing the report stack.
With x86-64 Clang 19, the regular nested report path uses 752 bytes, below
its 768-byte size before this conversion.

lib/stackdepot.c is uninstrumented, so stack_depot_fetch_into() unpoisons
the successfully copied range before returning it to KMSAN. Remove the
now-redundant explicit unpoisoning of chained entries. Origin depth and
use-after-free metadata remain in the handle's extra bits and are
unchanged.

Update test_stackdepot_roundtrip() to use caller-owned storage while
retaining its frame-count and kmsan_check_memory() checks. This verifies
that the copy-out API returns initialized entries to instrumented callers.

Signed-off-by: Caleb Kan <ckan@cloudflare.com>
[mfleming: reworded for compressed frames, pass the buffer size to
 kmsan_print_origin_with_buf()]
Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
Reviewed-by: Alexander Potapenko <glider@google.com>
---
 mm/kmsan/kmsan_test.c |  4 ++--
 mm/kmsan/report.c     | 29 +++++++++++++++++------------
 2 files changed, 19 insertions(+), 14 deletions(-)

diff --git a/mm/kmsan/kmsan_test.c b/mm/kmsan/kmsan_test.c
index 31f47cc4dab40..7c04e4b21873d 100644
--- a/mm/kmsan/kmsan_test.c
+++ b/mm/kmsan/kmsan_test.c
@@ -669,7 +669,7 @@ static void test_long_origin_chain(struct kunit *test)
  */
 static void test_stackdepot_roundtrip(struct kunit *test)
 {
-	unsigned long src_entries[16], *dst_entries;
+	unsigned long src_entries[16], dst_entries[16];
 	unsigned int src_nentries, dst_nentries;
 	EXPECTATION_NO_REPORT(expect);
 	depot_stack_handle_t handle;
@@ -680,7 +680,7 @@ static void test_stackdepot_roundtrip(struct kunit *test)
 		stack_trace_save(src_entries, ARRAY_SIZE(src_entries), 1);
 	handle = stack_depot_save(src_entries, src_nentries, GFP_KERNEL);
 	stack_depot_print(handle);
-	dst_nentries = stack_depot_fetch(handle, &dst_entries);
+	dst_nentries = stack_depot_fetch_into(handle, dst_entries, ARRAY_SIZE(dst_entries));
 	KUNIT_EXPECT_TRUE(test, src_nentries == dst_nentries);
 
 	kmsan_check_memory((void *)dst_entries,
diff --git a/mm/kmsan/report.c b/mm/kmsan/report.c
index d6853ce089541..3cedaa0afddc1 100644
--- a/mm/kmsan/report.c
+++ b/mm/kmsan/report.c
@@ -83,9 +83,10 @@ static char *pretty_descr(char *descr)
 	return report_local_descr;
 }
 
-void kmsan_print_origin(depot_stack_handle_t origin)
+static void kmsan_print_origin_with_buf(depot_stack_handle_t origin,
+					unsigned long *entries,
+					unsigned int max_entries)
 {
-	unsigned long *entries = NULL, *chained_entries = NULL;
 	unsigned int nr_entries, chained_nr_entries, skipnr;
 	void *pc1 = NULL, *pc2 = NULL;
 	depot_stack_handle_t head;
@@ -97,7 +98,8 @@ void kmsan_print_origin(depot_stack_handle_t origin)
 		return;
 
 	while (true) {
-		nr_entries = stack_depot_fetch(origin, &entries);
+		nr_entries =
+			stack_depot_fetch_into(origin, entries, max_entries);
 		depth = kmsan_depth_from_eb(stack_depot_get_extra_bits(origin));
 		magic = nr_entries ? entries[0] : 0;
 		if ((nr_entries == 4) && (magic == KMSAN_ALLOCA_MAGIC_ORIGIN)) {
@@ -123,14 +125,10 @@ void kmsan_print_origin(depot_stack_handle_t origin)
 			origin = entries[2];
 			pr_err("Uninit was stored to memory at:\n");
 			chained_nr_entries =
-				stack_depot_fetch(head, &chained_entries);
-			kmsan_internal_unpoison_memory(
-				chained_entries,
-				chained_nr_entries * sizeof(*chained_entries),
-				/*checked*/ false);
-			skipnr = get_stack_skipnr(chained_entries,
-						  chained_nr_entries);
-			stack_trace_print(chained_entries + skipnr,
+				stack_depot_fetch_into(head, entries,
+						       max_entries);
+			skipnr = get_stack_skipnr(entries, chained_nr_entries);
+			stack_trace_print(entries + skipnr,
 					  chained_nr_entries - skipnr, 0);
 			pr_err("\n");
 			continue;
@@ -147,6 +145,13 @@ void kmsan_print_origin(depot_stack_handle_t origin)
 	}
 }
 
+void kmsan_print_origin(depot_stack_handle_t origin)
+{
+	unsigned long entries[KMSAN_STACK_DEPTH];
+
+	kmsan_print_origin_with_buf(origin, entries, KMSAN_STACK_DEPTH);
+}
+
 void kmsan_report(depot_stack_handle_t origin, void *address, int size,
 		  int off_first, int off_last, const void __user *user_addr,
 		  enum kmsan_bug_reason reason)
@@ -193,7 +198,7 @@ void kmsan_report(depot_stack_handle_t origin, void *address, int size,
 			  0);
 	pr_err("\n");
 
-	kmsan_print_origin(origin);
+	kmsan_print_origin_with_buf(origin, stack_entries, KMSAN_STACK_DEPTH);
 
 	if (size) {
 		pr_err("\n");
-- 
2.43.0

