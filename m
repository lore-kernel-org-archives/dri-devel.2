Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E95B5606A334
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:45:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=YoHJnXoM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9C59210FC20;
	Tue,  8 Dec 2026 15:44:14 +0000 (UTC)
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com
 [209.85.221.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 63E5D10EA1A
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 13:38:23 +0000 (UTC)
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4a32576da88so2025662f8f.3
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 05:38:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1796650702;
 x=1797255502; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nqlZj+bJfbNJD9GD4NLzAvezgoX9quxXJYD7s7YNK3I=;
 b=YoHJnXoM6A5uXZ7FkmSOEqbzi7SpvcRnZT8bZuC83XIWY/JxH0fP5zcVHbtoV/iCnh
 sglaSUzp+jtMNFHCH2tYOhOC8OwgBTpHx78k4exlwP51A9nergFxQI8tmnC5mh0kkp5J
 dUZ3hbUKbsHlXQWuM7W/6A2Mf7f9cMAI5G7QqmHkS2UAYmylm6yjvf4ayCWBMo1/9vJV
 mWWGMXC90mV1MS/m2dbUYOvM+tib3CnGVMnKVduvhMnLK7rGc+dKNbibRUap6LkxNE29
 vnV9N4hqCZ8Hcr8uEzTh6ONP393+lsL2VEdJOzdTYmH0HSzyERebfzGp4MY7fahfr5SS
 UfDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796650702; x=1797255502;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=nqlZj+bJfbNJD9GD4NLzAvezgoX9quxXJYD7s7YNK3I=;
 b=whQ0eN7D6xBOGdPT+lsEymzzE6q29H/FC7N94hyctAB7x8aSGRxzIPVVuN/84jPGdD
 tEzjx5/rgLvj87is4iJKBFHAOkAAyky+8+ida4uTTMp4gcp+8Cd6ReGN4TD8GZddHKYz
 c1UlZr5Mh+M+UP0dhjwQ/hZf0e2AQcfUrEhjpuHsm9nB8+v137tfEN7M4SWW28G+JFLF
 PrJuDxPjxQFMRUrldYY4qa1dio3XhyVKpgcjAzA9i/m4fT2sR+j2GmjEwn0BpLurhQJa
 aqjASnioqWezXK9CCXoKQqEF7vQWmtDcO4PoAy8kS+6F40G6CtSSB/k7G0eYcjg/qs+F
 vlkQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE3C+JyLsJaNVgfwhF9MKo2V5D9/2FUl3fX7emR/NoUvtFxUmqpeckCQIIzbNayOokk1gEREklh+rQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE0Y3adxhT0vipiBlIOCYeQb9QeqrZWG5xcn90A9pnM/Z4pNbWj
 B37Atti08dsKn4qh4Og6fd5ix5A0/tPQ1mm73OMtAnvUwZbWs6OsfjvjBkFvjBhybag=
X-Gm-Gg: AZFdTZfiFnoyHfhTsI9Lhsa0LHhPvqwjXe/mwK6xb59+sQKuL6E/CCZM6xOhf4hAMrV
 Ebxb0Ysniq91t0t5LNr7BBBDWQy8pCRxI0Mi9+jQ96nAq899+nIupkBYf1i19R537hPGqxUJiG6
 W2x0UrZy3eDf464vcCY4nXUFKvnwTHEnz5bjLQFd85UZPq5ciuaBxLZtmhhNd0s6t0IPlw63T1S
 AYLrh1t+3mSD+4/TinZUx8O2xW542sdOJSW1pn/NbNeKCP4AdSI5lWwqO9bCEr+snw9vaVk4Fch
 6Dt5P7wMcQHA3tKTlcViPaqZk/Fc0wL6e5p+5bIS2ERy8E/BaCMoivC/6VIa3IITPbANVLEN4/k
 2KX6ow+Nw2E0zU4sAU/U/qzLrdoBKpSBAYcv7xfFpTTP4T7G+yMsjB405p/gJktowdeyyuhKOIZ
 j3DZxowjMGwzLEwjLYWjmEmBZYPDpBatIZDrMde2TRoSlzNrmpZoSstZUS5rcZcV+W8Nun4hgvr
 V86XQqQriNNg5u24X1n5sm14maN6ijaRjdpsJpr1mg47ejZnmx1ocsnMRvXxa6l0GQSjArDQpIq
 bPm+FA3SniJPRnVGRxUIbBcJ6TH9DDc=
X-Received: by 2002:a05:6000:2886:b0:4a8:dbbd:69ab with SMTP id
 ffacd0b85a97d-4d1e851dad2mr21183275f8f.27.1796650701780; 
 Mon, 07 Dec 2026 05:38:21 -0800 (PST)
Received: from matt-Precision-5490.. ([2a09:bac6:37a8:294b::41d:3e])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1724ad151sm23850474f8f.15.2026.12.07.05.38.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 05:38:21 -0800 (PST)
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
Subject: [PATCH v5 06/10] drm/locking: print deadlock backtraces with
 stack_depot_snprint()
Date: Mon,  7 Dec 2026 13:38:03 +0000
Message-ID: <20261207133807.3175503-7-matt@readmodwrite.com>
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

When a modeset lock acquisition returns -EDEADLK, DRM saves the call chain
and prints it if the caller later attempts another lock or drops its locks
without first calling drm_modeset_backoff(). This diagnostic currently
fetches the saved stack through stack_depot_fetch().

Later patches compress the frames of persistent stack depot records and
remove stack_depot_fetch(), which cannot return a pointer to them.
Use stack_depot_snprint() to format the stack. Keep the PAGE_SIZE
buffer and leave the warning text, existing indentation, and backtrace
unchanged.

Signed-off-by: Caleb Kan <ckan@cloudflare.com>
[mfleming: reworded for compressed frames]
Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
---
 drivers/gpu/drm/drm_modeset_lock.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/drm_modeset_lock.c b/drivers/gpu/drm/drm_modeset_lock.c
index c8efa89c69da..43316687f7f8 100644
--- a/drivers/gpu/drm/drm_modeset_lock.c
+++ b/drivers/gpu/drm/drm_modeset_lock.c
@@ -94,16 +94,13 @@ static noinline depot_stack_handle_t __drm_stack_depot_save(void)
 static void __drm_stack_depot_print(depot_stack_handle_t stack_depot)
 {
 	struct drm_printer p = drm_dbg_printer(NULL, DRM_UT_KMS, "drm_modeset_lock");
-	unsigned long *entries;
-	unsigned int nr_entries;
 	char *buf;
 
 	buf = kzalloc(PAGE_SIZE, GFP_NOWAIT | __GFP_NOWARN);
 	if (!buf)
 		return;
 
-	nr_entries = stack_depot_fetch(stack_depot, &entries);
-	stack_trace_snprint(buf, PAGE_SIZE, entries, nr_entries, 2);
+	stack_depot_snprint(stack_depot, buf, PAGE_SIZE, 2);
 
 	drm_printf(&p, "attempting to lock a contended lock without backoff:\n%s", buf);
 
-- 
2.43.0

