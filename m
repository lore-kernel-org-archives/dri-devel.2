Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEBD3606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:47:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=C2xXFPT4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 991BB10FC4F;
	Tue,  8 Dec 2026 15:44:37 +0000 (UTC)
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com
 [209.85.128.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A9C3510F357
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 13:38:21 +0000 (UTC)
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4a35ac4475dso21673505e9.2
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 05:38:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1796650700;
 x=1797255500; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5xWH9QkVlNL/69pXekrjPtbhvYWgn6Pj/OKz9wdAdLA=;
 b=C2xXFPT4HmYBRFucw6rNqEIvGLqLit+UR/MZY9mCYhPbxxJmR7ZL6tKsC3JYtvCncA
 Uxed0J7faHbKAy8Koqv1e5f4vzicn319Ag1mO9Dp4uGcypL/EUhoet9O2g56ELVnxPKW
 ddR3Ug1petQd1VaJc1YB/QO+4htH+n856INtXQ69hnE5+fnWaC8CIL3DGGCJyBXAB1kv
 +UU9WnpHyAL7aXrLLux6nCWJxE9yf3/gtG2J2hDTliiEKefMEcCyStm0TKoe0P3Sofei
 TpsZvLZMBsEDMDIyRdHSO7y0y+E0Mfv8fIYw9Wu0TUQQW3ZmkFxfBt6DhT/fn+Q8rDln
 Iw9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796650700; x=1797255500;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=5xWH9QkVlNL/69pXekrjPtbhvYWgn6Pj/OKz9wdAdLA=;
 b=hR5zTIaG3xmZkCgBKWuCCs9P+jCk6Bi3t4Evmq41PHDBUSN9u6PZxFOhFFPUKHc+Pm
 w7uBXPqh35sNHXdFjacMBUXqzfSdy+fdEvNPPl+7xwQKlptBygBqhw4cG/q+I8wqQTAO
 iLTAVZOvvEl0dofeRL7dyIWlC+forQYyui2bjGfiDCjuL8HAtauTgfCyBh0Llkarz8w6
 o+yOBIakRQHfQNLgrfXW7AsSdgEEih/lPrsgVYYg5lE6/wKdvEuJheTwZVa3CJfu5nu+
 vMgTbjooaIEr8AJ/zGfDf3uYKa5f3bPqiI1Kmug1Hn6/J6Hq/Wjyjg4H4PeirEKGquOo
 +5Mw==
X-Forwarded-Encrypted: i=1;
 AL+hErEeTxsz1BybWfryLyafZcgo3aAVTilQ0abHguXKDP5V0RKux7L8lpab/Ic6N/wRhaRAVNx6Jf9M5Kc=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+zDgrFpHpnVdBUaAd5bm5zt8c3zg+d4TETAXvtHUnynbRdU/Cf
 w8HOY9hWjH/J1n92AoDD7l7k+rFLs6U/6g+J/sKSbgeoLCiefNJXgtoMv+Wo4O6GsTM=
X-Gm-Gg: AZFdTZcSaKUvv0oHKs2AnuquyLDQuD2pcQ1AI4/TC2YtCNnjlVUCgN6cFkXE8hsge7k
 hCGxByDw8N/NDp5Kro3MI35Obpe2qC2zr7BsNQYbDCwul0Qv3g579yCfa6bYAfUNP0JdUiiHtDO
 E4MoS3IiLFpDPfhJdcVsIxF2oxHBMq/WBaktne9BeJRg7k9cjlnYlmfysOrnK6tTu4DNHKlpqFZ
 1hU1G/Ukl1qcOzEqQt/ZWrPsloFSugXYgiMffkGmcBqgLBI/8Mn5PgD7pSLpRPmUJXQEluR30zO
 PzX7W9gpklLh+JvJ4tiahMZmYH1cHWXo6FrfBY7dDB3Dr/y80pwV5MStOdVIOO/S3BdP7Jvd+pb
 G33gBhgly3PG0VT0dmoNMsLhbSnWnjYBHUZ8hm9peFv6lXOs2JmRB11t22oyISqhTu+HB9wyJM6
 hJn9KvF60ltAGFkMgVrru7B/Y2GAtMNxHLO4hHaf/tP3UPrrYNz0t4hWl6EBHLKOyExxReujJKf
 TGKoFvDl+ryKFatxJz2v85GjjKPK0QnYayhtX3pQfJCoicb+hD4renli+Gt8ipW7OvjVkaRCkqv
 yQpKndDHAL10WAvoOEGK1rDJ/aFbN34=
X-Received: by 2002:a05:600c:1f94:b0:4bb:5d39:95fa with SMTP id
 5b1f17b1804b1-4bbeb8c9d32mr211666325e9.12.1796650700081; 
 Mon, 07 Dec 2026 05:38:20 -0800 (PST)
Received: from matt-Precision-5490.. ([2a09:bac6:37a8:294b::41d:3e])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1724ad151sm23850474f8f.15.2026.12.07.05.38.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 05:38:19 -0800 (PST)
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
Subject: [PATCH v5 05/10] mm/slub: use stack_depot_fetch_into() for owner
 tracking
Date: Mon,  7 Dec 2026 13:38:02 +0000
Message-ID: <20261207133807.3175503-6-matt@readmodwrite.com>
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

From: Caleb Kan <ckan@cloudflare.com>

SLUB owner tracking stores allocation and free stacks as persistent stack
depot handles. Compressed frames must be decompressed before use, so
__kmem_obj_info() and the alloc_traces and free_traces debugfs files
cannot use stack_depot_fetch().

Use stack_depot_fetch_into() with TRACK_ADDRS_COUNT-sized local arrays.
This matches the save-side limit. Keep the existing KS_ADDRS_COUNT copy
limit and debugfs formatting unchanged. Continue
to copy or print no frames when the fetch returns zero.

Signed-off-by: Caleb Kan <ckan@cloudflare.com>
[mfleming: reworded for compressed frames]
Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
---
 mm/slub.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/mm/slub.c b/mm/slub.c
index 5c33d1247060..2c4ab16c0fbb 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -8335,12 +8335,12 @@ void __kmem_obj_info(struct kmem_obj_info *kpp, void *object, struct slab *slab)
 #ifdef CONFIG_STACKDEPOT
 	{
 		depot_stack_handle_t handle;
-		unsigned long *entries;
+		unsigned long entries[TRACK_ADDRS_COUNT];
 		unsigned int nr_entries;
 
 		handle = READ_ONCE(trackp->handle);
 		if (handle) {
-			nr_entries = stack_depot_fetch(handle, &entries);
+			nr_entries = stack_depot_fetch_into(handle, entries, ARRAY_SIZE(entries));
 			for (i = 0; i < KS_ADDRS_COUNT && i < nr_entries; i++)
 				kpp->kp_stack[i] = (void *)entries[i];
 		}
@@ -8348,7 +8348,7 @@ void __kmem_obj_info(struct kmem_obj_info *kpp, void *object, struct slab *slab)
 		trackp = get_track(s, objp, TRACK_FREE);
 		handle = READ_ONCE(trackp->handle);
 		if (handle) {
-			nr_entries = stack_depot_fetch(handle, &entries);
+			nr_entries = stack_depot_fetch_into(handle, entries, ARRAY_SIZE(entries));
 			for (i = 0; i < KS_ADDRS_COUNT && i < nr_entries; i++)
 				kpp->kp_free_stack[i] = (void *)entries[i];
 		}
@@ -10038,12 +10038,14 @@ static int slab_debugfs_show(struct seq_file *seq, void *v)
 #ifdef CONFIG_STACKDEPOT
 		{
 			depot_stack_handle_t handle;
-			unsigned long *entries;
+			unsigned long entries[TRACK_ADDRS_COUNT];
 			unsigned int nr_entries, j;
 
 			handle = READ_ONCE(l->handle);
 			if (handle) {
-				nr_entries = stack_depot_fetch(handle, &entries);
+				nr_entries =
+					stack_depot_fetch_into(handle, entries,
+							       ARRAY_SIZE(entries));
 				seq_puts(seq, "\n");
 				for (j = 0; j < nr_entries; j++)
 					seq_printf(seq, "        %pS\n", (void *)entries[j]);
-- 
2.43.0

