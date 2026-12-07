Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D91E606A333
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:46:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=D4QEVvb6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E45FD10FC31;
	Tue,  8 Dec 2026 15:44:18 +0000 (UTC)
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com
 [209.85.221.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 39DD710EA1A
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 13:38:18 +0000 (UTC)
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-490d59c3edaso2163473f8f.1
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 05:38:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1796650696;
 x=1797255496; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=h8lSiLXtXZ1pZqJZBadUPNSQr+zfDoCDjw/Y8Qu2swI=;
 b=D4QEVvb6LwYICofTm7OpaEFO+bBNXTRPOnnBe2wxQEF0NC4w1Tc9bZdOk41JI9MfVf
 g7r3mvGDLNFGJnaaLuRyfMFeAWdC1pM6ad3cJcvx24uikVNXVtxwRiDevS0vbtyTh0LZ
 1CR+c2dYN41HkP2UOzpmYf9KfRHAJjWvdfw321m2kk6gnwHBan10M/c72/rEUKgWglbL
 tfKmP59pzktUQV1UuAqIj63Ax5hrivOYkNlt/UxX2d+xVa/LFeJl7jqwcfcU7LhHNse1
 iqHEnyzFJpwfeL+PiWXRIOLm8VaU4fpy0FJYPqAUuNQXtdX4e2pwOLqpc+v2Vdo187LW
 d3PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796650696; x=1797255496;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=h8lSiLXtXZ1pZqJZBadUPNSQr+zfDoCDjw/Y8Qu2swI=;
 b=H7FRRW7nZjNx/W3VBv6DhoWuIpAX1KMqoJn6oIs+JHmKhT1m4Xdjwa4HQnvYe8I8SU
 Ymz6RSWznE+EHNXq/kOznO25RDbFRbjn5x4fu3G2eWFy+PALM2rBp47FGZGhTult4GBq
 1J/GGRmdjez3naAFVfVLv3e7tEQZstN5aW34DMGbK3/6X/iJE0ZcEGdwJbxkCayVnf68
 qYhTvo9ak1vUSD1Doz1U75VnicCgJKjb0xsUWkhVFAoUZ+OWhXVgUH5DQsHTJRRQVUOQ
 zT9anBwun91rzF1bTUsbyIfGRi8xApBd0NE1r2u5+9dpb5OdY33CZsdwGq0iIEN07who
 e/dQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEkparGp+j8gwjzWwzQgNbjDCHowW2xB5O0EEx1Y0QgjALu1/SgM9mVsWmokTpEYGNUfYw/d/Y3Ldg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEniBs5ADOdPs2JA+v3ECjNBYtRY1bUT/3NqbwV840QTzSkkep2
 4ASlXhLuQz0+g2WsEisXGeSW+Nw1Kbuep5NVZusGzQMoM+Vw28S0eUFzjk2IhbdVnf0=
X-Gm-Gg: AZFdTZcDvw4OxYE9vs3SGeVEvaA9b1Xh5N9U7bAhVNle9qUpMA7EbpPy/7FZxF+pHd0
 LVrnKPkD+F3OkfRSc5DrdLUwxJ9f/8ftNdT3S22a90jooCgiNW46ecUF6x1CAeXz5BNYdmzSgR+
 ur9+GZrOeTqJ0kyZCYIMJLqF1A9lXbXh7HlGKTrXMDp5EG/ehwdnHqE8jbck7WlIXthvkHhcDHO
 IzL4EzOhYY1uTvEb/vaccC36B6zUSGDPZAQtB9pckFuVTs7f89eEs6XrzRbK9SICKHh9oo9+QZu
 YttDqmkZDsaUFcKlhasdj46d8cl3c6kr2pkT4SF2lrBZGdy2wyCbMjV5HDSECtsoDKuYBwW0yXz
 xhnwZE8OMfG7SZ8WWT6WB1dMSMP/G3A4EgJ2tXkRYTOuF0DaJX5Bl0fPH1nGvquRlnKc7Gg6C0W
 nx57duIBTBLjRPZCBQ7brE/RmrieZOQcHlE7nznkcujhxydikJo1YAEsiWEypoFo9/i60d5j7/f
 lq2wg4lEWQWF1bbF84UhqadL4LXFvCI2dLLuV776ZgLAnXq7GLHGUOK4t08Ue38YBko/PBLx9EY
 IPho09EYxnXPxFUuP6Yq1dtYdP9PD0M=
X-Received: by 2002:adf:ea41:0:b0:491:e477:6820 with SMTP id
 ffacd0b85a97d-4d1eb5ed0f4mr16519162f8f.20.1796650696617; 
 Mon, 07 Dec 2026 05:38:16 -0800 (PST)
Received: from matt-Precision-5490.. ([2a09:bac6:37a8:294b::41d:3e])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1724ad151sm23850474f8f.15.2026.12.07.05.38.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 05:38:16 -0800 (PST)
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
Subject: [PATCH v5 03/10] mm/kmemleak: use stack_depot_fetch_into() for leak
 reports
Date: Mon,  7 Dec 2026 13:38:00 +0000
Message-ID: <20261207133807.3175503-4-matt@readmodwrite.com>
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
---
 mm/kmemleak.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/kmemleak.c b/mm/kmemleak.c
index 20c0eb41c873..61ff4a10ce11 100644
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

