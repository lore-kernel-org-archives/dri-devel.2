Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CE80606A336
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 16:25:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ZlhtJkn8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CCE7910EFE3;
	Tue, 22 Dec 2026 16:25:32 +0000 (UTC)
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com
 [209.85.221.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1722210E955
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 16:25:12 +0000 (UTC)
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-4eff2ca98bdso602334f8f.2
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 08:25:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1797956710;
 x=1798561510; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hN7uDdE/IE+NKFoHN6l3rTZHpoE+j921Ima8ofSg0MU=;
 b=ZlhtJkn8knGE/6lWRhUn298vL6ZLy7z8rcccXuO4rbVgybvjMpQf1o4JLRBCy3vGQh
 kKxFJaVz3yeAjUi/Zn/W49HaHm47yai56Np+LJmBg2Zewk7y6jfPphHAx19L8C1/+A9n
 rjLrwsAU319b6w1MrwG1elRbWGCVzVImHBHFXedJNpOo/wZyayZgbxxycEjXRY5KjzFM
 ml5MX/d/J7OfTHNa806oMFRKVjPcPAQNuRX8Ibk/hqKk48TR/XmbZb2C/eKVSmkDgGjS
 IXkpqqTQdAY8LoPOPBG78Hkbjh6RHenDToxjTfM0oGvbB227+n+CDzciGQwnDiQIQ4y8
 +QdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797956710; x=1798561510;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=hN7uDdE/IE+NKFoHN6l3rTZHpoE+j921Ima8ofSg0MU=;
 b=1KyR88n/tJWpEtOMaKFXT11+wYtjpw9EwnOkGlVSgyTgjX3nnm2Pr3MczMKhdem2oP
 YwssCvMamyeGeAJnjrl7sPS2BAvu1vi2bvpTusESPryOPlN3E5WA9XdRpyY0Eo1IFWfx
 YD/S2s5cZOoRp+sK+seltnUoYf445HWBY/9jAkmkGezK/RCPcoOhJw+ug1YxZ1Kk3BG5
 Po27X1R7ujnpq2T/GtlfDaGicmS9JbqzRTsfMbWyglJiLheAs3cjUbRIdOmdhrSrIXcr
 dYNvWf9DFPnIwypGkheE/EVhYek0JordDqMK0ML2wLbZxeowSJE865zO5AwCyxg7CF6F
 lPHA==
X-Forwarded-Encrypted: i=1;
 AL+hErECjP+SMmV6P0ROLOdYLb62jaoRayosvRHACj7gxp8NP+jyPX93sbjPiHGCdeYqhR1/64wCH0gpfAo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFJXJGc+GUL4/9UY+T5k7hmqr/vQMipbVndmeHtNi8n9HrHn/CK
 I+lfvC1iO8guFOl0htTahGCM0+vwbwt79Np6W7tvzNpZLq/d0ZVTtnt8Dc8P/Z7zuDA=
X-Gm-Gg: AZFdTZeXnOcN5PU7zPqbPqtysePZ6NFEpJUPq5NXzV7tWiNGTuVUSFJZ0qNQN2kw8ib
 uUo//BCrtjW7ay2sRZHFptgKQ+6HYgc7NlO/g935pI/X0027StZOsLehbuYw2Y/tyeCiDY3GAnv
 fjUyeA16UDxcRUpmvBM4epHVbb1IN13UFOFh3nxg3KCBO1OlZjhrkQ/Q33OstiwHsENO6q2SgOT
 SE2A1NiAwPHvZCV3P+9vBWN+kMnxozKbBo/wLMq4Hf58zE3J1M2XFMRxf+NQf+DexwESpipAQHS
 2CNqk9R9RH8Gonm8zV9FaD49+DoSIUer+IP7iiZxdq9MyyJbzc0XA7PlFf5WiEKytunSwtjZZ0o
 LAHon0VgzK9DFnHybUXsz66d4wVmDzZ/OZdLa+KDagwklkrvZl+riWQdhNvnHvuGYC2g0KsnaOw
 i/JgG1jdatE9dtRXF20nutPEyukOeJLGW6uBmXOh6FoGtxGlJN3fia5s7xpxJOyXyEOv4M0FIWD
 Eb+FgcDzUW5EGDhIvYru1hSx6B4DVUakxdHht3h3ZYDd3p3BoUyLZl+P9WAT2rX1dwPbRqIYtGC
 KIxAgGpypx6TIneVEyg8lbO5uFlOdJ01CQTOY7oQaQVVu1I1N1N3v/EN8ZWoRkU2Sv8UsJK6ccX
 YqQ==
X-Received: by 2002:adf:e012:0:20b0:4ef:f9b2:b41d with SMTP id
 ffacd0b85a97d-4f005ffb7cdmr3781662f8f.19.1797956710462; 
 Tue, 22 Dec 2026 08:25:10 -0800 (PST)
Received: from mfleming-Dell-Pro-Max-14-Premium-MA14250..
 ([2a09:bac6:37aa:278::3f:cf]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efe6eb15bbsm14470322f8f.42.2026.12.22.08.25.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 08:25:09 -0800 (PST)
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
Subject: [PATCH v6 10/10] scripts/gdb: Decode compressed stack depot frames
Date: Tue, 22 Dec 2026 16:24:51 +0000
Message-ID: <20261222162451.986282-11-matt@readmodwrite.com>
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
index dab8b80bed698..da6b39c3dc13f 100644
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
index aaa18af25cd12..49927f03baf47 100644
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

