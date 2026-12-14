Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6DC1606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:18:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AHUn0PAQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 48A6710EC34;
	Mon, 14 Dec 2026 17:18:17 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2CAEA10EC34
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 17:18:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5051D6053D;
 Mon, 14 Dec 2026 17:18:10 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797268690;
 b=MyW2WUAKZ4WsD4ILbZLsfG6NeCC+4xrKGBxh29+UqsW9XO1n7mTcMavoAcrF2IBPFFKy
 wOni3hgjlNeVk/RnT7GFyFRGkbohavinzjhCPXHj6/MvkBgXpyoOjygQdKtiUS27l+e3X
 /RcwLXG77t3zrRY0kfZNAwLaj30rL1S5ZFf9T/KRa0ATTJVQgs4dMt+oARb8MAiN1ks43
 sCeI32vTvzQKOk4xPtmqB+Mb7qJdd/RYXeT5XOkO7c1iu3hY73CFDZ5RehvuxPzvmViik
 +v+bk2iNaXV2DAzj4ohPlK56PvQd0HPL1iVjCFg536tTm+0HWlqidrb/EwkOqxC7n7g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797268690;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=pIB7vyRVuqgu42R5TKvKu3IK20bRnc5ukdbxmleW5XA=;
 b=3epptexjikBta5EGx0rPPz/1zwUPVRI8VC5rFsSWmE7p2stPfUDeSC2qVl/FUy/a7l9j
 fqP1aEOR9bDbxY6EHcyOGmAiMLtHVxXa3aTjCXHyPe/we/3w3SXWAxgEEKqxcJHKNhTG9
 urTHC2i0MPoA1EhyZXcCLz1KDU16WAL8NIHdF5xr/nX5dPc37KQ0TzcvkkddSed33J01w
 vdFOiVhn7KkOFNDxxA+RThYDazs4PVMzsFHkXsmjHlDZc8vwvInGp197/tAO7rfKRUPTn
 D1IAfPXJGCs+JWKbBwif7GH2h+CaNDvSUX0GblzFp6Dqky/+onxV3reXNYl30n0IjFw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 6AD6C1F01565;
 Mon, 14 Dec 2026 17:18:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797268690;
 bh=pIB7vyRVuqgu42R5TKvKu3IK20bRnc5ukdbxmleW5XA=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=AHUn0PAQon3XZNyIB0d+/07Qu9BFEikAvPs7U0Dl3ro8QEE9M02Zwm9Vp9Gm2fCsa
 4coYjpw2nxzkCugNWqjGpjesS2vkJm6w30tJfQw9o1Z7pXuZTyOyrkhY8uWnVm1bCG
 Jn9UXw0og5MZ4awtSi6t/4kXwBAQaVY+kXk/vVMaEhuVINio3xFFJrB3gzkpDcgxJ+
 a+oYr1m6vC+Nt6emInKF0B2CzB5iVm9GjA4xFRl0xsA+wWcEvpNnDaEZiGS3Z8c787
 YVsKofJysPWTH8eUA6QztwT0uKFN6RZa+bzM5zw09HiwfpkBPX51/Qrowc6MZUJcZH
 3Q/YbdLImzhHg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id C0E4453C7E;
 Mon, 14 Dec 2026 17:18:08 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Mon, 14 Dec 2026 18:18:08 +0100
Subject: [PATCH] backlight: qcom-wled: apply CABC config when strings match
 bootloader
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-b4-wled4-cabc-fix-v1-1-5ba88a2fd006@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQ7CMAwEv1L5jBEJIRF8peLguC4NQgHFUJCq/
 p0EjjPanQVUShKFU7dAkTlpuucKZtMBT5QvgmmoDHZnvbHGYXT4vsngkCkyjumDx0D70XsndDB
 Qf48iVf+a/fnP+opX4WcLtUUkFYyFMk9NzWHrsHDA5mFdv5hgn8WVAAAA
X-Change-ID: 20261214-b4-wled4-cabc-fix-97a3f664ea51
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>, 
 Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-fbdev@vger.kernel.org, Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797268687; l=1295;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=Bk2U9bL/vIOaYIBGFt/oRforyId2NMaM2RhOsYXju78=;
 b=XBoVoSNyxql5WVCSCXl8aRpoZQWmqDhYEwHmkrfe+7KKK9rEGFjB9ca9rjhhp5EmHSv+zmFHK
 MeBZPnzFzLpC+cY6RvEnqZKntw8CEEoank2OA9LgtTMXuOFPvmojawM
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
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
Reply-To: devopenm@proton.me
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Devon Openheim <devopenm@proton.me>

In wled4_setup(), when sink_cfg == sink_en (because the bootloader
already enabled the same LED strings), the function returns early after
wled_auto_detection_at_init() without calling wled4_cabc_config() or
toggling the sync bit.

Call wled4_cabc_config(wled, wled->cfg.cabc) and
wled->wled_sync_toggle(wled) before the early return so DT CABC
configuration takes effect even when the bootloader pre-configured the
same strings.

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
 drivers/video/backlight/qcom-wled.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/video/backlight/qcom-wled.c b/drivers/video/backlight/qcom-wled.c
index a95eb6736..e41102d56 100644
--- a/drivers/video/backlight/qcom-wled.c
+++ b/drivers/video/backlight/qcom-wled.c
@@ -1063,6 +1063,14 @@ static int wled4_setup(struct wled *wled)
 	}
 
 	if (sink_cfg == sink_en) {
+		rc = wled4_cabc_config(wled, wled->cfg.cabc);
+		if (rc < 0)
+			return rc;
+
+		rc = wled->wled_sync_toggle(wled);
+		if (rc < 0)
+			return rc;
+
 		rc = wled_auto_detection_at_init(wled);
 		return rc;
 	}

---
base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a
change-id: 20261214-b4-wled4-cabc-fix-97a3f664ea51

Best regards,
--  
Devon Openheim <devopenm@proton.me>


