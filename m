Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE638606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 19:07:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jvaZVz0s
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3219F10E07B;
	Sun, 27 Dec 2026 19:07:21 +0000 (UTC)
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com
 [209.85.221.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D718610EA1C
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 19:07:14 +0000 (UTC)
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4f10ba7c9beso3508594f8f.0
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 11:07:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798398433; x=1799003233; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LjFNPsgS4YMk8+sZgK2FtV45FDf+Llh4WgFzCpWwYeU=;
 b=jvaZVz0sE/9PyZbhHUfV+MXNXkwUElhJa/7o3Fl9SAdZDrtCUtNqg/MXro+FUG7iT5
 g5zW/saAtriWn74ASMhARPwGymfaH+DwmL/7oCgZOC7mCZdLYD1fKrUxLIWBYfBM/cYw
 JkiPpXjBmhb97K2fMgCTYV6/c2tEK6Qjs7N+lQE97whY33iytdjrSMwhAJyqambKLTKE
 UxmSJAgogYLBGGBMQJzw2j4S//ZBGKbvQYx+GezCsKxgH2FmlK8KU1SAj09esIl6n8W+
 pWHOINy5aLqUCsxJuXcqRfO4eEM5RX3+/e9wYmqxzLxiwy0dDf2TDOBeZzGCx2YAFUNP
 PSPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798398433; x=1799003233;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=LjFNPsgS4YMk8+sZgK2FtV45FDf+Llh4WgFzCpWwYeU=;
 b=o2mOYyhbjH0d/vlPldogYFAfPAGthiAu73Dm4lnMwcJjM9tWDXrHpu37s08i4jLxuB
 kOTXt9qzV3RejSx7Bi8M0cT1S9Keeks6eUOaC7sGigOqiuT8jNXV0TiFEGaVerPyOJsm
 kM8sivMuNpF0aKcZTpJuVTiAhX1bkvQOvdsPuLF+8etqt3KA2tuaHPp7qa7ye/S9pvzS
 EbYh40W1YQ+92eU64jfaANsxaWzV32ox+hs7Lmgxpk/i+1+BkFM5HafNpRk3v6NWbZfd
 EI4mV1DR1O/PH1DQC9qWSytO1p/qoGWxv4Gy/aZLJpkllBLfbixj6mkRLz7CoTFP/5Pa
 hd3Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEzgr81Wfzz1e/wQemXZ0+o8ZvS04SA4y0UWZ9PNsjIuq/dBzwtRt3O8XvfUNQV8ZglMkj+CdZZChI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGhY4Fb9Kd1hsk/m8XwKARbrx1rltnKztPPXj32OjM2aUYVcSNl
 xvqQxyJfoqaxuhf0MeBF+DwJUeJUIeGToqExkn5T8ynsHloF6pFtRrU7
X-Gm-Gg: AZFdTZcj00xb73m6FwdcrIfJQTLLKOtSqeY0gNELwJRvjA+24hR7gF5yz7bm8JihFKg
 mYSKaX71WRTm41VoYTWAVrNmIqd2wCfewCKP+YKtP7mnYP5DDPmSViNQloefzDrWCGROcv1vMDO
 QLUFlzHGQ4t1alD5aXQ7amwLfYbqXG+4pHGrKhe7r8vbgN3AwFBo/SYD80lrk9WuiekIq74NeLY
 NkfzDscS6fK3/XeumlChtwJ3bfkkSiXmb4TYHDyo9Ztm36HN8USMBilK1DHcsNfEewe4KzSHaO3
 S6m9ZbwaqttGE/eLIm7RKrh6xasOnjp2rVaKZPjcmFYqAIa6rQ2ES4rmDQFAr1ctJjllBR0SvdD
 0fIl/xiCHkC3Gf7RzG5hTbv8dQO7xPY2/iqh2Lu4j6QazA+IE1kezWVNikAz8BfOaFZTJg/+xhM
 YA30ibawXGzHCqmveqH0cZLWOkc5FdfgRHDnu6rOKd25ST5pJgW9ZHiBtfO8rsBjG0Azo01trf6
 ZbPyVVxZvr5QzIJLMDLkYdT4Qb7BIGCda7QGZAKzS9Iku8TBJsgxHjd6wkhbGenpvExCrjkTNFO
 MDVNFGPb2APPO88NQULdT2hUzlSCqHw2k1q5PZPQKs71McerLAvG0i+n2n6n72+k0YJzc21hpGp
 2knYK2uTiGHsbPzCwHg2RnqhSjz7i7DFFBQ==
X-Received: by 2002:a05:6000:240f:b0:4f1:5b2b:5a52 with SMTP id
 ffacd0b85a97d-4f15b2b5ebamr12036055f8f.8.1798398433135; 
 Sun, 27 Dec 2026 11:07:13 -0800 (PST)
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
Subject: [PATCH 2/2] drm/amdgpu: don't set the valid bit for doorbell PTEs
Date: Sun, 27 Dec 2026 20:07:10 +0100
Message-ID: <20261227190710.877490-3-gyula.sbk@gmail.com>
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

A doorbell BO mapped into the VM gets a valid system PTE, but the
address in the PTE is the BO's offset in the doorbell BAR and not a bus
address, so the GPU accesses low system memory instead of the doorbell.

Nothing can depend on doorbell BO mappings since the address was never
right. Leave the valid bit off like for GDS/GWS/OA.

Fixes: 5f2f78314c5c ("Revert "drm/amdgpu: don't allow userspace to create a doorbell BO"")
Cc: stable@vger.kernel.org
Signed-off-by: Gyula Sebok <gyula.sbk@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
index 91b43c3a8815..b6ced187220e 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
@@ -1451,11 +1451,12 @@ uint64_t amdgpu_ttm_tt_pde_flags(struct ttm_tt *ttm, struct ttm_resource *mem)
 {
 	uint64_t flags = 0;
 
-	/* GDS, GWS and OA offsets are not memory addresses */
+	/* GDS, GWS, OA and doorbell offsets are not memory addresses */
 	if (mem && mem->mem_type != TTM_PL_SYSTEM &&
 	    mem->mem_type != AMDGPU_PL_GDS &&
 	    mem->mem_type != AMDGPU_PL_GWS &&
-	    mem->mem_type != AMDGPU_PL_OA)
+	    mem->mem_type != AMDGPU_PL_OA &&
+	    mem->mem_type != AMDGPU_PL_DOORBELL)
 		flags |= AMDGPU_PTE_VALID;
 
 	if (mem && (mem->mem_type == TTM_PL_TT ||
-- 
2.56.1

