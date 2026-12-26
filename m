Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4611606A68E
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 11:48:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AbOI+sB7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2F3DC10E2F9;
	Sat, 26 Dec 2026 11:48:28 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2B67410E2DC
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 11:48:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 508F261188;
 Sat, 26 Dec 2026 11:48:03 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798285683;
 b=zetjz7quclyI/xVtPDjYTqnkeLFKtVcEkxT/sZfm5Hvud2UdTUEMCAEfkLK4BzKRnKsp
 sfpUFh7IuC8rw2HgdE7VRII3mjdtlbPTIsmOkE1iRyqt9iD2uiPQLiBorNDxkZyqfg9wg
 s+pCbqZT+Yw1QzF7NATwfrISin1Mnx0gBzjCAm6hSYOUcz88jE+8OTvN7k8vEoG0Dc6hT
 vRka7W0fj8PZFpLP2/WrjgoixlRBn0huv8rcevhYKY8uiCZYhTxa4FxWp3QSQvIPZ7WeF
 Uyg5ww/cZBON/aGZJlDV0sA+/w7XnsCZ5ygsB+bNtXyufXIJa6X8WHEHvDfxwnmfXbA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798285683;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=j3X9FSj77pEYy2ROr056IpV30scvFs8+Xl9wyR+NzkA=;
 b=0b4tBWZTvoULSP0wChOGZrQNKpOfGtPyn9vDmXTQ9qQNgNT8ulcVybujclOX5TvVYjKi
 S7Dd7cXHp/guPvdytd9W6G2pe1ANB4gP20rKfVHxWl8KVEicv1tzqtvtEbZRCV+61o+tH
 V7TGc9GcEK8M9rljYCLuHwHXpVds8Kv39pBmsjB4Oujv6tEr21loHe9/mRIaHjaJJRkAm
 /k62wB8dlfscYgm3VKGRf6C23LSkjYuakEkFRSsq0G0g7b0IMW8jY3a0dOH4rFU9wPhmq
 hYam7R6eU5BLcybLdNJw3ya4IoR2JoBhH9oSzmVQOLL8fOY5vCZBgbSPcOoSLbmYOkw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 858D51F008B3;
 Sat, 26 Dec 2026 11:48:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798285683;
 bh=j3X9FSj77pEYy2ROr056IpV30scvFs8+Xl9wyR+NzkA=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=AbOI+sB7+0KhviYODTh56QjzAyEIs0W/41whTMlsBok789TNKa70VWAq7FUH5HexU
 siTO2MqzfzqEbyfJy6vHjmOtHiEe5tB0T56dHkqtyVv7yxUXpSLZCIpUjZoN1N/lRg
 1ZPuzBiLL6ayhvXreDrFykbgNqS0p2o9Zq/7gSh+RYtWIHpNIcqua4/il5RnMH8pIc
 kX55FUBiEcYZSIdj5KHCf54f4V53sOB5nVxzCuFGuMHn6eOcit4yAujTb6JQTH+P0k
 GzncxJzoaktpecvWYIQ1i3EZno+9pitpu37W748h9neNh1qQD1J9bDYvbyTsnZCNJx
 4NQ6aV8/xnC/g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 1246D57C25;
 Sat, 26 Dec 2026 11:48:02 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:48:01 +0000
Subject: [PATCH 2/3] drm/exynos: decon7: Check exynos_dpi_bind() return and
 fix cleanup
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261226-drm-exynos-decon7-fixes-v1-2-96addf831c89@gmail.com>
References: <20261226-drm-exynos-decon7-fixes-v1-0-96addf831c89@gmail.com>
In-Reply-To: <20261226-drm-exynos-decon7-fixes-v1-0-96addf831c89@gmail.com>
To: sw0312.kim@samsung.com, alim.akhtar@samsung.com, inki.dae@samsung.com, 
 airlied@gmail.com, krzk@kernel.org, simona@ffwll.ch
Cc: dri-devel@lists.freedesktop.org, linux-samsung-soc@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285679; l=1487;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=FeVxXauiUjP/Kk1ID9UwVDsD9wCQU+GT64yqxsOI68Q=;
 b=TcyBN9ltOV/5vqC/lilGiLSDS/H6KoMCLq3hAEhkrxSRUYF0gXgD+J8cI9hFcjrFvPqkzECsT
 N305CLumW42Ao9hCKyNXCp3n423O6X/4UYkiFDjj53jV25Dc5YYiLqY
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Content-Transfer-Encoding: 7bit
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
Reply-To: jiangtianyou189@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jiang Tianyou <jiangtianyou189@gmail.com>

decon_bind() ignores the return value of exynos_dpi_bind() and returns
early without calling decon_ctx_remove(ctx) when exynos_plane_init()
fails, unlike the exynos_drm_crtc_create() failure path immediately
below.

Propagate errors from exynos_dpi_bind() and call decon_ctx_remove(ctx)
on both failure paths so driver context resources are cleaned up
consistently.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/gpu/drm/exynos/exynos7_drm_decon.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/exynos/exynos7_drm_decon.c b/drivers/gpu/drm/exynos/exynos7_drm_decon.c
index fade2d6..7f0214e 100644
--- a/drivers/gpu/drm/exynos/exynos7_drm_decon.c
+++ b/drivers/gpu/drm/exynos/exynos7_drm_decon.c
@@ -642,8 +642,10 @@ static int decon_bind(struct device *dev, struct device *master, void *data)
 
 		ret = exynos_plane_init(drm_dev, &ctx->planes[i], i,
 					&ctx->configs[i]);
-		if (ret)
+		if (ret) {
+			decon_ctx_remove(ctx);
 			return ret;
+		}
 	}
 
 	exynos_plane = &ctx->planes[DEFAULT_WIN];
@@ -654,8 +656,13 @@ static int decon_bind(struct device *dev, struct device *master, void *data)
 		return PTR_ERR(ctx->crtc);
 	}
 
-	if (ctx->encoder)
-		exynos_dpi_bind(drm_dev, ctx->encoder);
+	if (ctx->encoder) {
+		ret = exynos_dpi_bind(drm_dev, ctx->encoder);
+		if (ret) {
+			decon_ctx_remove(ctx);
+			return ret;
+		}
+	}
 
 	return 0;
 

-- 
2.98.0


