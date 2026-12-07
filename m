Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F61A606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:47:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=i0mesSR1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B34D110FC54;
	Tue,  8 Dec 2026 15:44:48 +0000 (UTC)
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com
 [209.85.218.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1DAB610F35E
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 13:38:25 +0000 (UTC)
Received: by mail-ej1-f44.google.com with SMTP id
 a640c23a62f3a-c5336a723adso282586666b.2
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 05:38:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1796650703;
 x=1797255503; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fcWwNEHkYlUPLQ8a1nsTOUqqcSFaeduCjApaxkKfvSQ=;
 b=i0mesSR1Trg7EhzXVwRs6pgoSD32mumHrM+UvPxgp6G53EQ2JqtaN/9MPGl0NzQ1AM
 DP9HSJUWI9Ve9Vd12vkRNK+U/8/26TaGCfoPVhdYDxO8CqoVins/t8Gj/0QMKoX5m2Ji
 qWuG7kcSrAQMxbSSvyy1QL9Gunp2xdRC4A+dbCNBsWWBRJqIAzOm7aLCYQakE4pEMEst
 34jbPGqWKH4ExZhFi8pnPo/EfFToGfv+adnUqbtcrLJzIIaC2ZchgfswkHEihkF6muX8
 mxKRMcLUHoLXvUQ8nugvgT6sOc1None+1kZOZeO9kahb5fQu4fyOK0Eu2Dzm5KK0AYyX
 Kslw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796650703; x=1797255503;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=fcWwNEHkYlUPLQ8a1nsTOUqqcSFaeduCjApaxkKfvSQ=;
 b=RWv41CutxQrxwqPFjnG3hW57rdYi8l/wyafQZZdZHx/Y3mbW+RqxkpimNBuZa/fdpR
 HIouamusiSD2IrecAeWYmlWZSBLJMKEBSx2CtauR7CpX6fl5Cv9M2iv/LMxCM3G6Tm3n
 mib0KKkY5E+KLTZ6H9jIPU5Tet+p0550ydEP6A/4vpkrMos0KEdYByNcbLEN3VyQRyqs
 5hAKUyZkLz0XO0Ffe0/sO0uM9TYZlyS1tC5Ugc58hCpBLyIkdDP6dFPiqJmn5Yf/eXx4
 K7+Au9j3Ar9AmkRH6kWLeZoPyFHRT37JJIKq+FEGSCeNLNKHWDbbqBjgXtw+JVHZ0LpU
 Z10w==
X-Forwarded-Encrypted: i=1;
 AL+hErEEBx1NnmX4ezS+XNto236iPYyQoShNObgRmgNkd+S8prTYdvgDPJSoOBXlyL/JD5moRPDRqj+RW48=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8ZZMiykDg/hKB0e3OopFFUOr6IegZIycRp2KdPI7f/64rTcLqW
 i7JBj/G8ipa9WIjvmkVW1VjR6UKSTZD+E/Bn3DQQ8LNZSBc99zmKjV63gp1yyQUSi9U=
X-Gm-Gg: AZFdTZcPZkAzjH23FLnUYeSmgCAv9vkTZBG48VlwnUFs7Pi9w7+jMbZwpXVkYZmWsy8
 fgpVEgkwkbUlknXc5UgzdLQEjaqgP8pRqfhDeRet5wMJSuxfaU/uFaQkjk7BlJCjkgipQrDfueB
 wSSNW8e8BhDvODRXBcp9WK6WGdPlpiMW6gKjv12os/QOeglw0wID9SUmS8tgd42hxSle/8wu70o
 ya7u2NSztFO4UTl/u2X8+kI7NOZX9hx6QFz2J2IxB+GRn4W7y1iejuPCHSCnfODh/ZusgtTJaEw
 4OELnJkdjtKTx3twShjOy6UED8fWC/Rtkr87iLr4ySJ3+Aqj1nIDKPtWg0kC+XhnmZgXM51RvvM
 X7iLVh6p/QjO9jUzYL/jG4uMa+ZlGmgNNeuPzVbwV/fvtYj1btkvGzSTiVgCGlq/gYQ4O3ZOZlc
 +5nVJ1kLLWP3jCvL8nfUMw2FcuE26gvN3/NtqoweP9uA+RNd2VRq73tjiaKcEra56pJkp2Au4qK
 XjpKgczavp9hzbFKe7noJVWuyMghi2wrk6c2n6rVTSvc9RceiE3zo0AQL/e29mqzyftMcKhlAUl
 7fj+yfKr1IVsquqUYETg9Qk6dXdP3lk=
X-Received: by 2002:a17:907:94c7:b0:c55:5645:dd03 with SMTP id
 a640c23a62f3a-c555645df56mr200100366b.37.1796650703483; 
 Mon, 07 Dec 2026 05:38:23 -0800 (PST)
Received: from matt-Precision-5490.. ([2a09:bac6:37a8:294b::41d:3e])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1724ad151sm23850474f8f.15.2026.12.07.05.38.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 05:38:22 -0800 (PST)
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
Subject: [PATCH v5 07/10] mm/page_owner: Read stack traces with
 stack_depot_fetch_into()
Date: Mon,  7 Dec 2026 13:38:04 +0000
Message-ID: <20261207133807.3175503-8-matt@readmodwrite.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207133807.3175503-1-matt@readmodwrite.com>
References: <20261207133807.3175503-1-matt@readmodwrite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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

stack_print() reads stack_record->entries directly. A later patch
stores compressed frames inside struct stack_record, so rather than
decompressing those frames let's use stack_depot_fetch_into().

Copy the trace with stack_depot_fetch_into() into a stack-local buffer
with PAGE_OWNER_STACK_DEPTH elements, which is the maximum number of
frames page_owner saves.

Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
---
 mm/page_owner.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/mm/page_owner.c b/mm/page_owner.c
index cfc31c92d765..16429e70e00d 100644
--- a/mm/page_owner.c
+++ b/mm/page_owner.c
@@ -1068,8 +1068,8 @@ static int stack_print(struct seq_file *m, void *v)
 {
 	int i, nr_base_pages;
 	struct stack *stack = v;
-	unsigned long *entries;
-	unsigned long nr_entries;
+	unsigned long entries[PAGE_OWNER_STACK_DEPTH];
+	unsigned int nr_entries;
 	struct stack_record *stack_record = stack->stack_record;
 	struct stack_print_ctx *ctx = m->private;
 
@@ -1083,8 +1083,8 @@ static int stack_print(struct seq_file *m, void *v)
 		return 0;
 
 	if (ctx->flags & STACK_PRINT_FLAG_STACK) {
-		nr_entries = stack_record->size;
-		entries = stack_record->entries;
+		nr_entries = stack_depot_fetch_into(stack_record->handle.handle,
+						    entries, ARRAY_SIZE(entries));
 		for (i = 0; i < nr_entries; i++)
 			seq_printf(m, " %pS\n", (void *)entries[i]);
 	}
-- 
2.43.0

