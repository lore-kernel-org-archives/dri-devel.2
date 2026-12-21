Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F6D6606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 05:18:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zt+qOJqY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BF8CA10E046;
	Mon, 21 Dec 2026 05:18:51 +0000 (UTC)
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com
 [209.85.215.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8D8A910E046
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 05:18:45 +0000 (UTC)
Received: by mail-pg1-f174.google.com with SMTP id
 41be03b00d2f7-ce41378f809so1797495a12.1
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 21:18:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797830325; x=1798435125; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ph9irUB8ZvAaoG76/BCG067MhG/07UqQT/o5GQs6JeE=;
 b=zt+qOJqYn/UOGYAS42eVHCPJG6FOSHpytrXbF3oo4vP98psjrrbESMffSz4JqFGDGl
 3lbHVczpshfWK/p1F0WuCn9zyfkFBKW5jgqcDk7cMLpsqaWZ1jsWX9Dp+d1Y6k/XutjW
 8LGp+Jx9mwi5zZ2u7Orm5E5CiA5Fge0PJhhRQaUvrdcbT+GaX/YUKr8emBPUmIVQkDXc
 q0q1CXOK8v5aKy/+5pNDTw51PYaHmJasJ7T12n9kcg/DuiFOBNsjHAXxT1/8ToWUkq3j
 WeLo3sb/lLlKURU+SI+lYP85OmiS6f0O7bkH72qZ718PoJO2KXlxq6q+82C33GDJTnpp
 pSzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797830325; x=1798435125;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ph9irUB8ZvAaoG76/BCG067MhG/07UqQT/o5GQs6JeE=;
 b=pnQQLFXExj3IFTUVfEuEh40LAqsCPPERBmCzPA+ezj+96CIuKOegwcTZFg/94Fa3xh
 8rU9s06RtkpWZZeexdtng2RRXgC7nnzsXbpgQdjwYQ/zR7qtSH4eiAw1Bj2A95MZC91d
 b9Y3o7eSzc6xMdLV/RY+kt7+6bmsz3QOGPZeMyRalNowq+TQeSYBudcmhQup7/BKKqM2
 tvxt8zWE0pLNQQlioNWkmgH8Mz6vKDvGqF0c2SwvqrUdw+y/p2ZEJcQUo+AhLD89Kysg
 B1HpuTA1du/wKCowt0ISolQUPF683e37IT1W8PWKt3Qs2CI3reQPDNY+v5/P47W45fKF
 nyPg==
X-Forwarded-Encrypted: i=1;
 AL+hErFDTq9Tnaf+bnbaWO7WCwYVhZWQNbdBJHDTSDPH8SHXOYalmteFZogEPp4XNoia033FESLR7ezD1IA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFH1HiishBRTIriRfXwSmpErItK+LgdkqQumOwrzvy7rz2g6uvC
 YEP6E/Sd3GrRzpDJ0wZFtauKNZ3GuTiRjkNEl2iWKKU7PgqNxtfcU+U=
X-Gm-Gg: AZFdTZceYNQfMicAI6htWDlbmkTv0EUHkdEccIEV5i4dTuotf0zB2Vt2AiW84cXOzVO
 7yBE69j6rE6GeFMnahDddGuMqMGRYNsFSUPu/kctIFxA8aMj89YYH01rz7KD38MrK6zIcdXdJrN
 H3D6DiUmJQrk0fjLzWZgP2o2EZ7J4Ija5cB+xuxluZFBrTQJ/xNNFif8yzBSiIk0V6L7Iba4T9R
 5uUulgDFBLNPXodqBwj7NWdkzeG1nrt1nm3qz7/aKw5n3qEw915Tj/8l/ttur02B8C5SKVrG2dP
 sJpRA8FSfLP+ox6lFNqTcubmwRSBgg4KLLyRESF2ksvRBpuSJWpl6AdQTf2jKd2fSPM9A5Mqmf6
 O88yUcikNOS0wUSKMpCo3UhUpO+Me1nrQwpP6zkaBGjJt+2KcWTmYo9bWAdUoHSk9GREFivWc0K
 3oeb/IcQZDCYwg+4jUa7MME6ErsUBK/wyaow0SuSB7ALoYSZj/9uQFOozVpffR7bA/VLC7Lf5me
 3+HITHy/8NIK65NEeJgSKM7O71cKL2p0t2C93LzMula/ZNUN2bu/8zoG3bcJrpBY08Pbvxpr3mz
 9H300ZsKRxzfjNEikhapJpK0znA/tFI2tMOg7DGr1G588uE5I1Iz4m2sJ8mfYnNmL14bR256sA8
 WtM7fuqpjfZHn
X-Received: by 2002:a05:6a20:3ca3:b0:414:98ed:1100 with SMTP id
 adf61e73a8af0-42cb7293da5mr4660037637.57.1797830324879; 
 Sun, 20 Dec 2026 21:18:44 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:c97d:46c:1927:d7e9])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce41ce04826sm4827782a12.0.2026.12.20.21.18.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 21:18:44 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Lucas Stach <l.stach@pengutronix.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: Yige Jiang <yigejiang86@gmail.com>,
 Russell King <linux+etnaviv@armlinux.org.uk>,
 Christian Gmeiner <christian.gmeiner@gmail.com>,
 etnaviv@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH] drm/etnaviv: only drop the MMU global reference a GPU has
 taken
Date: Mon, 21 Dec 2026 13:18:38 +0800
Message-ID: <rc-900-20261210-vc-389-938708764858@gmail.com>
X-Mailer: git-send-email 2.50.1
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

etnaviv_gpu_unbind() calls etnaviv_iommu_global_fini() for every bound
GPU core, but only a core for which etnaviv_iommu_global_init()
succeeded holds a reference on the shared etnaviv_iommu_global. A core
that failed init before that, such as the GC355 on i.MX6Q that is
ignored as a VG core with FE2.0, stays bound and still drops a reference
when it is unbound. If it is unbound before the last of the initialized
cores, the global is freed one unbind early, while that last core still
holds its MMU context if it has run a job. On i.MX6Q the cores are
unbound in reverse DT order, GC355, GC320, then GC2000: the GC320 unbind
frees the global, and when the GC2000 unbind then drops the last
reference to its context, freeing the context calls global->ops->free
through freed memory. Root can trigger this by unloading the module or
unbinding the driver after a job has run on the initialized core that
is unbound last and all DRM files are closed.

Record in etnaviv_iommu_global_init() that the GPU took a reference,
and let etnaviv_iommu_global_fini() drop it only in that case.

Fixes: e116be254aaa ("drm/etnaviv: drop GPU initialized property")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
The companion etnaviv patch clears the per-GPU MMU context pointer.
This change concerns the shared MMU global reference and can be
applied independently.

Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y CONFIG_DRM_ETNAVIV=m CONFIG_DRM_ETNAVIV_THERMAL=y (object only, no new warnings).
Not runtime-tested.
Trigger: root runs rmmod etnaviv or unbinds the driver through sysfs on a SoC where one GPU core fails init before taking the MMU global reference (e.g. i.MX6Q with its ignored GC355), after a job has run on the initialized core that is unbound last (the GC2000 on i.MX6Q) and all DRM files are closed.
Found by our LLM-integrated static analysis tool under development.

 drivers/gpu/drm/etnaviv/etnaviv_gpu.h | 1 +
 drivers/gpu/drm/etnaviv/etnaviv_mmu.c | 6 +++++-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.h b/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
index e89d591d7404..97d21d53931f 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
@@ -153,6 +153,7 @@ struct etnaviv_gpu {
 
 	struct etnaviv_iommu_context *mmu_context;
 	unsigned int flush_seq;
+	bool mmu_global_ref;
 
 	/* Power Control: */
 	struct clk *clk_bus;
diff --git a/drivers/gpu/drm/etnaviv/etnaviv_mmu.c b/drivers/gpu/drm/etnaviv/etnaviv_mmu.c
index e3572461b599..5adf93d64db2 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_mmu.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_mmu.c
@@ -491,6 +491,7 @@ int etnaviv_iommu_global_init(struct etnaviv_gpu *gpu)
 		}
 
 		priv->mmu_global->use++;
+		gpu->mmu_global_ref = true;
 		return 0;
 	}
 
@@ -523,6 +524,7 @@ int etnaviv_iommu_global_init(struct etnaviv_gpu *gpu)
 		global->ops = &etnaviv_iommuv2_ops;
 
 	priv->mmu_global = global;
+	gpu->mmu_global_ref = true;
 
 	return 0;
 
@@ -539,9 +541,11 @@ void etnaviv_iommu_global_fini(struct etnaviv_gpu *gpu)
 	struct etnaviv_drm_private *priv = gpu->drm->dev_private;
 	struct etnaviv_iommu_global *global = priv->mmu_global;
 
-	if (!global)
+	if (!global || !gpu->mmu_global_ref)
 		return;
 
+	gpu->mmu_global_ref = false;
+
 	if (--global->use > 0)
 		return;
 

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
