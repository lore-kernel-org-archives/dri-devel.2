Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE31E606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 10:17:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zt3yX2vu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 56B6210E8AA;
	Mon, 21 Dec 2026 10:17:11 +0000 (UTC)
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com
 [209.85.210.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 48D6810F4EF
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 10:17:04 +0000 (UTC)
Received: by mail-pf1-f175.google.com with SMTP id
 d2e1a72fcca58-8f2374fa7a5so103163b3a.2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 02:17:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797848224; x=1798453024; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=i8Tbvw2SPRQ/cjWBNd0Q9mbSTtwmfRCuM2KIaQYm9yA=;
 b=Zt3yX2vuNB4yDrO61ZMM3GfaR58bgYvfkY8Az1YKD4x8HJ6bo+jG9v+FQt+XqEYzbp
 5deIz5Jl1aC3CC+JalcA8QUJTaiiNVO0AJFCcJrDVX5E/vjcBAzR4LbpwFPw0Nmbf7oN
 Z/FSU8VKz4BwkwHU0Yj7zBzBkx7OlajscVxJ5zKicsmb+7IFx4T331NmyR84i8pKRM9O
 KDJUYjyv6id9HaKa1imaa3eD7Y9bQ4QNDmkVcojLn8Zblb1/HmEIV08o7wLUDtaY+mW4
 j9NJ18EpxvtxZ/s7CL+xVREU1GSxYdTpVyk/MyH/ToYo1cRATkaIe8YtZ80ZJ1xX0xgx
 Vyog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797848224; x=1798453024;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=i8Tbvw2SPRQ/cjWBNd0Q9mbSTtwmfRCuM2KIaQYm9yA=;
 b=SOmP6xySha6S/Gtp73/bRfJ6a1nc4OAlP3/8vEuU1exLgb7W2ir9BxpTFFEa2QndRA
 AO8x8OP03xbobuhg7xdpm62gIBIKWvtpezUtBmIJXygyYuXaykrtYZNP7hindtlOaNgb
 nrxAijMrR/SpyZI/N1WIS3YuLDFkTP9Ue6GOf8I33TmJVhU8JH/Y+ITNX+vQLZPvlPpR
 inXNyy0aGoNUrB55kyMiNOByJzZM5oHU9F8+ioQhYYdqVXKTtM7rajkJ7WeDinL5MwLG
 lMxWXJhNAs5JeMRx82t11SWi64V0tFFvkqItkNw+HashVQ2dsRsHQlUNtB9seAj9K02D
 3K7A==
X-Forwarded-Encrypted: i=1;
 AL+hErHbxM+PAe/FcbWL06LYpDJkDgsJ5r5WKx96B1yRJ2IakQkFQBfzf8kMls/EalfNFljv3dsFLGQF1bo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE1QGt7hG3pDc2HPcFeH+qPSy8NTKAG90LKGOZCg9YYKks7/rO5
 bGRxaEgIq4X6EH0EISDn7FWEEyzuE+iBxOrnBS+R1Mw9HUm/NfgE0/fs
X-Gm-Gg: AZFdTZdb52+6hzGr1vC3zglB7lnNXZ1hwAjcb93oJX/NcHRO/F/8c/1jos/xt3CDRIL
 tPxrfo7D6MqlcSh7rNQmzqsTYUZ9Fk+9gdngI/wGVEzF9+URLSKQVaSw9AJDUVTO/k8rIo/RDOD
 RWRoqrm09HgUEzm+jHAPS54Z0Y617soz/ZFqSjz+jc7FUZctussiVZg8222riHf5I0Ob1GRK89o
 KSXK+h8+spiPBiKrDcrPTRWhO6KUD9kkdhN1Pln3fCDFR2ndHSL2kjEEfWWsBtKr0jsAjyqSgUZ
 exd7r+T8YWlTCZkhrgMqdoTlGLHlD9We0HfbR8mMZA013IrOQsRLACH6tkutlDRa4NdHP6Q+dw4
 4z8A4env2lkr9fdyC+rmjJSiaEapPM6Me7fOM2B0gAMvoJzoeQgi44ySTrmFHcLm/gPlZ+Q/rh1
 8bmIMMOSrChWQmSA5IlUR6VpRJYsM5gtlRm6gAE2kKEqH+vb1JCH3t+mvQiCUlfrSrFxfouEV34
 AKPQqN8gXoNsrgMIBgxohNd0gfckV4Oj7De5K7N+Ihfgre/VqZ3sRyb9fL4Cia9tvIGV72E7Af5
 jZ6dkpj2N0LnJBqQ7i4xh7FmTXI4zRh/rpCZYlQbJfeTfw==
X-Received: by 2002:a05:6a00:c28e:10b0:8f2:23ec:3cc9 with SMTP id
 d2e1a72fcca58-8f245eeba8fmr6248662b3a.1.1797848223699; 
 Mon, 21 Dec 2026 02:17:03 -0800 (PST)
Received: from [127.0.0.1] ([204.152.208.132])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24628adf7sm5228090b3a.42.2026.12.21.02.17.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 02:17:03 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Qiang Yu <yuq825@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, lima@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH v5 2/2] drm/lima: fix integer overflow in error task dump
Date: Mon, 21 Dec 2026 18:16:37 +0800
Message-ID: <20261221101637.2175315-3-wirsbf@gmail.com>
In-Reply-To: <20261221101637.2175315-1-wirsbf@gmail.com>
References: <20261221101637.2175315-1-wirsbf@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

lima_sched_build_error_task_list() sums the size of all task BOs plus
the dump chunk headers in a u32. The BOs are bounded by the 4G GPU VM,
but the chunk headers can still push the sum past U32_MAX, so
kvmalloc() returns an undersized buffer that the following memcpy()
calls overflow.

Compute the sizes in u64 and let the allocation fail for anything
above INT_MAX, the kvmalloc() limit. The bound is still needed because
kvmalloc() takes a size_t, which would silently truncate a u64 on
32-bit ARM, and on 64-bit platforms kvmalloc() warns for sizes above
INT_MAX.

Fixes: b78edd46f6a9 ("drm/lima: save task info dump when task fail")
Cc: stable@vger.kernel.org
Suggested-by: Qiang Yu <yuq825@gmail.com>
Signed-off-by: Li Sheng <wirsbf@gmail.com>
Reviewed-by: Qiang Yu <yuq825@gmail.com>
---
v4 -> v5:
- Pick up Reviewed-by from Qiang Yu; no code changes.

v3 -> v4:
- Use u64 for task_size and mem_size too and drop the dev->dump.size
  check (Qiang Yu).
- Keep a single INT_MAX bound at the kvmalloc() call: a u64 would be
  truncated to the 32-bit size_t on arm32, and on arm64 kvmalloc()
  warns for sizes above INT_MAX.

 drivers/gpu/drm/lima/lima_sched.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/lima/lima_sched.c b/drivers/gpu/drm/lima/lima_sched.c
index 2457286f1..4dac72f85 100644
--- a/drivers/gpu/drm/lima/lima_sched.c
+++ b/drivers/gpu/drm/lima/lima_sched.c
@@ -282,7 +282,7 @@ static void lima_sched_build_error_task_list(struct lima_sched_task *task)
 	struct lima_dump_chunk *chunk;
 	struct lima_dump_chunk_pid *pid_chunk;
 	struct lima_dump_chunk_buffer *buffer_chunk;
-	u32 size, task_size, mem_size;
+	u64 size, task_size, mem_size;
 	int i;
 	struct iosys_map map;
 	int ret;
@@ -311,9 +311,9 @@ static void lima_sched_build_error_task_list(struct lima_sched_task *task)
 
 	task_size = size + sizeof(struct lima_dump_task);
 	mem_size = task_size + sizeof(*et);
-	et = kvmalloc(mem_size, GFP_KERNEL);
+	et = mem_size <= INT_MAX ? kvmalloc(mem_size, GFP_KERNEL) : NULL;
 	if (!et) {
-		dev_err(dev->dev, "fail to alloc task dump buffer of size %x\n",
+		dev_err(dev->dev, "fail to alloc task dump buffer of size %llx\n",
 			mem_size);
 		goto out;
 	}
-- 
2.56.1
