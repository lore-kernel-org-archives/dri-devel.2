Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE9FD606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 16:25:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pAmhf3+9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7BB9310EAD8;
	Tue, 22 Dec 2026 16:25:15 +0000 (UTC)
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com
 [209.85.128.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 34DD810E9CC
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 16:25:00 +0000 (UTC)
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bd8159a322so7526355e9.1
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 08:25:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1797956698;
 x=1798561498; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+XylWyqpBvkIfeKuqt7q3RH1cDjmysMYQnBsfKW6QBo=;
 b=pAmhf3+9rYc82gNZbXR3vimTVSnucqTpNsDRNJdXXbGQ90lhDP/vtOmsEdMGsv7aEf
 3YbYHzYZ3uBPSvaPXN8YwCuhqmvXFXy1dxBtocHY7pAxoCQaIuV0F3yCF+i2Sp46EDXP
 OUdR5pP98fB8v8HkFEHAwAvjO6bnR5Q84kwezvsqCNA+sNxXxI3rU2P95VQjreR0MXk6
 X5LpbZRQeRQw6TP3Z+e1rqVqVKga73Mf3kthi4ozB9KjHw2kdP9t8/nCSwI3+P/W+k4y
 L0dVCZqTB0vsEYwkesSZ3TWkb2LVvX6K0YCHT+xuorWQGFGE8hW05IVuBhHbZE2XjdHO
 uljQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797956698; x=1798561498;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+XylWyqpBvkIfeKuqt7q3RH1cDjmysMYQnBsfKW6QBo=;
 b=gsspWBLAMPtm4+xGmaN64LHWQx4O3RRwl4TzhUYB459SturAPnUBjKn/0KQTj8yREI
 wgOOJp3NgVYCrA7xxlHsN2h3Gqj9xDcrF2U9w1gKjprNnyuIC2cocIH3cA4YXNorkdHN
 0D2a4qSiSaCr/4+rCLRqGR2ectThzZphNfVWWNGBpmyqfNvP6g/6uxn20pTzwz28yhi1
 SzhH8duCo5DfWb3lZfvB2uKVpn3KknbIYo1DodJZSjTbj8QGZy2v/SG+zS/26+/co1WT
 Wu92yh3DyM/9d0N2HisnZdSR3R9xUgTnGTYcRwHet1wUeE4pEATIHQeDq53vtFX0sMjJ
 TKDQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFeJN8trApKjdUPYy3zaAU1ghMDpaqzIroTXx3NKrZriPqKEfYvAR+JAF5ogIBXFY0DyQUvLYHdywk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGjY2Y5bdHWaWL0AXkJ3f/NUCTVJdGonmd5nD0e0XGDUiYaA5YX
 SjhYFkjL2/XYPYr5vNgwZgEr7dc4vjMoaHPFQKUbOWrNQ7pKR5JnOly4GQUDMs1VQog=
X-Gm-Gg: AZFdTZcxfZaa0evodzRxzpFLK342L6wNWgpNKCir9z2eMt/aJq4Efm9g3CpzwspZRCs
 kr87qDh+zUz+MHw3a66Wet0xEZ3ChPbus5WChXSQ0MR/ESewFCZDapgkR/QkMYRZv1TDENBKxtT
 3SOoTEb3cfmet34B6meOJu1F0Z5xOY1ohhi7GhSeKena6SVL6pKDaMzrkyscGp8THjc5iC5AzK+
 bq++1DpuG6rK0UG+w/FjyOiz2t5FHEnuALQmXY9xco+LW1csiweJmLUC7QWQ4pHwyUcspduKys4
 MydXe8GzVeF1dxxBZbmD/3cNx74jfGPt33PRxMQNukvBHZcb+PUMg4ANzVPWHvz7ev30EUe+0jo
 1NKep14oVmv4wMEUDGLVXyIbXA1iOvjKQM42mOwBEVH799drrQlXxjJ+gvKeBVEPISI0HnzzWWp
 z26LvO0aF90YVBWosbQa7tZac2K2WRhJHhoIReFlK75OJlFszWISoUTfFh6FvXKyGZW1CbDCEEt
 WWx2coCbr/m4NRjGg3cukrh55IP4lNlJLrJolp8vR99/V+cfMyzVrptPAjh6O8N9kpLkKYjdzj+
 5C5S3bqgWnLDlTrlZysai3aI4wtqLb/8KijYrfKSZEgWNSI1qxFm3aGBcvzvxWdLQ/XjoAdC4U7
 8DA==
X-Received: by 2002:a05:600c:37c9:b0:4bd:c36a:5583 with SMTP id
 5b1f17b1804b1-4bdcf8c0f59mr49910185e9.15.1797956698578; 
 Tue, 22 Dec 2026 08:24:58 -0800 (PST)
Received: from mfleming-Dell-Pro-Max-14-Premium-MA14250..
 ([2a09:bac6:37aa:278::3f:cf]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efe6eb15bbsm14470322f8f.42.2026.12.22.08.24.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 08:24:58 -0800 (PST)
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
Subject: [PATCH v6 03/10] mm/kmemleak: use stack_depot_fetch_into() for leak
 reports
Date: Tue, 22 Dec 2026 16:24:44 +0000
Message-ID: <20261222162451.986282-4-matt@readmodwrite.com>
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

kmemleak stores allocation backtraces as persistent stack depot handles.
With compressed frames, stack_depot_fetch() cannot return a pointer
to unsigned long stack-record entries, so leak reports would omit the
saved backtrace.

Use stack_depot_fetch_into() with a MAX_TRACE-sized local array before
formatting the report. MAX_TRACE matches the save-side limit, so every
valid kmemleak trace fits without truncation. Preserve frame order and the
existing report format.

Signed-off-by: Caleb Kan <ckan@cloudflare.com>
[mfleming: reworded for compressed frames]
Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
Acked-by: Catalin Marinas <catalin.marinas@arm.com>
---
 mm/kmemleak.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/kmemleak.c b/mm/kmemleak.c
index 20c0eb41c8730..61ff4a10ce11e 100644
--- a/mm/kmemleak.c
+++ b/mm/kmemleak.c
@@ -378,10 +378,10 @@ static void __print_unreferenced(struct seq_file *seq,
 				 bool hex_dump)
 {
 	int i;
-	unsigned long *entries;
+	unsigned long entries[MAX_TRACE];
 	unsigned int nr_entries;
 
-	nr_entries = stack_depot_fetch(object->trace_handle, &entries);
+	nr_entries = stack_depot_fetch_into(object->trace_handle, entries, ARRAY_SIZE(entries));
 	warn_or_seq_printf(seq, "unreferenced object%s 0x%08lx (size %zu):\n",
 			   __object_type_str(object),
 			   object->pointer, object->size);
-- 
2.43.0

