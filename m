Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64D20606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 11:48:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ok1Sd/EG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8F08D10E2AD;
	Sat, 26 Dec 2026 11:48:09 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7A24910E2AD
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 11:48:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5BB5344437;
 Sat, 26 Dec 2026 11:48:03 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798285683;
 b=NZJcI/au6GBuIfLDbnOBgvPx2LixsaEcfOmp/3Jn/ni1ra2pDGG/sEux1QIGl5XeeJLA
 cRGbs/URvSZCZaEpocYx+nwJzAPDke0dUIMKoPIR3/SSfnS5weHclPD5iTiFMOMV2J5CK
 RzDN1V0RXrqyDdc6blXAqcBP5jcPwsgT7573FRG0tiCGCCxCCYuUJnyC1vVgR/1hIWr2G
 VBO4RHMolV3tmj3ny4BeYcUPun7eULe8qmUhf71Zf7dIT497N9+aemyjsuK+/xce3GjaB
 tAP846zmeguCBvb4ldIaMf5f69AheDwwB+fEcsefiYvvfakqx9D2iuci/DwOdRiZXEQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798285683;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=I+6yUa9RuNBCHOzDRw2tFOo1odGuwO4VzLihIQSHVWs=;
 b=Q3mqj6hOmpYKFjnkoX3pkHUYPm5SKgBklDY18qBrcoadN9CElsNJESrHpYeolTGbEX8m
 sdMp4rUIgPl6UN3GC0Fgtz9cRiXGXnnQGqjSD7MqbFy0r/hTsHT+xsFSfNDncbGlEjV7a
 d4B5727uT+bT6iy86yDcn4Mm3coO/2O+3xiwjqdg2l6KS836tBnayOLYKW5SUv3rMcZdm
 Jc4Qh4bJpI8S4+b1EhmnL0286nae+YKhwDxIREBEjwAAVJd6Wt9jTcgMEa6wcyolwoTPd
 iPKI153j+ZooIXnh706NPJ/kxYhh6OwqECnEqq6eJIRjehsplsM0Gh1P2a+v+xC+2cQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id C31781F00936;
 Sat, 26 Dec 2026 11:48:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798285683;
 bh=I+6yUa9RuNBCHOzDRw2tFOo1odGuwO4VzLihIQSHVWs=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=ok1Sd/EGAqy2U5PI/2FpMxKNSiFL52zp/RvSyA/fYpTzFNbf6sKZmSucdPR1++bzc
 bw+XU6xolF1RZIow29uhIcSGErsz5I6B2b0FinyjRZ0KjWYjl6IrhGv8e+6CIkbAsg
 CLfl17aFjhGcTeCXkZscOq0722JIuhtqq7TIZsSbIKgGHZE/sAaoRdX6dIZmTlaILg
 J4Hk5lhM6ov8/sj0LMooqnU5qZ/oIrnd4FqZtBAvEYaiivgHw8/g8EjvVQCQSIwzBW
 oU+Go3i9NBpoFBDWDbeQCWNLBkG78XD0pvnOCtxAC8Yd38vF0WlwHQVrux6YYJ2EyE
 E2LMax9+zionQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 4FDB057C29;
 Sat, 26 Dec 2026 11:48:02 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:48:02 +0000
Subject: [PATCH 3/3] drm/exynos: dpi: Clean up encoder on possible_crtcs
 failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261226-drm-exynos-decon7-fixes-v1-3-96addf831c89@gmail.com>
References: <20261226-drm-exynos-decon7-fixes-v1-0-96addf831c89@gmail.com>
In-Reply-To: <20261226-drm-exynos-decon7-fixes-v1-0-96addf831c89@gmail.com>
To: sw0312.kim@samsung.com, alim.akhtar@samsung.com, inki.dae@samsung.com, 
 airlied@gmail.com, krzk@kernel.org, simona@ffwll.ch
Cc: dri-devel@lists.freedesktop.org, linux-samsung-soc@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285679; l=1268;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=TCdakzMC4trH2bewvdoD/ZmfoUMS+jNNT26V0Q29nyk=;
 b=UEoXPaRP8vlf0HVbtVEAgBqQg8+8qWiY1TTq56GBmyhbNdSfQ6RdRpU3SqwI3HjzohRY/A6u4
 qOJ+qBFpE/UDGrg+xSkvq8sFiMx7QaLn+ZRfgarfsTIy4U9CDcngi8W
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

In exynos_dpi_bind(), if exynos_drm_set_possible_crtcs() fails after
drm_encoder_init() succeeds, exynos_dpi_bind() returns the error
without calling drm_encoder_cleanup(). If a caller ignores the return
value (as fimd_bind() currently does), the encoder stays registered
with possible_crtcs == 0 and no connector until DRM teardown.

Match the exynos_dpi_create_connector() error path immediately below by
calling drm_encoder_cleanup(encoder) before returning.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/gpu/drm/exynos/exynos_drm_dpi.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_dpi.c b/drivers/gpu/drm/exynos/exynos_drm_dpi.c
index 53b012a..618bc98 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_dpi.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_dpi.c
@@ -208,8 +208,10 @@ int exynos_dpi_bind(struct drm_device *dev, struct drm_encoder *encoder)
 	drm_encoder_helper_add(encoder, &exynos_dpi_encoder_helper_funcs);
 
 	ret = exynos_drm_set_possible_crtcs(encoder, EXYNOS_DISPLAY_TYPE_LCD);
-	if (ret < 0)
+	if (ret < 0) {
+		drm_encoder_cleanup(encoder);
 		return ret;
+	}
 
 	ret = exynos_dpi_create_connector(encoder);
 	if (ret) {

-- 
2.98.0


