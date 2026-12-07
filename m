Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1E3F606A334
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:44:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rZszDgcA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DB98F10FBEA;
	Tue,  8 Dec 2026 15:43:54 +0000 (UTC)
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com
 [209.85.221.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 53A5410F357
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 13:38:30 +0000 (UTC)
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-4a34ffd3e39so2012134f8f.0
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 05:38:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1796650709;
 x=1797255509; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=StMTj3WTTqen0L71EMPoLh+uv6zMr2NYd3PFWnXDmkE=;
 b=rZszDgcAfowP2pxlu9PdFfG3qEoumJi7tQD5HsSWvN9J8M24Y6D7ZNJ5jA0QseL/k0
 9CY8M8p8z0EpSkutTqs9ikGCb8r8u6fhJPXI1EISeREN7JNChLdGNhSQCCeirSRWArlJ
 VrSAWlBDYao3mrvNz7IyEAi1wbVFy9w7ZvY0Lnpl8G8NgDBz0FVEfrmDoBXHDbsMNyOh
 eKPMjJpM05liamG1Uht58FmfMtCHJYKrwk3lw8C/JQKhzsDWJT5ua451GKD0Bi2ZqDrl
 WO76cswUURII2n3pyKX6Pm96goJ/NefFPDyVzk+oWLDf7B1ykBCSE6inWzSFLB5llLjj
 +P1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796650709; x=1797255509;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=StMTj3WTTqen0L71EMPoLh+uv6zMr2NYd3PFWnXDmkE=;
 b=FtC8CpeLnsiPxVq7rrIbsVRrCoFsUEWFsJ/23me6jmL8a5rg7kaOWOfh9ectycB1FC
 EkEVK7f1y3UWXVUM+OnwK2oyKko4C0klK0E0wXvgIEd3r6qOH7+0fqsqX2hL/5ofGk2Z
 NtKE0UQa/l32wz6DZNWqMMuWGQFY8tfIzX19MQdakgUC5K3upA3pWaXtwGjkGrwsyBHV
 F23FCwcuzwsGnEEmYSG0HzYkzNfPaKYHhB2+BM7Ek37/emJXYE5J8vUaRGTaG3pZgFG7
 u8Cp/qFHwTfJTtnfShNHA2YDs7RqCduVT6TWtAyTM5dYKgK/ou523sYGgTtuZ9HQEhE5
 UjfQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGTmTyKVI90dG70JY6uBGanflLbyaJ/Rf0DVrsFJAVSC6Q0zxaPBGKhseThqclm9TeL8JzBqhayE6I=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEqdqAXCoRD9CWGcyVFlkqAuiFFbr5NaujWNhQT8clJrkwGTkL3
 XuXQ1Tdvbf90VSwmYEtQhhlD4di3E+xTqePFFSiGQ88yCIzktcuEYRUVyCPTkPs97Yc=
X-Gm-Gg: AZFdTZcjbfUZQn9zxXBKgFI6tB3Hnocpdv6y4Y8GN9uSto5lIJqzTtriMQ87rb0oWbB
 gFX8IvZ1rPavgLEnveoGd28ANT1vRRPQ8l/YtyIBdEnbML7IzuGvTntWnXxoQK7K3gFgi++1xZv
 FHCn33vUHkkc5FCH/KPFz+mWp8K2VE8fQxcZjIwEVflELdJj2Lyd5DXNmTzXC/d1MW/cb9H2t3b
 mgulceukMlwEuGK/YrrQjypJptRXETO2TBMQ1McW/a4czk6JFf8i0BfRw40kwOrXa9rEYAfIGiu
 v+tKXidHfnB9VmxgcTGCx1PkGtgMsO8+gR9wOK0CnIMLmdhYmiGCxP8s43UgWt7wxhbVe2fjwvQ
 Xtm7FZXW/d0EecTusmK5vPemAyMeI04LReA2a9ZHRoNJywHWp3Ftmt8+QLWkLwkv3Jwieml7eSK
 7BsSQt0i4AY6HzyiwAxDmzYgn1zA2/5m/syArlRxEnj06ThU7bh4QEnmMkDaBN2K+Znm1aXH635
 6SSxpdjHoaWkyDwN+WCCNMTkuqfeULOnrpQf+cSlzApSN08MxoK+d3i6s81cpHl06LaxjWCapWO
 ieVeJTBiBaJsYieYrA7qPni5egP6PQoWcpD6H7MsMzJZZJJZ50Bt
X-Received: by 2002:a05:6000:2003:b0:4a4:6f81:ca15 with SMTP id
 ffacd0b85a97d-4d1e9b20846mr20728326f8f.15.1796650708734; 
 Mon, 07 Dec 2026 05:38:28 -0800 (PST)
Received: from matt-Precision-5490.. ([2a09:bac6:37a8:294b::41d:3e])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1724ad151sm23850474f8f.15.2026.12.07.05.38.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 05:38:28 -0800 (PST)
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
Subject: [PATCH v5 10/10] scripts/gdb: Decode compressed stack depot frames
Date: Mon,  7 Dec 2026 13:38:07 +0000
Message-ID: <20261207133807.3175503-11-matt@readmodwrite.com>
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

lx-stack_depot_lookup reads stack_record->entries directly and would
misread compressed frames as full-width addresses. Export
STACK_RECORD_COMPRESSED through constants.py.in and decompress frames
the same way as depot_frame_decompress().

Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
---
 scripts/gdb/linux/constants.py.in |  5 +++++
 scripts/gdb/linux/stackdepot.py   | 19 +++++++++++++++----
 2 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/scripts/gdb/linux/constants.py.in b/scripts/gdb/linux/constants.py.in
index dab8b80bed69..da6b39c3dc13 100644
--- a/scripts/gdb/linux/constants.py.in
+++ b/scripts/gdb/linux/constants.py.in
@@ -22,6 +22,7 @@
 #include <linux/radix-tree.h>
 #include <linux/maple_tree.h>
 #include <linux/slab.h>
+#include <linux/stackdepot.h>
 #include <linux/threads.h>
 #include <linux/vmalloc.h>
 
@@ -112,6 +113,10 @@ if IS_BUILTIN(CONFIG_PAGE_OWNER):
     LX_GDBPARSED(PAGE_EXT_OWNER)
     LX_GDBPARSED(PAGE_EXT_OWNER_ALLOCATED)
 
+/* linux/stackdepot.h */
+if IS_BUILTIN(CONFIG_STACKDEPOT):
+    LX_GDBPARSED(STACK_RECORD_COMPRESSED)
+
 /* linux/slab.h */
 LX_GDBPARSED(SLAB_RED_ZONE)
 LX_GDBPARSED(SLAB_POISON)
diff --git a/scripts/gdb/linux/stackdepot.py b/scripts/gdb/linux/stackdepot.py
index aaa18af25cd1..49927f03baf4 100644
--- a/scripts/gdb/linux/stackdepot.py
+++ b/scripts/gdb/linux/stackdepot.py
@@ -20,6 +20,17 @@ def help():
     gdb.write("Unrecognized command\n")
     raise gdb.GdbError(t)
 
+def stack_record_entry(stack, i):
+    if not int(stack['flags']) & constants.LX_STACK_RECORD_COMPRESSED:
+        return int(stack['entries'][i])
+
+    # Mirror depot_frame_decompress().
+    payload = int(stack['compressed_entries'][i])
+    if payload & 0x80000000:
+        payload -= 1 << 32
+    stext = int(gdb.parse_and_eval("(unsigned long)&_stext"))
+    return (stext + payload) & 0xffffffffffffffff
+
 def stack_depot_fetch(handle):
     global DEPOT_STACK_ALIGN
     global stack_record_type
@@ -40,7 +51,7 @@ def stack_depot_fetch(handle):
     pool_index = parts['pool_index_plus_1'] - 1
     if pool_index >= pools_num:
         gdb.write("pool index %d out of bounds (%d) for stack id 0x%08x\n" % (pool_index, pools_num, handle))
-        return gdb.Value(0), 0
+        return [], 0
 
     stack_pools = gdb.parse_and_eval('stack_pools')
 
@@ -48,10 +59,10 @@ def stack_depot_fetch(handle):
         pool = stack_pools[pool_index]
         stack = (pool + gdb.Value(offset).cast(utils.get_size_t_type())).cast(stack_record_type.get_type().pointer())
         size = int(stack['size'].cast(utils.get_ulong_type()))
-        return stack['entries'], size
+        return [stack_record_entry(stack, i) for i in range(size)], size
     except Exception as e:
         gdb.write("%s\n" % e)
-        return gdb.Value(0), 0
+        return [], 0
 
 def stack_depot_print(handle):
     if not constants.LX_CONFIG_STACKDEPOT:
@@ -61,7 +72,7 @@ def stack_depot_print(handle):
     if nr_entries > 0:
         for i in range(0, nr_entries):
             try:
-                gdb.execute("x /i 0x%x" % (int(entries[i])))
+                gdb.execute("x /i 0x%x" % entries[i])
             except Exception as e:
                 gdb.write("%s\n" % e)
 
-- 
2.43.0

