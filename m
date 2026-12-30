Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF9FA606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 15:28:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ksMS9Pky
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5373010E5A5;
	Wed, 30 Dec 2026 15:28:28 +0000 (UTC)
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com
 [209.85.221.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BCD5E10E5A5
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 15:28:22 +0000 (UTC)
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4efce28383aso4423553f8f.1
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 07:28:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798644501; x=1799249301; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rRoOBQjy2EwkYdFIBFQnFjEg+Lp/9lNPEl+MsVHeof0=;
 b=ksMS9PkynaakIvIQCWAjhcfarwQ4nGWGYTnLU4TX+FDIOlnZeK+sN7LqRVqXgSI1eZ
 YnR+7pufbeG5mkdTlsG8g6L10B1CKoq8U8aAfStL59xziRwdmHmkkZPyg8jIZxQabKef
 8XH0unEFRX4zNKqRtulHGnq4rLogBvdwQwdNHhdBnhKkZZle2xPrguqN8gzNc6qdIUq3
 bmkTg2s2GbxQWZn3VCKWliF3oUG8gkr0UIsX2OwT9uWuU8oPmfLUpshBhuDKlu8MHGYh
 xKK1gQOQBRPNpDYzEcAf25M8LV7004FyO98JufmtUxCwUDEbD+ZsUF0Djmi3VdwvWjXm
 4afQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798644501; x=1799249301;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=rRoOBQjy2EwkYdFIBFQnFjEg+Lp/9lNPEl+MsVHeof0=;
 b=1Ac1qqzouN6dsrVYvvku31AFukGQpv2g9MAzduETkycp4Cx3JRIB7Aed6kl0EbhMaX
 Quhc+8JHVujlWvxksG7ixA5fymiovb6LmSLgRuUuXS/1/OqkXWH98mn2hgRiAWj+juP5
 4vIq7XCK18JQjHo/GJs26cUp7iUdwa/OJ5WpY67pbcgAJ1YRW9f/JjUBzN76I62kEJ7W
 dk24Qn1bkI0gJh+JHlRFOOw5StUohRUlxUjS3NRRao+EQ+g3WYkdMNfDLAvaSDPZI0ME
 iuvcm4sBig/HcahQK+cHfpPMOQUJXB6UHY975bTQP/WakTGi8C6B4BMMBjhsuj6vP/lm
 CLqQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG6+Vz0WlT5AUPgvzeZPWpqxR0+sy8OVS2FZJseBNKNuAD1zJzuH1SBlTPcqSQmS6QEjnZgfF4l6Fg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE/agHAOJTLavV07yfG4oKLC89zlKpptr8Fhf8+qepCif1tKMWA
 8P/A5N3YohOlZJKpHwkLLc4LV0n4OYggJL1KiPcz/QxzlScn+fdHaZXt
X-Gm-Gg: AZFdTZevbMVmAzThpNYqXn7pXRaHE4OXLGF1cqBKHNhVs7jg2/NBohVCaVgC5zv9Fns
 QVrgN3IUW3UCXvsKPxy77tCYzQT95CEwdXr7koUsV3HVMFFGCQXbMtR9YPaSTZh2miHt0WFA2Th
 DOxJWA9vScxL2pbQq8hSVLM9qgePnrycK+lKU8ai8XXPrjCCuPJBJb8AqGPRa56kc/780LVz6Th
 WK9OlraUBzP5av91VgoqtiTcnC/L3PFD7oUqF5QOc176KTJ4DNpxa2r6LhaB1LPgIZyffpCm2KG
 g5FbP0a6Bd2ecJXmfpPQ/uJSjSZ02Da9vQj7qMbbj4iOgRdUu9bjJZ4We4UJC+gE2W5xPqt5non
 wP8icDQuymZ1YF6Mjzu+rNZKryMRIDf8DDpVEp8uPSysCvv4utzy5erfpxXnc6XVrMHrcR/lt6W
 8G/Rp8F7f89Uju/ClEzpPyibY4bRnhNr0xe1x56Sdl69c9Qyie3HRohaHjhX7EDkfvMMUqdu4BW
 rrBmn662/4PFkkNPag4Ot69crnnmELzvPMdVqk1fwy68HY/IGmHtenkeEHZuZLaaV1oI3Nl9KgZ
 qw8k2e4mB1g4GlqTNdapicMptjmBnrKMusixOR63zciyGVpypolei2fJVxoPD+jqjtM9C2zOMco
 xlVBgW3d5FUuJj+mnHi56l2IHqIEwCw/xpA==
X-Received: by 2002:a05:6000:4387:b0:4ef:f1e5:f376 with SMTP id
 ffacd0b85a97d-4f00dc0457fmr40215727f8f.39.1798644501181; 
 Wed, 30 Dec 2026 07:28:21 -0800 (PST)
Received: from sebokgyul (20014C4E32CDF6001DBA4CC705D27875.dsl.pool.telekom.hu.
 [2001:4c4e:32cd:f600:1dba:4cc7:5d2:7875])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f15dfa20e7sm31192220f8f.4.2026.12.30.07.28.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 07:28:21 -0800 (PST)
From: Gyula Sebok <gyula.sbk@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 Felix Kuehling <felix.kuehling@amd.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, stable@vger.kernel.org
Subject: [PATCH v2 2/2] drm/amdgpu: compare the userptr pages with the BO
 locked
Date: Wed, 30 Dec 2026 16:27:54 +0100
Message-ID: <20261230152754.8294-3-gyula.sbk@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230152754.8294-1-gyula.sbk@gmail.com>
References: <20261230152754.8294-1-gyula.sbk@gmail.com>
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

We compare the userptr pages with ttm->pages before the BO is locked, so
another submission can still change ttm->pages after the comparison. We
then don't update ttm->pages and the job runs with stale pages.

Suggested-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Fixes: fec8fdb54e8f ("drm/amdgpu: fix userptr HMM range handling v2")
Cc: stable@vger.kernel.org
Signed-off-by: Gyula Sebok <gyula.sbk@gmail.com>
---

Notes:
    v2: new patch, Tvrtko pointed out this race in the v1 thread.
    
    I could reproduce the race without the patches, on an RX 6900 XT in a VM.
    With both patches applied it didn't happen in 1000 rounds.
    
    Trees without the bo list mutex need 1/2 first. Trees which still have
    the mutex should only need this one, backported by hand.

 drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h |  1 -
 drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c      | 23 +++++++++++----------
 2 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h
index dcb2510742a0..4390a9d600db 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h
@@ -38,7 +38,6 @@ struct amdgpu_bo_list_entry {
 	struct amdgpu_bo		*bo;
 	struct amdgpu_bo_va		*bo_va;
 	uint32_t			priority;
-	bool				user_invalidated;
 };
 
 struct amdgpu_bo_list {
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
index cc32f32b31e9..3d14414d729f 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
@@ -921,7 +921,6 @@ static int amdgpu_cs_parser_bos(struct amdgpu_cs_parser *p,
 	 * amdgpu_ttm_backend_bind() to flush and invalidate new pages
 	 */
 	amdgpu_bo_list_for_each_userptr_entry(e, list) {
-		bool userpage_invalidated = false;
 		struct amdgpu_hmm_range *range;
 		struct amdgpu_bo *bo = e->bo;
 
@@ -933,15 +932,6 @@ static int amdgpu_cs_parser_bos(struct amdgpu_cs_parser *p,
 		r = amdgpu_ttm_tt_get_user_pages(bo, range);
 		if (r)
 			return r;
-
-		for (i = 0; i < bo->tbo.ttm->num_pages; i++) {
-			if (bo->tbo.ttm->pages[i] !=
-			    hmm_pfn_to_page(range->hmm_range.hmm_pfns[i])) {
-				userpage_invalidated = true;
-				break;
-			}
-		}
-		e->user_invalidated = userpage_invalidated;
 	}
 
 	drm_exec_until_all_locked(&p->exec) {
@@ -972,14 +962,25 @@ static int amdgpu_cs_parser_bos(struct amdgpu_cs_parser *p,
 	j = 0;
 	amdgpu_bo_list_for_each_userptr_entry(e, list) {
 		struct amdgpu_hmm_range *range = p->ranges[j++];
+		bool userpage_invalidated = false;
+		struct amdgpu_bo *bo = e->bo;
 		struct mm_struct *usermm;
 
 		usermm = amdgpu_ttm_tt_get_usermm(e->bo->tbo.ttm);
 		if (usermm && usermm != current->mm)
 			return -EPERM;
 
+		/* ttm->pages is only stable while the BO is locked */
+		for (i = 0; i < bo->tbo.ttm->num_pages; i++) {
+			if (bo->tbo.ttm->pages[i] !=
+			    hmm_pfn_to_page(range->hmm_range.hmm_pfns[i])) {
+				userpage_invalidated = true;
+				break;
+			}
+		}
+
 		if (amdgpu_ttm_tt_is_userptr(e->bo->tbo.ttm) &&
-		    e->user_invalidated) {
+		    userpage_invalidated) {
 			amdgpu_bo_placement_from_domain(e->bo,
 							AMDGPU_GEM_DOMAIN_CPU);
 			r = ttm_bo_validate(&e->bo->tbo, &e->bo->placement,
-- 
2.56.1

