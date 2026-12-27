Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DADA606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 19:07:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PvPpNo3x
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B9E0C10E272;
	Sun, 27 Dec 2026 19:07:34 +0000 (UTC)
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com
 [209.85.221.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 344CD10E272
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 19:07:14 +0000 (UTC)
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4f154008758so1734648f8f.0
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 11:07:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798398432; x=1799003232; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SDmjIn/b9JYK2pjBN6MxkFGZzcinH/KDJmuQcLfByAw=;
 b=PvPpNo3xv3B0vGmdH0ot/sri5vujPR8pM4pkA9bKXLal4Qy6zFu2R0IB+RE+UvwuT7
 OoOXqm1zcmKFtrlgvEqfGuI/5za6/FYGJ08WLNoxVmi9mlRNxZ5GuvQIbeRdvw83zE8W
 MBcb7N226OoIbdEfihuPoDRVuOwXzdqISoA9LU1rx3NFP02s8y5l0C/c/YnvUr2VcPgN
 vtmWf759JwebK0x4doy1zBAY6Zr+EOeRDVJvhpG3BWl+lnfxx7OJiJm3WTkAUCI6gnr2
 /LUAFq30FSLcZCBSvUpNGHmYHKn8hIwgqy28qHv4wtDvDnvfOfrx7/llou40G64heVHi
 hv1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798398432; x=1799003232;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=SDmjIn/b9JYK2pjBN6MxkFGZzcinH/KDJmuQcLfByAw=;
 b=B+XjMWzboiJ4oA1JL6poVafaNSF7y/9UY1VESSb7t2wzvp+SS8p6ufrMJHxebvQOHl
 MzBCQgJ0r57Lx+rNybF09DK74FkjoiWMxnVGNapc2UlzbBhzdVz3/cavyB9QJnQc1gZ3
 GhTR+wVu68MvNUrEnumwX+EGZIlVmIIbpXTLiRmk5x0I731QSZeVStDJL3Jp2DYGdGJX
 Q6MUSBunV8XQo4tBEkvhPyntKdCsXYW5AnQGD94CpfmwPrNWiIl1QGFrKryquxNSC1nV
 Q8j1X5vxWgkwmCy3wRW42YAK0ET3bHkhYCk7EGd3ELqluyOnsX/L2pmREnnRvIMBqkPU
 u47w==
X-Forwarded-Encrypted: i=1;
 AL+hErEwabbOWOD4jBD8SF+Okxjbz843yNUOZvzBuIFlKzZPu91hxRs9KZ7PkwBIAs4q5Q+mkgQ0/1JLve8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGT8BdZP/qJou09K+fV9mo1hCuJlcMy58mdW1c++9GPK7elOJk5
 DyrArP/ijDXqvfcQP70tP1yk9XbFKMkrpQ2CSTOdvkzsAHu8SJ7LKKrW
X-Gm-Gg: AZFdTZfdyrpdFeA3YMIkVHcO2iS3b5Zc2QkWNgBz7LmiVDCyFQZuRvjdzH6QTL1c5wk
 CQTUmQw4WxaV+ujKc7hsi9CZRktvN3GalSJGOVydIXQn8gJiYxMqgP5Fv2zfnuDnM9S2bYbWgcQ
 ZXouveJbp8yKKW9fe1DfM1PsR3p6CmG+cAKOsnUdJmrdSXSuPf1Vcxp4hGzE05ayIyIPQDfxmUG
 A8/RFfk6vFgUiX/sZPBwgDPPrcdePlS9sYnuxvwaXpeNPmpYJE7EuRpByFlB6YUdGxqnbamdA56
 j83mdhX2ukDrI7tABwqGX6Fcm9j6i5vd9OrGYr87qcQ8NEHGywnDv2sD+dFE7DBvOo96jkOpVLu
 wdOwWRyYkCQBOkNSZvcIHtdCJGpuDp09inaIJ+4vTnndGVaSNuB5JlgDWgXZ1bEcN2nbJDoTq9C
 s/GA4cyqC5QeVoD7NkP9X9fCdAPqSAUn3Gg9ZS19zgFg842lL6ILt/jGgPpRuaEZKpq3sQsBRcZ
 oaGDP4BZU8VuS8sSSGlyAZh67NAD1zEKB1/Ppagw5ZBZC7A+Cjek58iwW5thkkJdRXvWwW5/ZNp
 7tb7iPdbT4UoifdJSNyq3cADe4zRLu4npqmiysn+zl7NPFdMeQdSXRnGI5uypQwEVmldBOId9mZ
 y+SoyVRf56/HsPOWitCkRyKfwjPUOLdS7gT3l2Hx47X45RF73Qgj0cTY=
X-Received: by 2002:a05:6000:41d1:b0:4ef:a931:2d12 with SMTP id
 ffacd0b85a97d-4f00e1d6b87mr27619323f8f.47.1798398432546; 
 Sun, 27 Dec 2026 11:07:12 -0800 (PST)
Received: from sebokgyul (20014C4E32CDF6001DBA4CC705D27875.dsl.pool.telekom.hu.
 [2001:4c4e:32cd:f600:1dba:4cc7:5d2:7875])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef09175d3asm56811080f8f.40.2026.12.27.11.07.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 11:07:12 -0800 (PST)
From: Gyula Sebok <gyula.sbk@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Shashank Sharma <shashank.sharma@amd.com>, stable@vger.kernel.org
Subject: [PATCH 1/2] drm/amdgpu: don't set the valid bit for GDS/GWS/OA PTEs
Date: Sun, 27 Dec 2026 20:07:09 +0100
Message-ID: <20261227190710.877490-2-gyula.sbk@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261227190710.877490-1-gyula.sbk@gmail.com>
References: <20261227190710.877490-1-gyula.sbk@gmail.com>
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

