Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B626A606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 09:33:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H9yRTJwI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9753F10EA89;
	Fri, 25 Dec 2026 09:33:18 +0000 (UTC)
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com
 [209.85.210.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2E2C610FD39
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 16:31:12 +0000 (UTC)
Received: by mail-ot1-f47.google.com with SMTP id
 46e09a7af769-866a9a463b2so19715a34.2
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 08:31:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798043471; x=1798648271; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=2uMI/2VngWXidm/4Yu4kIGWhFUz9TN5v/gz8LjK5KKY=;
 b=H9yRTJwIZroW/dayQYAdUc6TgucXeOWkbd4ZpWbwfro5tPuDF5bpSBwS/5DmJptkdw
 Qx54b/O1Ob/I/cRliC6jUtaV0czyq6GGjUbNkJoEAOtKhLxX1g3GF0OzY1G7nbIe1+A8
 iI3oM91T7XCCAoey5iMhBrjImCX53oKZwArvPzcAaVTt6O4qDSJ8ip15R7EKfSKf3z4k
 wcZcPqqL6bvlsJKyLmU2+OtD2Qp5wAsuLeY5DCMaDSE+h569J7gf0isrxWI6GLnXe2+D
 Qk39PT0/WYP/nJu5Xop3cF+XVvikmbgh7TgONfzIa8MnBfErWdIARLiW+YCoTGbRkYwA
 0xQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798043471; x=1798648271;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2uMI/2VngWXidm/4Yu4kIGWhFUz9TN5v/gz8LjK5KKY=;
 b=Z+jr/OmvSYSefUcKj0ZWt3AG32qPxbYrcrMihXRvwK06PfTe5Ht9Cy3nrLkIP+oCn4
 EcYf29k0GQrObMnHjsm/y6DxYBnW6nxFPX/xqxdjDANZoRlzSjxlP8YCy3xhUGZK/STF
 ultTQd2n0IDxaQzxPCZ82IgPlNmkxY0O5Ubc93fXMWZ3vgwGEMchXVqBR45g1bm1epL4
 +21DfelZv3VRyNJxa9kb3ZaX3imc/ejEN60eopGwYY2XpjsEnCrOwyy3UZZ/ajh1zU+P
 qwreRLORxwSuFH+YVxavXuh3I35uI1eZxaViDABWs3MQxsWVUpezPXnyyo0P/HVEYRoi
 tF+A==
X-Forwarded-Encrypted: i=1;
 AL+hErF2ODtWhCB4fIRoY2Hu+GKRix1O+ZS8JIWZ526QBy+BuetKiTfMjm4Cfy7gnZ2FgNk3EyS32R1Mi9s=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGNZF4zHB2Mn153Bmkecr6OPWZvTlaOy8SNqQJG9ljvFju59AVp
 v+xQ5ykFTvuZL2/6pnBqyP05pQKp+rgkAk9X3nKBEqDtCO69P+1RxuK/
X-Gm-Gg: AZFdTZfzqdQZX4x6jL8M+9wX6ul6jv5U8HGdqpktntTqwONzBoqA2aoGfgdnf8g5Itm
 huwcDlBObotjRAmqIa2oYyVQBamhpIn8Vv/EYlUTf2xCD9BbYkrdaLJAHDL3I9t20u2Rl1Db026
 bmSMr9pBM2zvuqCWzWb8kp9LVjc/Gl5KewluUyiKnqHZyOt0edCMzKwCWY179y0PmxworCigtEe
 YrgqSf3yUG/5ktqX7JqOOpXPbDCjJV2hfn65xRRySpLIqPfg0AGASmzeevgYl/XqZIfeIJWiE81
 FuKk4gVHBaaTH+cLYvWkucP2v4Sj7x0X74B5MDLorH9I6Z7sibVOQeWJHOktWO/6y6u01VWV9oW
 +ggjLq2V9idK9GigbnjentHQmGd8FyiQmwzC+cCTgGLxOKi63fr80z4hCsGXmjcC6wXJNcdsW40
 /QSF0iXc8vPC3nxqyffvRpeDgkky3g+CttD9MyENVwVlFfPXPqmCm4hm3+fq6C80ybxiGkYGprm
 kQ50xxe9AcZUdrLR1Kzhfsyc/cgYxpFuSdCXORKBkunlGCzPGNAH70Dc6MRR4TDGhf/3PE24Jk4
 Rw9ABlUGBwJV2w0kpIjgTbdtwT9XwmaL0T1E0c+K6hTkXS1nRPQdtAdQ3uBMzHsuFRnjWECr6zG
 E9vzjXBkDwaDYmkDwp962PzK47MPSvJeeXBtaHV1taRqoMojgNSUYMGYBCtg7
X-Received: by 2002:a05:6830:2549:b0:866:26ce:eff1 with SMTP id
 46e09a7af769-86683fee3f5mr4930049a34.8.1798043471037; 
 Wed, 23 Dec 2026 08:31:11 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu.
 [131.193.35.125]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8664d1ab7besm14525555a34.5.2026.12.23.08.31.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 08:31:10 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Inki Dae <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>,
 Kyungmin Park <kyungmin.park@samsung.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Joonyoung Shim <jy0922.shim@samsung.com>,
 Gustavo Padovan <gustavo.padovan@collabora.co.uk>
Cc: Alim Akhtar <alim.akhtar@samsung.com>, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] drm/exynos: fimd: Check vblank support in IRQ handling
Date: Wed, 23 Dec 2026 16:31:07 +0000
Message-ID: <20261223163107.3461293-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 25 Dec 2026 09:33:16 +0000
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

fimd_bind() sets ctx->drm_dev before it creates ctx->crtc, and
exynos_drm_bind() calls drm_vblank_init() only after all components are
bound. fimd_irq_handler() checks only ctx->drm_dev before it calls
drm_crtc_handle_vblank(&ctx->crtc->base), so a frame interrupt that
arrives during bind, for example because the bootloader left the display
running, dereferences a NULL crtc.

Only call drm_crtc_handle_vblank() once vblank support is initialized,
which also implies the crtc exists. Commit b846350aa272 ("drm/exynos:
exynos7_drm_decon: add vblank check in IRQ handling") did the same for
DECON. Unlike there, the wake-up of wait_vsync_queue stays outside the
check, because fimd_clear_channels() waits for it during bind.

This was found with a static analysis script. The hit was then checked
by an AI code review agent, and I confirmed it by reading the code.

Reproduced in QEMU on x86_64 (COMPILE_TEST) with a test module that
keeps the registers in RAM and raises the interrupt while fimd_bind()
runs: without this patch the handler oopses with a NULL pointer
dereference in drm_crtc_handle_vblank(), with it the bind completes.

Fixes: eafd540aeaae ("drm/exynos: use KMS version of DRM vblanks functions")
Cc: stable@vger.kernel.org
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/gpu/drm/exynos/exynos_drm_fimd.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

The fix, this changelog and the test code were drafted with an AI coding
assistant; I reviewed the analysis and the change before sending.

diff --git a/drivers/gpu/drm/exynos/exynos_drm_fimd.c b/drivers/gpu/drm/exynos/exynos_drm_fimd.c
index 1c78a3a0efab..5ba1998cff68 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_fimd.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_fimd.c
@@ -1097,7 +1097,8 @@ static irqreturn_t fimd_irq_handler(int irq, void *dev_id)
 	if (!ctx->drm_dev)
 		goto out;
 
-	if (!ctx->i80_if)
+	/* crtc and vblank are not set up yet while fimd_bind() runs */
+	if (!ctx->i80_if && drm_dev_has_vblank(ctx->drm_dev))
 		drm_crtc_handle_vblank(&ctx->crtc->base);
 
 	if (ctx->i80_if) {

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

