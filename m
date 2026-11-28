Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B592D606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:15:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GX4TeCRM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CB5B010F18C;
	Mon, 30 Nov 2026 15:15:25 +0000 (UTC)
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com
 [209.85.208.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 61D4E10E4CB
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 21:16:07 +0000 (UTC)
Received: by mail-ed1-f49.google.com with SMTP id
 4fb4d7f45d1cf-6b88d143160so10814474a12.1
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 13:16:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795900566; x=1796505366; darn=lists.freedesktop.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=76PjzAMN7eMk1VIKIHeFhW+GsyPoOfFkOqyVIXrrbYI=;
 b=GX4TeCRMzG+Bf42Furx2Gli5AC4tkc8k7ebDk+jECmzQUKnYfla1n+TDJf9KcxBQpx
 CcamfP9kPzMTRTL+8x3ZiBtn4KdUyZKUgojtIIWtmXcpZYaiMvzLgmiLuAZSQcpOLr8E
 X7XLE7SDduYlnFfjMgGtuTTJjVLKGiUFlPcTtpj8mPnwdAkBd1hVUhvtayOz9CTgeoc4
 1MsB2xk/L+9lzpAG84cFaJEcRzXbRImXN2/VbLWF7/MeC0hiwf8Y81umitSrWxyp83K7
 I/3qCJvNZenFAgX0TCvU/adj8rvlQacQ18ECFg1hDDrf7w2co/N+SrZPkMZDVFBWJdaw
 5ggw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795900566; x=1796505366;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=76PjzAMN7eMk1VIKIHeFhW+GsyPoOfFkOqyVIXrrbYI=;
 b=U+5n7nQUUNjE2rBOzhiHpsAcMenfd4pIiLMjptqij7n1fiu7ErqQ6rGGNLzcnrfTA3
 j7ikPvzfjpNMcKZbJK47uKvWtYQUeVzwr86VgM0cc6RH+ato/su0Li7lXCvT6YpPeM9Z
 XpMD9amH6PLl+po9KNFD56I0BvSgtXpPeUzslZr8/T2PG7Ofp/A0ml8EGLvrD52lwo7V
 desEqjXQ8qj3uDcuNazB9A/BgiHhBffIH+7NljTjpjUj9JKaj8n29Gi/5/QLJ035Xn58
 iM/2plAA8nOeqy1I19w+y///Yr1RTxRiUwrmz0iA+JGSLY/zIx7iJHsRsDPttK1Ncqha
 E6hw==
X-Gm-Message-State: APuU4Z9k6fN2XA0iN+J4D8yNVJ2WBuK4SpJn5NbvA1s5OHcPcrXbcwqI
 ZSl5Bex49tamrlLcchf+2+ERMv6SRxzGZ21NSrOYOjKkoQTdwsUWPjW8
X-Gm-Gg: AZFdTZerrFROrjFm0l439psUEuFwHA3GxnZmmPHa2xrLViRY+E5pC6h6yU5mohO1+sB
 Tbyp2cuDx9QXW8i6uzud3FO5KF1WxqWIgH3hEfhK10J91LSfdtNroCCYpdmmWNcR1x88R3JQEot
 RActtxyONPkaGMhwIvpxB1OqWxKyunxwD24eBR+J4dcS/nA9EHd0hTmt+dBv68Mn0ppi96jYJQ1
 pTs+B4MyzIcKFQ7e1geYevJTeeUF4CJeKFo4mUTYs/+1VNB4X3Vy7xVoRgrK0BzwJltsr6v27U2
 Dxl1VBQz6FT8qONdaWVdTiFEZRYLW3vVidDgbD8aECLFr7RAbtcHDRoRqwL3/7Ik4DQupVwnrNP
 GlNUUzZ+gH6UpQJJTHdaFeh5wSKXwoVJX04QETuuv4tOjGj7ANkAekBH4bq/9TJTb3apQzs+o50
 iB83z2IB8zLnDBC4q2ybf1V17XMNcybMs7qzSEmrvOAqwvY3P+QWW3QmopPdbvpcfR8z9gPGjsw
 0ltG/FWc7WdxcuX9kJomzkhAYHPm/NaOmfJDxCvudriykuOXqHOCeEEVzMc1JHM/cg0KWR6pTIA
 wfJWM6xl3VWXWOMoMZfSYZ30BeV923u70FK/szWm
X-Received: by 2002:a05:6402:3645:b0:6ba:c85e:c0e0 with SMTP id
 4fb4d7f45d1cf-6bac85ec268mr13837217a12.28.1795900565417; 
 Sat, 28 Nov 2026 13:16:05 -0800 (PST)
Received: from [192.168.0.15] ([2a02:a312:c59b:a180:251a:f25f:80fa:af1d])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6bb1d49d992sm5606854a12.26.2026.11.28.13.16.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 13:16:04 -0800 (PST)
From: Artur Kowalski <arturkow2000@gmail.com>
Date: Sat, 28 Nov 2026 22:15:54 +0100
Subject: [PATCH] drm/tegra: gem: Implement vmap and vunmap for in-kernel
 clients
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-tegra-drm-map-v1-1-1f1a43f0ed8b@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMTQ6CQAwG0Ks035omTP3DuYpxMTIVawKSDhISw
 t2Nunybt6KomxZEWuE6W7HXgEihIrSPNHTKlhEJUssxBGl40s4TZ++5TyOnk5x1n2tpdgdUhNH
 1bsvvu1z/Lu/bU9vpm2DbPocdLGVxAAAA
X-Change-ID: 20261128-tegra-drm-map-a729e4d02835
To: Thierry Reding <thierry.reding@kernel.org>, 
 Mikko Perttunen <mperttunen@nvidia.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jonathan Hunter <jonathanh@nvidia.com>
Cc: dri-devel@lists.freedesktop.org, linux-tegra@vger.kernel.org, 
 Artur Kowalski <arturkow2000@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2578;
 i=arturkow2000@gmail.com; s=default; h=from:subject:message-id;
 bh=CEX4j6r+7ae+LjnvcBY5SSUj+nq+kGPPOkPBMq2bTck=;
 b=owGbwMvMwCVmYeTc/TaVxZzxtFoSQza3S9+fe3ITihMuh05gs6/a/u4hA/O+nXtf+t6Wqfurm
 iw7a/v5jlIWBjEuBlkxRRazh0JfeOZ5vd/wcmsnzBxWJpAhDFycAjCR3BqGvwJHlwXkfSv5rbzk
 e13JBHGmvJymm8qiG1ROH7VdxXaho5GRYem8JR41+569ecbRVi5nLdh8uH8hu/P2V0Ff5H9/veU
 7ixcA
X-Developer-Key: i=arturkow2000@gmail.com; a=openpgp;
 fpr=F60710C8D69E03A01A2801CD87A47D20C2709637
X-Mailman-Approved-At: Mon, 30 Nov 2026 15:13:06 +0000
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In-kernel DRM clients map their buffers with drm_client_buffer_vmap*(),
which go through drm_gem_object_funcs.vmap. Tegra only implements vmap
for exported dma-bufs, so drm_gem_vmap() fails with -EOPNOTSUPP and the
drm_log client sets a mode but never draws anything.

Implement the GEM vmap/vunmap callbacks with the existing mapping
helpers, and make the dma-buf callbacks use them.

Signed-off-by: Artur Kowalski <arturkow2000@gmail.com>
---
 drivers/gpu/drm/tegra/gem.c | 40 +++++++++++++++++++++++++---------------
 1 file changed, 25 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/tegra/gem.c b/drivers/gpu/drm/tegra/gem.c
index f76af733ea79..e52d2ee9f69c 100644
--- a/drivers/gpu/drm/tegra/gem.c
+++ b/drivers/gpu/drm/tegra/gem.c
@@ -293,9 +293,32 @@ static int tegra_bo_iommu_unmap(struct tegra_drm *tegra, struct tegra_bo *bo)
 	return 0;
 }
 
+static int tegra_bo_vmap(struct drm_gem_object *gem, struct iosys_map *map)
+{
+	struct tegra_bo *bo = to_tegra_bo(gem);
+	void *vaddr;
+
+	vaddr = tegra_bo_mmap(&bo->base);
+	if (IS_ERR(vaddr))
+		return PTR_ERR(vaddr);
+
+	iosys_map_set_vaddr(map, vaddr);
+
+	return 0;
+}
+
+static void tegra_bo_vunmap(struct drm_gem_object *gem, struct iosys_map *map)
+{
+	struct tegra_bo *bo = to_tegra_bo(gem);
+
+	tegra_bo_munmap(&bo->base, map->vaddr);
+}
+
 static const struct drm_gem_object_funcs tegra_gem_object_funcs = {
 	.free = tegra_bo_free_object,
 	.export = tegra_gem_prime_export,
+	.vmap = tegra_bo_vmap,
+	.vunmap = tegra_bo_vunmap,
 	.vm_ops = &tegra_bo_vm_ops,
 };
 
@@ -718,25 +741,12 @@ static int tegra_gem_prime_mmap(struct dma_buf *buf, struct vm_area_struct *vma)
 
 static int tegra_gem_prime_vmap(struct dma_buf *buf, struct iosys_map *map)
 {
-	struct drm_gem_object *gem = buf->priv;
-	struct tegra_bo *bo = to_tegra_bo(gem);
-	void *vaddr;
-
-	vaddr = tegra_bo_mmap(&bo->base);
-	if (IS_ERR(vaddr))
-		return PTR_ERR(vaddr);
-
-	iosys_map_set_vaddr(map, vaddr);
-
-	return 0;
+	return tegra_bo_vmap(buf->priv, map);
 }
 
 static void tegra_gem_prime_vunmap(struct dma_buf *buf, struct iosys_map *map)
 {
-	struct drm_gem_object *gem = buf->priv;
-	struct tegra_bo *bo = to_tegra_bo(gem);
-
-	tegra_bo_munmap(&bo->base, map->vaddr);
+	tegra_bo_vunmap(buf->priv, map);
 }
 
 static const struct dma_buf_ops tegra_gem_prime_dmabuf_ops = {

---
base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
change-id: 20261128-tegra-drm-map-a729e4d02835

Best regards,
--  
Artur Kowalski <arturkow2000@gmail.com>

