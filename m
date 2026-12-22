Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D10B0606A686
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 16:25:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Hm4AZuL0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 315EC10EDE7;
	Tue, 22 Dec 2026 16:25:32 +0000 (UTC)
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com
 [209.85.221.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 10E0910E9CC
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 16:25:07 +0000 (UTC)
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4ef97ca265dso554406f8f.3
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 08:25:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1797956705;
 x=1798561505; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IPIgGCGkZsUomVZyozP+7IfyzuH5mtMUlIWom0R/4y8=;
 b=Hm4AZuL0ksnwrQdi62CbGBI+dZJm+PrWN5VFCqEl6A9IpdJ7rDxVvnpDKCS22JjQqX
 BRhhImD+7JYeMbOIJPjC/nen6Zk2Dd23SWM75sJiYjH1RAizzNByXqD5U32QHEQHE5eP
 0rDoW5QJBHL7XwC9T9bOK60BSq8XmBW6mp9sDMY22+8GJRntKGi/jigN5v52mhEmCc22
 s3ZO/Pxbse8aeg46fgoTEsOfrKokff8QMa6trkKYMi/Sy5mvJI7ZUQvVtkIj2Nf4rQY2
 bLmb/0pE1KmC9YqERig/yW1JRorg2wEhS8yFSLHU7NAGsQJk5QIUH4KvNrBvH6ZwPLmr
 Jwlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797956705; x=1798561505;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=IPIgGCGkZsUomVZyozP+7IfyzuH5mtMUlIWom0R/4y8=;
 b=l7uQKC3pT+CSSSHpv++oGVrfbpvUeuD6Gf/jJ30jg1mIP2tiDjL7NPzzQegQebJiyl
 KLqtqfZleqN5BrZ8nX1VfP+1V80jimF9f22ymkr+Nt/enj3LQ2CcyPhzCU95Cnc0LNCe
 /nQSvL8AadZYSlzncSlI73y2jF5FoGr73KhXvcW24xZzkVOjZtSKre+Bsh93+Q8fdZ6E
 i3K29onj1zzV9JN8wYNUdIjcF95h1P+mTArSqQDQTMtnCfYZwoXSREGb5jEhR1JFXv9u
 pZbATfAbGVjLJ+RR4qQzLSAnlIk4I9WubQrMVczt7V8TwnAA708VhJChFn8jgdnubEUz
 6UAA==
X-Forwarded-Encrypted: i=1;
 AL+hErFPnCqxqTyuYgwRjqRFr/hi4MHOwMGXUYrQsxZrtddor29+NZJRuKJcVrQzXe+Qye71pSOgTihhPP4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFITE4aKtrzukgzQqXKAf8CLDpS8YBj/ZQx/7EglmSSWnYNG0Kh
 JBzt1sxOKDSD6SQJnHF8vhT5y91yfjPV/TGuY/WHUEdH81uQAqpJlkOFqYWPmh6eYhQ=
X-Gm-Gg: AZFdTZdC8RLRfUjPg7Yps4zjJkPNviqUXlWdtt3WiQRtUMbmU1peB8b7u1GxGN9xv8b
 DUUsNtw+SAyWrt4Sf50M/2oFJVSplfmYqdrSKDXcEu4pD7XHsiDlbNVUWu/4D2HqQ5d7W4GzYq9
 J2J9PFmrKijSQYcv02Al1iAX8uU3rEe1jo4PKleJCWTUGLh1/O8OtTQlwTg4Cz73xokXjK65Ayu
 qteH0rn2WKOpzSBomQSMaIfZAxlKCUBvr+lU9qSL0+qqhCtxt+hNMXAN/jc1VZzyIH77ZOlmd8J
 KAQfUfYnAe21NaYBfA+cgbWAoZOjpLGqm6cw184pqbS58ICVn50u0Gd2aueAmWojqmrVjGuJJQF
 TM+RLYARH1WeKxPlyOdqQ+4tPHFwydU6lQu43HHY1IiPsRDIdb0LEL66jwXAfQ3Pl441C359P5a
 YUy8QbSUF3CRDF2YRQcdPxLXHO0KVHT5rjJ4zkXghsG+nGGqrhacDJe60bvSaxmRk/5ebgA9RUe
 IC+hUXyd1TpnWGQ2LIaEzYk/V8+7oS+wjZhhgEUF58Lab/whu/1OZdjEQ93syDC3gfrL3Qegmdh
 tvHTzzNoeHqzxn2ds/yFqYnE/G/3RHTAQUg3tYs52woXw3nH0lE2edPbYyI6leeVBlfLiZq34BU
 l83m+xxWnPACdL9+Xo+YOJxw=
X-Received: by 2002:a05:6000:40c9:b0:4ef:f7c7:a3ff with SMTP id
 ffacd0b85a97d-4f00dbfcee7mr4518629f8f.20.1797956705343; 
 Tue, 22 Dec 2026 08:25:05 -0800 (PST)
Received: from mfleming-Dell-Pro-Max-14-Premium-MA14250..
 ([2a09:bac6:37aa:278::3f:cf]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efe6eb15bbsm14470322f8f.42.2026.12.22.08.25.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 08:25:04 -0800 (PST)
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
Subject: [PATCH v6 07/10] mm/page_owner: Read stack traces with
 stack_depot_fetch_into()
Date: Tue, 22 Dec 2026 16:24:48 +0000
Message-ID: <20261222162451.986282-8-matt@readmodwrite.com>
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
index cfc31c92d7657..16429e70e00df 100644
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

