Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A092606A6A2
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 20:21:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WVkKh9bC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7EA1E10FC6F;
	Tue, 22 Dec 2026 20:21:02 +0000 (UTC)
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com
 [209.85.128.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B050D10FC58
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 20:20:40 +0000 (UTC)
Received: by mail-yw1-f174.google.com with SMTP id
 00721157ae682-8b8dd58ed59so11440987b3.2
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 12:20:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797970840; x=1798575640; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0Skwo1ujVR5K8y7zhLGoO3vhWzkip/mmStfrBYlBUbU=;
 b=WVkKh9bCzpXt1lehkBClaLEsWsA9p52QyNesFaJ1AMGLnl4NOmLMPG52iQDwjlDEPC
 N46pD+XjCn4RCny1S8BujrA1WQMp03GA2fZV05UmFtdIn2HpDWlxMdjAGgKmiZex6QkK
 Wt9qbIJmBbMJK68FhhsPp76BXlmgvmxJpeOve/7+owr8QxVN5uImSjnO/T0G7nzFqP6j
 yCHQbbFE81nnrRSgXEAwtU4CkncdHRl9rTW/CkYxJSpY9ysnjplsZK/lj92pXcq/A3V4
 JL7D04pXtwcBjDyizcYmgNeg7oq56YNJFXplhwhaYSA0PIQ5Fmx68PVCvf0demfwI0LZ
 FGYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797970840; x=1798575640;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0Skwo1ujVR5K8y7zhLGoO3vhWzkip/mmStfrBYlBUbU=;
 b=fSgWvJcUj7CT+QP/jP8R3wglr37EtKphZ3rpSmsXcYUa9mHaF6+g4EGZfSZfNf0nbX
 0aLzq3v+wR0bymP9JAkNmNdcijmmQO1/ppP81d+SaATYN+daFunhyxUlFoUmfl+jULhE
 wO7WzmOhtKobhXnherTpzTwfjtzwVFkh0uBBGrN2Qf7F1MjrH0plM+FvQWs6ycnF1onO
 5Vi1ZInnokCiWTftq+YSV9XbPtac9n0+zz9WzR++C1ZKovGxGnIr0aFSotYyijvwnbw4
 uaw2TahacoKqbsybmHH6pFOKgDDIiXEEXunCFbMugQcKtH1cWWf+Zbr3AoiSRkacgbQu
 BoAQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEEXSctig+MYOpAtZ1PNRXoLUM288HzTDfr6lrlUQypYlLZkz6E9+v7LeEAjcXSIHXySu+lxu9mKLA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHfkKmCsgFSEetldYm+9W85YaVBo2PoRIORvVOys2eG9zE/Qz37
 d3/+2wKy5sFJFuiZKQ+5Q14mVf9Tl1Sxj2lyZyo1LQyz1ovxtoNHA0/W
X-Gm-Gg: AZFdTZd1aCgTs+6b1LTuOZKahcXkAgbIOOVmXJEh1Ty0DQ880vJYTiw4s6f6WYwAY63
 OyVKiFcNZE6VtZnkpn7230Ol6E6pjJhrjYgh2/v+4SRlZCBf6VSSNzanVvno0iHZdLBHf7XO1pu
 usf8tBhxAVOZgrUGctj/uxE0OSk1V8kmkXB+orLdc/+6otIa0+GBju3xVT4R4fLifbrQuahpd2V
 xNmIbL/MwoWjys/McSJHW82m6pkuPjhTYzXVALsylN3IQT8ZnvWW/xW86syFQcCRjEhX2kzX4tJ
 zPoMRcDS5SHzVc+qEF+Jd6dtJ2IkFLRzTe7DwDYIuBd+lnOC8qDd3kX/INfefqOhLCz8D69eyR+
 IT4Bo4Xo9iG16vBMk+TzdB2Wyq7NNbZ11p2awnORQSjGYGw1Klh1N+TMrfrLpFUSKH6L1uyyjJt
 xzd4HWLTHcTVoV3SfhB+LTHI7AK5RPpBWw8CCuCZh+vxVkl8KV69nTTUgRMLdufQDUjdX2TuJsg
 5tsQEcQxilotjqdvZPmMmXhSli1cGHe9cf+FF70DbWB/vRn387Hl2nax+zSSzUw8oF6OXjfuGbS
 TMYhh0fd+h/hNuLV+tPW5xZzOySK5sDSJPrmepX/iKhWheakaHXkZBWdZQ19E+vvB4t9cVwVGIy
 JrpBsMCeJ/MMnlbj9M9jHUiZ1Yo59Tvd5vMFQ/1zGELjrXbn/r0/eXNLsn3scVHeHudtJ126gV6
 pd3npwo+Nq
X-Received: by 2002:a05:690c:1a:b0:8b9:221c:1b2b with SMTP id
 00721157ae682-8b9221c1b7dmr5143157b3.67.1797970839587; 
 Tue, 22 Dec 2026 12:20:39 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b9226bd983sm6527577b3.40.2026.12.22.12.20.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 12:20:38 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
 by framework [203.0.113.13] (msmtpd) with ESMTP;
 Tue, 22 Dec 2026 15:20:38 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:20:31 -0500
Subject: [PATCH RFC 5/5] drm/radeon: flush only written pages of GPU-read
 GTT BOs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-b4-parisc-radeon-coherency-v1-5-116577b78bd9@gmail.com>
References: <20261222-b4-parisc-radeon-coherency-v1-0-116577b78bd9@gmail.com>
In-Reply-To: <20261222-b4-parisc-radeon-coherency-v1-0-116577b78bd9@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-parisc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3603; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=teGDGBiIkXnC0c2bhvn8J8QqaOKh4XxvVeY2GwYA8tQ=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bneXTXC/MkX37KrNxqvSTeZULLV+eaPh5E8GyRq9m
 gDTv6wPOiayMIhxMViKKbLErVdkmdW2Y6nPaelfMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 IZChY8TAxSkAU625g5Hh+4UA6d5TF81XBbdtZWluZj2+4HWFEVezkn3ooc9zNJgWMvxPOxN8w/C
 L+9Iq0daq20VW0t0N+oyaH9eZPv8iVerjZ8MHAA==
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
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
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,RCVD_ILLEGAL_IP,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

radeon_cs_parser_relocs() flushes every mapped page of every GTT BO in
a command stream. Mesa maps its 1 MiB upload buffer into userspace, and
on an HP C8000 flushing the aliases took about 160 us of each
DRM_RADEON_CS ioctl. piglit's arb_sync-flush-readback, which submits
300000 small command streams, took 163 s alone.

For BOs that the GPU only reads, flush only the pages that userspace
wrote since the last flush. BOs that the command stream may write still
get every mapped page flushed, because userspace's clean lines would go
stale.

On the C8000 with an RV730, this cut the alias flush in each command
stream of arb_sync-flush-readback from 161 us to 28 us, the CS ioctl
from 234 us to 96 us, and the test from 163 s to 121 s.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/radeon/radeon_cs.c     | 3 ++-
 drivers/gpu/drm/radeon/radeon_object.c | 6 ++++--
 drivers/gpu/drm/radeon/radeon_object.h | 5 +++--
 3 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/radeon/radeon_cs.c b/drivers/gpu/drm/radeon/radeon_cs.c
index 1bbd7db63e19..543b1ffb737d 100644
--- a/drivers/gpu/drm/radeon/radeon_cs.c
+++ b/drivers/gpu/drm/radeon/radeon_cs.c
@@ -204,7 +204,8 @@ static int radeon_cs_parser_relocs(struct radeon_cs_parser *p)
 		mmap_read_unlock(current->mm);
 
 	for (i = 0; !r && i < p->nrelocs; i++)
-		radeon_bo_flush_user_aliases(p->relocs[i].robj);
+		radeon_bo_flush_user_aliases(p->relocs[i].robj,
+					     p->relocs[i].shared);
 
 	return r;
 }
diff --git a/drivers/gpu/drm/radeon/radeon_object.c b/drivers/gpu/drm/radeon/radeon_object.c
index ef7ed80d5cf4..3eee9bef371a 100644
--- a/drivers/gpu/drm/radeon/radeon_object.c
+++ b/drivers/gpu/drm/radeon/radeon_object.c
@@ -294,10 +294,11 @@ void radeon_bo_kunmap(struct radeon_bo *bo)
  * radeon_bo_flush_user_aliases - write back and invalidate userspace's
  * cached mappings of a GTT buffer object
  * @bo: buffer object, reserved
+ * @written_only: the GPU only reads @bo
  *
  * Call this before the GPU uses @bo; see flush_mapping_user_aliases().
  */
-void radeon_bo_flush_user_aliases(struct radeon_bo *bo)
+void radeon_bo_flush_user_aliases(struct radeon_bo *bo, bool written_only)
 {
 	struct ttm_buffer_object *tbo = &bo->tbo;
 	struct address_space *mapping = tbo->bdev->dev_mapping;
@@ -313,7 +314,8 @@ void radeon_bo_flush_user_aliases(struct radeon_bo *bo)
 	first = drm_vma_node_start(&tbo->base.vma_node);
 	if (!first)
 		return;
-	flush_mapping_user_aliases(mapping, first, ttm->num_pages, false);
+	flush_mapping_user_aliases(mapping, first, ttm->num_pages,
+				   written_only);
 }
 #endif
 
diff --git a/drivers/gpu/drm/radeon/radeon_object.h b/drivers/gpu/drm/radeon/radeon_object.h
index ac4eac949a2f..6877359ee690 100644
--- a/drivers/gpu/drm/radeon/radeon_object.h
+++ b/drivers/gpu/drm/radeon/radeon_object.h
@@ -142,9 +142,10 @@ extern int radeon_bo_create(struct radeon_device *rdev,
 extern int radeon_bo_kmap(struct radeon_bo *bo, void **ptr);
 extern void radeon_bo_kunmap(struct radeon_bo *bo);
 #ifdef CONFIG_PARISC
-void radeon_bo_flush_user_aliases(struct radeon_bo *bo);
+void radeon_bo_flush_user_aliases(struct radeon_bo *bo, bool written_only);
 #else
-static inline void radeon_bo_flush_user_aliases(struct radeon_bo *bo) { }
+static inline void radeon_bo_flush_user_aliases(struct radeon_bo *bo,
+						bool written_only) { }
 #endif
 extern struct radeon_bo *radeon_bo_ref(struct radeon_bo *bo);
 extern void radeon_bo_unref(struct radeon_bo **bo);

-- 
2.56.1

