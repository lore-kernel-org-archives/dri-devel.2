Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B6E1606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:24:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eqSHDSwb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BD81C10F888;
	Mon, 14 Dec 2026 17:23:48 +0000 (UTC)
Received: from mail-vs1-f49.google.com (mail-vs1-f49.google.com
 [209.85.217.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 614E310F71B
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 15:13:57 +0000 (UTC)
Received: by mail-vs1-f49.google.com with SMTP id
 ada2fe7eead31-7d2d18f1bf5so2022462137.0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 07:13:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797261236; x=1797866036; darn=lists.freedesktop.org;
 h=mime-version:content-transfer-encoding:content-type:in-reply-to
 :references:message-id:cc:to:subject:date:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=a6+YJtZWDUvLEXWjZSn5x0eQN3rKqU2iAocUY403w7E=;
 b=eqSHDSwbul0jRkF7BGfal5WXa4Gh9L/VtS7TG1D5vKg16Bq/u5OFLRuWyE1VbnjYMA
 cZkBx61kogJbVPAkXnaV8ILtEJuQ4OT5Prjbm5NXXkIxIwOZ0F/wgipWXz44jmjgwmJx
 7C6b57SsExRoMkdvQ2pAvjJsHMBcZWmMewpL3eNyO8U1ZxXcZ+xrEduySOXWZlX55C3B
 idSrFXYkmU/PsjRXJJuyiNcKkwE/xhSaGEa2J+JoK82AAKKfUaQKY5uaA0q//A1E45KO
 kWXhRcH3H2TUu8OjpLXZueQVDBAcV5iRdjOj0Ktl1w2vqJP4lZwS1xwCGAhqB7PVDdJU
 ZWuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797261236; x=1797866036;
 h=mime-version:content-transfer-encoding:content-type:in-reply-to
 :references:message-id:cc:to:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=a6+YJtZWDUvLEXWjZSn5x0eQN3rKqU2iAocUY403w7E=;
 b=dNLi1WZ6wySqmUu8+7FftOEGUYJ+HR/zuR1jLOygxY+aLQWmzc/lQJY2/M4bNuVV0A
 2gJxIPtDoR3fGpPW7qHe0dlMmTGI32HU4gW5abjU1toD6CYenyDRYxkXxBWHJPeP/wz5
 IscCrnYe8RPCGIAOXcAu8RdIAqQd8STbGqCAZYnE+sdkhl1R5xR8aBWJBmYYJuDFtdtQ
 Upmk58jsoNFTGgcOACFf083wh0KT8Ec41++E7koNHSqx0ORG82UisRT1wtD15RvPYEDM
 AXk9FsjrnZafVQ+tnKtm+3zrgI+Edoi9PrIsNxAQMW/NSDaexpaex+9O7Y4ZOKKJKwUY
 90xA==
X-Forwarded-Encrypted: i=1;
 AL+hErHnk9W48TC1vHnjrTrraFZKFY4IeXkRjgH1YHCSdop+SCiCuShw2xScwyFVfWfhGiYQRGmSCNQnAEU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEx/5uVmdBpfsqSPeZ/LYUxeWghDAZNQ4npUYKiYKob3oA6wgDo
 KnZviMyd7r+3Vew2ogHYwTBvbr5wxIdmXdrEN79Sbi3Xq0gPQ5ERGpKH
X-Gm-Gg: AZFdTZcZ1jKa/0BLV+497wV2d9lK15MHy0PgG1SmAJLJ6TvfCARlispQSSSgR98fUpM
 X03cNAjXha0wxiSvbITYjYL2yyjRJhS5H0lTsCzWxf2tomMwh5J/Z9yy3vubseYI9XSGlwPVf9l
 XH1L+aCm4CvmHqNDXn1tTNoKRwgo0kyuhYnpvJ/KrnPll9dHSlKl+xOXX/Sr+yMgKAeeAF/k1lP
 tU1eNdS7we2gB7fdbLDipczJlIty5jMq/Mj+9VA8TLTLPylMFD3I64GujxiDIKde22pybnqV56u
 41wbcVELTmX/84rrY63lwEh+p0U/YkvN3D2PC7Yff94QvNdc4F5sHN+osXiA6Ffsfoq/bPvJb4W
 yg52Rk3YbCP6U2mDUtcWfvb/wcp4juY2VZzA8o23jIMg2YVxEEQDHycbMkl2Y6dIvRk/r2dcLYZ
 3I2DkOIwJkOJMlpzVYaEB5Sn4+ho4UPWEWmbJOYT8oYtOPmQ86iq7HKXRZoLFtuH89ZXb24SH3Q
 m1o7UgjIpdjxnQdhrdDMGqxl9zzI96T+qHntinHZw0xkfqDB+tVt1IhRl4EZxQOz9fXY4eKKS+/
 D8dz1OIwApXsKFWr5tmaNUdX3YEISLy0Trmu
X-Received: by 2002:a67:e7cc:0:b0:7d9:19e4:3878 with SMTP id
 ada2fe7eead31-7db8e1c0950mr3507455137.20.1797261235908; 
 Mon, 14 Dec 2026 07:13:55 -0800 (PST)
Received: from [192.168.68.71] ([2607:fb90:7605:cbc2:8297:551:6287:3547])
 by smtp.gmail.com with ESMTPSA id
 a1e0cc1a2514c-9a1479d7b00sm1980949241.9.2026.12.14.07.13.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 07:13:55 -0800 (PST)
From: jedace07 <jedacev07@gmail.com>
Date: Mon, 14 Dec 2026 11:11:56 -0400
Subject: [RFC PATCH 1/2] drm/nouveau/gr: Unwind partial firmware loads before
 retrying
To: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
Cc: nouveau@lists.freedesktop.org,
    dri-devel@lists.freedesktop.org
Message-ID: <179726111635.85809.13003716510702649061@gmail.com>
References: <179726111635.85809.18138761194638772466@gmail.com>
In-Reply-To: <179726111635.85809.18138761194638772466@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailman-Approved-At: Mon, 14 Dec 2026 17:23:40 +0000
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Before gm200_gr_load() can try a second firmware set, it needs to
undo any work from the first attempt. If GPCCS is missing after
FECS loads, ACR rejects the second FECS registration with -EEXIST.
A missing initialization table can leave both Falcons registered
and earlier tables allocated.

Remove each successful registration on the way out and release the
tables loaded by the failed attempt. Propagate conversion errors so
a rejected method table also triggers cleanup. Set gr->firmware only
after the whole set loads.

A host test with two firmware sets and a stubbed ACR registry
reproduced the duplicate when the first set lacked a GPCCS
bootloader. With this change, removing any one of the twelve files
from the first set lets the second set load.

OpenAI Codex identified the retry issue while adding GV100 firmware
selection and generated the patch, test harness and commit message.

Signed-off-by: jedace07 <jedacev07@gmail.com>
---
 .../gpu/drm/nouveau/include/nvkm/subdev/acr.h |  2 +
 .../gpu/drm/nouveau/nvkm/engine/gr/gk20a.c    | 39 ++++++++++++++++---
 .../gpu/drm/nouveau/nvkm/engine/gr/gm200.c    | 20 +++++++---
 .../gpu/drm/nouveau/nvkm/subdev/acr/lsfw.c    |  9 +++++
 4 files changed, 58 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/include/nvkm/subdev/acr.h b/drivers/gpu/drm/nouveau/include/nvkm/subdev/acr.h
index 73d2a6ae9..5f06b3e59 100644
--- a/drivers/gpu/drm/nouveau/include/nvkm/subdev/acr.h
+++ b/drivers/gpu/drm/nouveau/include/nvkm/subdev/acr.h
@@ -141,6 +141,8 @@ nvkm_acr_lsfw_load_sig_image_desc_v2(struct nvkm_subdev *, struct nvkm_falcon *,
 				     enum nvkm_acr_lsf_id, const char *path,
 				     int ver, const struct nvkm_acr_lsf_func *);
 
+void nvkm_acr_lsfw_remove(struct nvkm_acr *acr, enum nvkm_acr_lsf_id id);
+
 int
 nvkm_acr_lsfw_load_bl_inst_data_sig(struct nvkm_subdev *, struct nvkm_falcon *,
 				    enum nvkm_acr_lsf_id, const char *path,
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/gr/gk20a.c b/drivers/gpu/drm/nouveau/nvkm/engine/gr/gk20a.c
index 035ea213f..ea34c92b1 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/gr/gk20a.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/gr/gk20a.c
@@ -287,19 +287,46 @@ gk20a_gr_load_net(struct gf100_gr *gr, const char *path, const char *name, int v
 
 	ret = load(&blob, ppack);
 	nvkm_blob_dtor(&blob);
-	return 0;
+	return ret;
 }
 
 int
 gk20a_gr_load_sw(struct gf100_gr *gr, const char *path, int ver)
 {
-	if (gk20a_gr_load_net(gr, path, "sw_nonctx", ver, gk20a_gr_av_to_init, &gr->sw_nonctx) ||
-	    gk20a_gr_load_net(gr, path, "sw_ctx", ver, gk20a_gr_aiv_to_init, &gr->sw_ctx) ||
-	    gk20a_gr_load_net(gr, path, "sw_bundle_init", ver, gk20a_gr_av_to_init, &gr->bundle) ||
-	    gk20a_gr_load_net(gr, path, "sw_method_init", ver, gk20a_gr_av_to_method, &gr->method))
-		return -ENOENT;
+	int ret;
+
+	ret = gk20a_gr_load_net(gr, path, "sw_nonctx", ver,
+				gk20a_gr_av_to_init, &gr->sw_nonctx);
+	if (ret)
+		return ret;
+
+	ret = gk20a_gr_load_net(gr, path, "sw_ctx", ver,
+				gk20a_gr_aiv_to_init, &gr->sw_ctx);
+	if (ret)
+		goto err_nonctx;
+
+	ret = gk20a_gr_load_net(gr, path, "sw_bundle_init", ver,
+				gk20a_gr_av_to_init, &gr->bundle);
+	if (ret)
+		goto err_ctx;
+
+	ret = gk20a_gr_load_net(gr, path, "sw_method_init", ver,
+				gk20a_gr_av_to_method, &gr->method);
+	if (ret)
+		goto err_bundle;
 
 	return 0;
+
+err_bundle:
+	vfree(gr->bundle);
+	gr->bundle = NULL;
+err_ctx:
+	vfree(gr->sw_ctx);
+	gr->sw_ctx = NULL;
+err_nonctx:
+	vfree(gr->sw_nonctx);
+	gr->sw_nonctx = NULL;
+	return ret;
 }
 
 #if IS_ENABLED(CONFIG_ARCH_TEGRA_124_SOC) || IS_ENABLED(CONFIG_ARCH_TEGRA_132_SOC)
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/gr/gm200.c b/drivers/gpu/drm/nouveau/nvkm/engine/gr/gm200.c
index b5210b31c..cd5455bea 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/gr/gm200.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/gr/gm200.c
@@ -221,26 +221,34 @@ gm200_gr = {
 int
 gm200_gr_load(struct gf100_gr *gr, int ver, const struct gf100_gr_fwif *fwif)
 {
+	struct nvkm_subdev *subdev = &gr->base.engine.subdev;
 	int ret;
 
-	ret = nvkm_acr_lsfw_load_bl_inst_data_sig(&gr->base.engine.subdev,
-						  &gr->fecs.falcon,
+	ret = nvkm_acr_lsfw_load_bl_inst_data_sig(subdev, &gr->fecs.falcon,
 						  NVKM_ACR_LSF_FECS,
 						  "gr/fecs_", ver, fwif->fecs);
 	if (ret)
 		return ret;
 
-	ret = nvkm_acr_lsfw_load_bl_inst_data_sig(&gr->base.engine.subdev,
-						  &gr->gpccs.falcon,
+	ret = nvkm_acr_lsfw_load_bl_inst_data_sig(subdev, &gr->gpccs.falcon,
 						  NVKM_ACR_LSF_GPCCS,
 						  "gr/gpccs_", ver,
 						  fwif->gpccs);
 	if (ret)
-		return ret;
+		goto err_fecs;
+
+	ret = gk20a_gr_load_sw(gr, "gr/", ver);
+	if (ret)
+		goto err_gpccs;
 
 	gr->firmware = true;
+	return 0;
 
-	return gk20a_gr_load_sw(gr, "gr/", ver);
+err_gpccs:
+	nvkm_acr_lsfw_remove(subdev->device->acr, NVKM_ACR_LSF_GPCCS);
+err_fecs:
+	nvkm_acr_lsfw_remove(subdev->device->acr, NVKM_ACR_LSF_FECS);
+	return ret;
 }
 
 MODULE_FIRMWARE("nvidia/gm200/gr/fecs_bl.bin");
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/acr/lsfw.c b/drivers/gpu/drm/nouveau/nvkm/subdev/acr/lsfw.c
index acb5e1dd4..2008b3de2 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/acr/lsfw.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/acr/lsfw.c
@@ -55,6 +55,15 @@ nvkm_acr_lsfw_get(struct nvkm_acr *acr, enum nvkm_acr_lsf_id id)
 	return NULL;
 }
 
+void
+nvkm_acr_lsfw_remove(struct nvkm_acr *acr, enum nvkm_acr_lsf_id id)
+{
+	struct nvkm_acr_lsfw *lsfw = nvkm_acr_lsfw_get(acr, id);
+
+	if (lsfw)
+		nvkm_acr_lsfw_del(lsfw);
+}
+
 struct nvkm_acr_lsfw *
 nvkm_acr_lsfw_add(const struct nvkm_acr_lsf_func *func, struct nvkm_acr *acr,
 		 struct nvkm_falcon *falcon, enum nvkm_acr_lsf_id id)
-- 
2.56.1

