Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DB29606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 13:10:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bVviC4Gd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9B1E910E782;
	Mon, 28 Dec 2026 13:10:38 +0000 (UTC)
Received: from mail-lr2-f6.google.com (mail-lr2-f6.google.com [74.125.230.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7AA4910E782
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 13:10:30 +0000 (UTC)
Received: by mail-lr2-f6.google.com with SMTP id
 38308e7fff4ca-3c2bd068d25so31497321fa.0
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:10:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798463429; cv=none;
 d=google.com; s=arc-20260327;
 b=ngMirzDN37bzy/lehUWdr0fBcVAUKlazi7CHt3xJBOzddVdqpYFSQ82uKIGL+SotwB
 D1z46Fur+qHjQ/APm8NG6IiV1z/HWt0Tvb01TsuDJYLhb9TWUZ8Xm5S6lchZZqvRRv4Q
 wRo0ADLkqIk5rz6ShvVuQigXurQ2bpf2mtjNeHU5qRQaB7hhWgtLmEtdNua2W1FC3aco
 tNEUgMLcGXQoa88SX8IhIVOg3E8CZ75YCgUWRAqP6FtHpi5xJ+NUXXyBbeiUQ62PWYHA
 D7bHudo7P0zu1o3OkVZ/9CT3uAc6u3F6/kYyibsunhXXJWLIjKdqKqU431GVL9FB2ikl
 xYHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
 bh=CpggKm+k+T8WvH2+tstRBXRXJxdbj2pfAIw0ztZF830=;
 fh=PLjLJtqxhjpEzRvAH1Ka4E2rfuK7NNO75QLxao9z+pI=;
 b=Dfsuq7JG7jLQGzVFB8CmAq3/BDO/fOAM+n1GkSnLWrrBhV54HohCrejcnLFlOwt/pL
 1wzMNgz/sSAKZ2RZ0X50sIhoYpGODxXeuiRGGqhweonPi4W385GRXGuGS7nJolfSUxG6
 lH7hxJ+Qev4ErYdqDDHOD4WccTTGzCobTY+HL7dDTPtwTWveS0LuMNIqfjd0Q7F5lsrn
 bktEYw5cWG1nxNi8EfGSU9fjVLy7P3a83tyc/sziCDOrheTRUR/r/9MiJ9dt+FFdTXzO
 3yK+WXnsU8N2n4E8mrXq96fjk1NdvBO34GZ8T9pmy3gUeFs6Im8QbYGiBKJVR0muNFFJ
 X88A==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798463429; x=1799068229; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:mime-version:from:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=CpggKm+k+T8WvH2+tstRBXRXJxdbj2pfAIw0ztZF830=;
 b=bVviC4GdojCWpYDGch5wYIkORX4rUGfqA/ozTU+jGhEDaaN9/j7+SXvrdSNlGUPYxT
 aUkknSX3Yy+PnLYDtzva9pOIWusllpPnpCIMY7Xezcgr9l1Ia+vyZjy9B0ZIe7LcRWe7
 7bZcFTNsMNNSgmxE8yyLglK3M9BWFKwCTdoY7eqxtQ0dncK1ofsqOz1FqpsjjThBUt/J
 nJ1xt6hxRH+MR4U4jJDr7CoDZ1Tj4pmD7guXyaw+IKyQ1kLlhS1NUF6vctsKGj+OkGd2
 Xvpx8sYNumK3Q696F0Waa3kMB2Q+u4pHZrYIgd6HgE9rBb07Nqyg6xEKVKX2iKbpxoFg
 LDiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798463429; x=1799068229;
 h=content-type:cc:to:subject:message-id:date:mime-version:from
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=CpggKm+k+T8WvH2+tstRBXRXJxdbj2pfAIw0ztZF830=;
 b=YVeU3K1eySMofObBG+Uq62xeGqLI6JEZ+qqOQo+SJriuocbSjivQ7YR/MatYf5a52O
 4wgGSQ0niw4QzeiCBHCFcdfqh56SCFGCnxUon2NFeG1ZX4G5EQfnBVyO75/5TI6OIFyA
 +od8qbCleSHr4ZXh8K68DqZlxDIJU20WYUdGG/GTZsebJ5aUaQZzkWF7w3Oy1cVmyw6g
 ZGlbMPhVM1tCVLg/cm/Ba+7E/QTGPUfWGrZIeaucglRepvOB7JoEMgAOwn1Vkun7kkWX
 2cUiQbwA/0inTIgcScpBuTgDPGLMI17v0vmue7EDM7aXbJgvpIYYKWdUDBLLR+TQv83r
 ErLg==
X-Gm-Message-State: AB4q+uH8PaLjAhapBOrVCZk+6JUr0/tcwFrABmdItoUTnub74vrQkSoE
 9052C1gWnYI96y4rBZSo9ni+5vDl2ApOTtH7oEwL2998yCa0VRBXpQhnOzpwo/s/drvANPFxkAA
 FnFd+ReX9XxCoE7Sd56EBRqfY7LX/1RDlb9/hn/RfkGljV88=
X-Gm-Gg: AZFdTZf8Q+ToGujIVxL18Q/MqzWaCy2LGcAZ1FiFf2ThH4UXjMjdMV6v6/X7qnbFuYT
 7rBNiFSAcQ2hMqagv8Yp7xQV2kfeRonuQfLCi7W/9Y33fPU0ypBp8z+yMehM5008W5nNgHmGkRg
 qoxH4KjE20lmlz7Hslnult5pW3Oo9B8cxrGpGuY9kBzz1l2B0WsqcDolS9dNtVxfzlYC22bkc71
 0HxInImGqxN39yuLNGAvIV25KACZAGTlyyiiw9c9x/VrDomRp3qHev3JHTB8n83/bAQTo4GpRxl
 viqTXgyh/bG1bmDev1w78F23bMJeF9gZfe58XGFeVzyAUazRD8nw/Q2j7OsNEwx3gSm098SGzfO
 D5cJ3ZPRrb5c+BJgs1SQX32DAFnoPSubO1aPi7bRdM3sM4tLOP7apEvmw1lxPKKapgXCMtso3Vm
 YZ5pfO/32kctrgZw==
X-Received: by 2002:a2e:be11:0:b0:3c5:475a:aab9 with SMTP id
 38308e7fff4ca-3c5475aacfbmr25511601fa.27.1798463428484; Mon, 28 Dec 2026
 05:10:28 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 28 Dec 2026 07:10:27 -0600
From: Bingxian Yan <yanbingxian86@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 07:10:27 -0600
X-Gm-Features: Aa3M54ouydyG0S9HDfP_mjTOwRdJpsXCwcwwFvizSG_wMYvUejY5vzBX10cGL-o
Message-ID: <CAKoTxXM+uV8KkGA5=__s5jgRGRS-shp1Huq6_RS6wc7RkgvT0A@mail.gmail.com>
Subject: [PATCH] drm/tve200: use clipped framebuffer address
To: Linus Walleij <linusw@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use drm_fb_dma_get_gem_clipped_addr() for the framebuffer address checks
and plane update.  This makes scanout start at the visible portion
selected by drm_atomic_helper_check_plane_state() for all planes.

Signed-off-by: Bingxian Yan <yanbingxian86@gmail.com>
---
 drivers/gpu/drm/tve200/tve200_display.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/tve200/tve200_display.c
b/drivers/gpu/drm/tve200/tve200_display.c
index 7eb2b01fb501..4f345b99a86e 100644
--- a/drivers/gpu/drm/tve200/tve200_display.c
+++ b/drivers/gpu/drm/tve200/tve200_display.c
@@ -113,7 +113,7 @@ static int tve200_plane_helper_atomic_check(struct
drm_plane *plane,
 	}

 	if (fb) {
-		u32 offset = drm_fb_dma_get_gem_addr(fb, pstate, 0);
+		u32 offset = drm_fb_dma_get_gem_clipped_addr(fb, pstate, 0);

 		/* FB base address must be dword aligned. */
 		if (offset & 3) {
@@ -152,14 +152,14 @@ static void
tve200_plane_helper_atomic_update(struct drm_plane *plane,
 		return;

 	/* For RGB, the Y component is used as base address */
-	writel(drm_fb_dma_get_gem_addr(fb, pstate, 0),
+	writel(drm_fb_dma_get_gem_clipped_addr(fb, pstate, 0),
 	       priv->regs + TVE200_Y_FRAME_BASE_ADDR);

 	/* For three plane YUV we need two more addresses */
 	if (fb->format->format == DRM_FORMAT_YUV420) {
-		writel(drm_fb_dma_get_gem_addr(fb, pstate, 1),
+		writel(drm_fb_dma_get_gem_clipped_addr(fb, pstate, 1),
 		       priv->regs + TVE200_U_FRAME_BASE_ADDR);
-		writel(drm_fb_dma_get_gem_addr(fb, pstate, 2),
+		writel(drm_fb_dma_get_gem_clipped_addr(fb, pstate, 2),
 		       priv->regs + TVE200_V_FRAME_BASE_ADDR);
 	}
 }
-- 
2.98.0
