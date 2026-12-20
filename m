Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78F61606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 10:21:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l9GLdnpD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0C11B10E0F8;
	Sun, 20 Dec 2026 10:21:47 +0000 (UTC)
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com
 [209.85.214.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4EC3810E07C
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 10:21:40 +0000 (UTC)
Received: by mail-pl1-f179.google.com with SMTP id
 d9443c01a7336-2f71ffb62ffso136925ad.3
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 02:21:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797762100; x=1798366900; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hFHEG23qLUWcMs4nR6j7LCuX+CODgTwt5nV/9J3C5Ts=;
 b=l9GLdnpD7w5vIlZqCXUAZgSgTXSFeHm6uuPB6AXAQPZIWDg8mKd60U7NCUVOcJNpUD
 TTit2PC1NXNOeKirNlSJnd9jYpjHK2A4qMDM/5+ztg4+SU3THQU79cIT3mxPZj40jJFY
 d8krbc7CIEdTR2ApXbFApXr7gkwdMIWshFiPms667BKFhKVb7MGcB9Es40C1J5LQLkWL
 x/KOp3uEX6Q+5txilhT1kEtqaIe9o8Ig7BEId3bsqHzj20TtOFhjxoQbFjzyT6DiJW8r
 I6r8xa+xsMVcj+6clD/3O9+SqIR8bPAdVBSI1CEh5ghzzM7pV6rBIQrjGGXw+VP8Irv9
 IJFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797762100; x=1798366900;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=hFHEG23qLUWcMs4nR6j7LCuX+CODgTwt5nV/9J3C5Ts=;
 b=jPi4NHtO5OeFW2lWOrfBik1Gpa30eiqzo/cnAhd7Aj+mii58JXDoFNojFReD4Vqx2W
 yOYj3bWDU1Tb6PKM1ci1hm0mEBiso3cT9F5t+rCasSmMlaE64S8ZtB3bIjTs/rCSLFVr
 ebLedy3SvjPmvwvimBkxj23GdRTjjwDypBXXjAizTCETtANpUmfwT2L+ipIMMZBuFeMi
 26p+Z0MMgLCpcxCRXlO1TNUQcBTyFQKb7+C7mxda3eitn2x64ZuaOSxUXe8GJXaALhS7
 zv4VuX1ZeJL/GOs0VdkUkNQXLGatoZXLX/Gshm9u9YX+qFp3r7YGupgcwkHo/Nz1rBnU
 zKzw==
X-Forwarded-Encrypted: i=1;
 AL+hErH/OzJcFkwL8aimcvC1gcmRpk/I0n2neporDhNkGdyl+Eg4wh2lB9Yf5AK71yZjxN3HlfSHXgkMCq4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGarEd/Xd/RfxXlshn/m7/+KM1IS/0x+ETQo0QWx1Ox+FSGyazq
 1yzSYAMESmlEgBoBH5KCMJBOIvbxcpL7yP9QsIMM9QCcfy2cPGgX3H/j
X-Gm-Gg: AZFdTZeWk0FFZuGTZulegPmKSKvwg9ogcVfVeBCVsgXqVLCCr2s4TrImoeuOq1v+8yT
 uwsYklrhGCVWLP2uY8vYPKIStTAQ6z2laMfs4MskkjVTst2HKnU9IEABjO7/+pQvzxjdD4k5V3X
 1kLBEKIjMXxwmlLfAaRQDXCa0pljptFfD9ojJWJAHfzQ/emcENGss1a0MBlQzeS8JKD+RCJ/P4c
 psov/d9bWdma8vfxbp+jKkU6i/obPFjWOw767plbRBjl1lVQq1z3LrMH8LWNbXXAz1oZpxYLBqH
 ihqN9xUjVY/Fa5+SmuIfCxzI5hol3XixkBE9Ck6n7pzhnu+PHH8qQE/Scd4DyS+vC6kKySPdxmW
 pEUFiH0XVZxotAUuxl4ZA81nysH/svSBTZodtGsJAh6H/41BZfzJCpJ9nUu4ErNaR5kDnYRXRaz
 3PIKfi/z99u0wT/txU8J4mZ9Oo9xhj2V7U1tWFNbBsp9AIq7xT8kvrrL7a2XQIhpazc1aEP4hgY
 bqrqCsYgLB1LfkrHz3fekvDCZ/x6+L3cPTd3SM1aitkkg9j9vLUJJ1B7WFunI6OiLuY2TZm8z5V
 vGn+JsH78tfy+BSGLLm9EiW/qXYiHEVfma6o2Dk4e0ne/Rs/GVioJm1NP+t4EFRdkcib
X-Received: by 2002:a17:90b:1c0a:b0:3b9:836b:c850 with SMTP id
 98e67ed59e1d1-3b9b405b4e8mr5284652a91.3.1797762099768; 
 Sun, 20 Dec 2026 02:21:39 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9ae221f3esm6485706a91.0.2026.12.20.02.21.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 02:21:39 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Qiang Yu <yuq825@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 lima@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/2] drm/lima: fix integer overflow in error task dump
Date: Sun, 20 Dec 2026 18:21:28 +0800
Message-ID: <20261220102128.1492541-3-wirsbf@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220102128.1492541-1-wirsbf@gmail.com>
References: <20261220102128.1492541-1-wirsbf@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

lima_sched_build_error_task_list() sums the size of all task BOs in a
u32, which can wrap with large BOs. kvmalloc() then returns an
undersized buffer that the following memcpy() calls overflow.

Compute the size in a u64 and skip the dump if the accumulated dump
size would exceed INT_MAX, the kvmalloc() limit. This also keeps the
u32 dev->dump.size from wrapping.

Fixes: b78edd46f6a9 ("drm/lima: save task info dump when task fail")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
 drivers/gpu/drm/lima/lima_sched.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/lima/lima_sched.c b/drivers/gpu/drm/lima/lima_sched.c
index 5e418ed39..2850f75bb 100644
--- a/drivers/gpu/drm/lima/lima_sched.c
+++ b/drivers/gpu/drm/lima/lima_sched.c
@@ -281,7 +281,8 @@ static void lima_sched_build_error_task_list(struct lima_sched_task *task)
 	struct lima_dump_chunk *chunk;
 	struct lima_dump_chunk_pid *pid_chunk;
 	struct lima_dump_chunk_buffer *buffer_chunk;
-	u32 size, task_size, mem_size;
+	u64 size;
+	u32 task_size, mem_size;
 	int i;
 	struct iosys_map map;
 	int ret;
@@ -308,6 +309,10 @@ static void lima_sched_build_error_task_list(struct lima_sched_task *task)
 		size += bo->heap_size ? bo->heap_size : lima_bo_size(bo);
 	}
 
+	if (dev->dump.size + size + sizeof(struct lima_dump_task) +
+	    sizeof(*et) > INT_MAX)
+		goto out;
+
 	task_size = size + sizeof(struct lima_dump_task);
 	mem_size = task_size + sizeof(*et);
 	et = kvmalloc(mem_size, GFP_KERNEL);
-- 
2.56.1

