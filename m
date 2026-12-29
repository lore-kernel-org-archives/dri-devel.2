Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83286606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 12:42:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kkFvkwp3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D62BB10F27D;
	Tue, 29 Dec 2026 12:42:37 +0000 (UTC)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 870B110F1BB
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 12:42:31 +0000 (UTC)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bf379eea15so11326395e9.2
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 04:42:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798548150; x=1799152950; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SDmjIn/b9JYK2pjBN6MxkFGZzcinH/KDJmuQcLfByAw=;
 b=kkFvkwp3kEOg4Fv4g4vq+U4pcD219HAqYxOSZMLqAzjnA4QUxvKkQ4WB4+d+9rOi7P
 B0jv/DkhfxX3MVyFhYEheyH0bVO8f4TDN/RjqCMLMIXfsg/VhOmsD680h2T22hllpCmn
 oYuk2FZS3yYUMqM4fmPbOZF8/CbtYS9jiq30iBWf4re4OYDQN+jr8r37tVrInhI3ok5J
 qOQhLJl7VCkM0QccxCUdkx7BnARKk76IdF2crx5FS+MqN+oRHclbzsK5cHPobdwgHyEn
 0nlCiAtKEHMW1jI8GMwoyeM8Jwyb1dfOcOUmIQpuQT39VE8d3Lqwfn9z+lkSIUkl38fy
 2scw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798548150; x=1799152950;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=SDmjIn/b9JYK2pjBN6MxkFGZzcinH/KDJmuQcLfByAw=;
 b=Ydg8H9wOeGGN/D14QOD2t86Ks0NCik8zsY6gyuo4kXgfi4xsz6dK0rwwIMoN9c0fpO
 Jo4++B1W8CHuZw5Mc1Pua3eLv6MDU1/SmbiWXtodk+/kO8e6oBuTwS9TmYUYA+yw3L4+
 u/BYTa6x98MWPThK3zn9qi9KoY2SwgcHT/tM2n5p3BCHDXkgwP0HmC18T5mN46pc4j1M
 bJb1C8/l+msZ2kX66pdb+x7wQ35sKR8+y/2am3W0+zVEsB8hYEl2r/2ZtR4yZZkYD5/y
 4aZe72gjnuMfTMY/9K2L6G5zoOO+KQxMKCfYhL6zyw68ZZelYcXb5Ucf8L8w5VOgJ7Co
 vP6Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFEfLe7ZBwPV3zl77zFaPlANTt0SejXfOyuITWIik6RlOKodel1+OUYvkr95SEoCoTJVECL5rnH+dU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE0hPiWgyXCB+oVpnoV2uTKRtxUW3hH5K4l2rKx3Zle3ocLoecz
 855doMqCFTjZA5sdLw8L952iQvCdKVCDJxqMwC/aTViXQAjR05RN8wk7
X-Gm-Gg: AZFdTZcQA2mrmBs4XKsBxhtYI1EM4leU3ZFVkpvSVwBKoPMlfE6HdaU0C6mEIRzV3IR
 2/xaV/xDgsKXliIJiCIdkmMqXFfUjGUGeh4M/ejKtv4mbr0DBQLjRMv77q3d6AVSBbo/YHtxMKD
 pb8M8zvSROwdDqX2vrzjY4BvNbGQKPgxI6jYQXvWoR/7Rmcnp3lednCMfK+wKNTGswfljv22s4Q
 LXG0Bj8aHzXyywj2OGacJLFuA3aM1hdONc++0+huT3HLwnaNYnJ/HRAhu5dlWatnechg+1bUvUk
 AgNAvYgX3CXO71B6sxC09fegUwKt2UKNv2EE8JAPu4mvlx2GpB+I1nJnzWDTYmYkoDcgWNkCW7O
 Rm0pYixg9WIH4rJa12krBpagOyT+PR6vrFk8RzoKmsVcWGeJmhSEOIrNDkSL6a2o70S7yap/XeD
 /n/FvAfDIBN+kN/1h2I/mASPgISwrm4RGg5vA8CpIioCpndKyYxvl6s/sQ/NntjPFEXSZsfkDdI
 scx5HFIEgR+qv5Fn4GbV/E11cFt7rDkcB7PDDR5brkUDOQTQFABvkgVX6TGK+T8Aqn2IYH9x9OF
 dred5WFG8kPRhu2equ51EjQuZrzICX0TLHqn9ven7qQkDF7922oYs+6GqI/zkqFZdyPqbzanR+O
 jWCWOIfAN5a5sq1QB+MYljhNSSaH07N3lJg==
X-Received: by 2002:a05:600c:a00e:b0:4bc:1aec:987e with SMTP id
 5b1f17b1804b1-4bdcf8b5779mr369496775e9.20.1798548149782; 
 Tue, 29 Dec 2026 04:42:29 -0800 (PST)
Received: from sebokgyul (20014C4E32CDF6001DBA4CC705D27875.dsl.pool.telekom.hu.
 [2001:4c4e:32cd:f600:1dba:4cc7:5d2:7875])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcebd9c2csm466849505e9.2.2026.12.29.04.42.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 04:42:29 -0800 (PST)
From: Gyula Sebok <gyula.sbk@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 =?UTF-8?q?Timur=20Krist=C3=B3f?= <timur.kristof@gmail.com>,
 stable@vger.kernel.org
Subject: [PATCH v2 1/2] drm/amdgpu: don't set the valid bit for GDS/GWS/OA PTEs
Date: Tue, 29 Dec 2026 13:40:41 +0100
Message-ID: <20261229124042.63203-2-gyula.sbk@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229124042.63203-1-gyula.sbk@gmail.com>
References: <20261229124042.63203-1-gyula.sbk@gmail.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When userspace maps a GDS, GWS or OA BO into its VM we write a valid
PTE for it. GDS, GWS and OA are on-chip memory and not VRAM, but the
PTE still gets a VRAM address and ends up pointing at the start of
VRAM, at memory owned by other BOs.

radv maps every BO it creates, GDS and OA included, so we can't just
refuse the mapping. Leave the valid bit off instead.

Fixes: d38ceaf99ed0 ("drm/amdgpu: add core driver (v4)")
Cc: stable@vger.kernel.org
Signed-off-by: Gyula Sebok <gyula.sbk@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
index 9ad3b6fa6853..91b43c3a8815 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
@@ -1451,7 +1451,11 @@ uint64_t amdgpu_ttm_tt_pde_flags(struct ttm_tt *ttm, struct ttm_resource *mem)
 {
 	uint64_t flags = 0;
 
-	if (mem && mem->mem_type != TTM_PL_SYSTEM)
+	/* GDS, GWS and OA offsets are not memory addresses */
+	if (mem && mem->mem_type != TTM_PL_SYSTEM &&
+	    mem->mem_type != AMDGPU_PL_GDS &&
+	    mem->mem_type != AMDGPU_PL_GWS &&
+	    mem->mem_type != AMDGPU_PL_OA)
 		flags |= AMDGPU_PTE_VALID;
 
 	if (mem && (mem->mem_type == TTM_PL_TT ||
-- 
2.56.1

