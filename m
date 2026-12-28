Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C701F606A682
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 13:04:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KclVybKJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E653610E05D;
	Mon, 28 Dec 2026 13:04:17 +0000 (UTC)
Received: from mail-lr2-f5.google.com (mail-lr2-f5.google.com [74.125.230.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 840A810E05D
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 13:04:11 +0000 (UTC)
Received: by mail-lr2-f5.google.com with SMTP id
 38308e7fff4ca-3c424a73a45so21558031fa.1
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:04:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798463050; cv=none;
 d=google.com; s=arc-20260327;
 b=PmctZcpe6rKl06V/blLFbqAt1xMdmw91dLmslbhQxSjd/FBiyWEJTgSJAZ/ICxcZIW
 p9F1ZqURz8luhByZOVWrLA/1YHLNwVK53amsJGpFVij0AXQOJFyqr5Sf7woHkNFFvjz3
 q2a/br4RwrBHyVmfGZQALVHdPOPJ2Y8ahXQEFuzcp/303qSBvCPKD3fHjFgm22pGFUBX
 t7GGgsE4WbvmOPqAf3KopkyKpnXt2VIYkKa6Br9/Pur0dL1N+pZza+Qrh4rm3xNGw3u4
 LKeQAGyfElJqptCTAzrPCRjaj/+f/x07czy0LneLrm9YgEEbhPEzIdc08zBb6nbChGAB
 cRpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
 bh=7xYZAN8+Dgp7rPAz1wvMxghyZmCWhYN3+8D0rMiOQJg=;
 fh=E8nuP1Vq2NXYegfbBYAdFcFM/ORsf9SHFE5iguPZqi4=;
 b=gnXFgMGANlFdyggYtI2AbyYbDgxBm+d495snyC3YxRfb5X6LFJ8P7/DT7k0lkgFViE
 KmgW4AYFdlPdvpfrXyc3TXM+wLxKDLLzlVauPRyPNVNG4SHaUbJeYlBRVW77btvfGnPd
 x2ud424Ktoe2V+6rUspmgfHWrU4bRCyalkXLawYDwNaiQqRgBSS5qcUdkjVktUSRBij4
 L0MLUvYNn7etJl3IF7TGF+lOVrK3+vvwsWGBM0yFmbfkt/5CPkXj+axCXcnDsIi2D4EN
 BFCtuV3wTcaz52UGOS62CVkp31zQsDuKLx+URaXvm+JzVPOwCJGPAgjdvrOAq6e0y7mI
 1kAg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798463050; x=1799067850; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:mime-version:from:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=7xYZAN8+Dgp7rPAz1wvMxghyZmCWhYN3+8D0rMiOQJg=;
 b=KclVybKJ5SYaJQfa3YX/yPsT7DVbspC72QKvHknw8FZLTe/UYzaKQbbEkkuERQcjD8
 t80lcDpSpsjNw7MdixwTdKpPfRmkAxvIdms10MqrP0VeUAQ08Rh/tamk5RXi03Xxyr4Z
 NQ4d7ez0EatqWucNmnZzv1M6WrChvMTwR9PLutsDT3t/6u5Gij6qC+D0FpR1C40VA7qe
 +eo5ZYAnxVta0vf5QJYZrp5yKPg3qmg+t4Hji/3qzSYMr6kqK6trHS5kPHlTekPyswK8
 ID1NoEVc2M2opJyPBzEIo2R2zMDyjFvNnWQVwSrhuCDIv5ti3+QGdcPeMaArYg5UdXKa
 Q1+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798463050; x=1799067850;
 h=content-type:cc:to:subject:message-id:date:mime-version:from
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=7xYZAN8+Dgp7rPAz1wvMxghyZmCWhYN3+8D0rMiOQJg=;
 b=DyUZ5gFF9EJSwMMKBSm38/gEqZE7cVYQjOEkDhrEHoCP/EcaflCISAWD1snfiGYuh8
 hTPa7buFjb3EdiI++OEd2nqCPu+3yzHtiF/G9MwxzRchj+CXIEDFzGSXRD6vd1GtC3ls
 MJiD8v6W3twV5F9bwJEzjmSIArDnSyFMZ9QMpKc9O7O9wG+5cSDJjXLleIkl8O7F/Uh/
 XyhkAHnvcmgfd8RjZ67Q5+qWRgOaIboWMB9d+RC60VPtG5DU9VlOda3gqybwnO5W34C7
 1Fv/AP7KnV6NJranvgFnz/jzLZeBE7eL0fjyNSqSU3cCwR/K1H6Rml61Kif+VMr69AO9
 NYzw==
X-Forwarded-Encrypted: i=1;
 AL+hErEFqp0LOFUrV8uvs8Vx7NY229NuEUL/z7nzvemKdHEUOSevDxB458Cuu178+GdjJjiffqud+Cf5XcQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHBuzqVwpE/ypqpao4L8s24f7UZZvxeQlQvfVTRyKqDqd0qn9Ku
 qRVroC3v7EfWgIABfIMm3MD+NhFS0MBdx22Or29TT5RNDIj9K6PXCUCu8dC6jpwtuUwvJ+qXN0O
 Q4tKc/ukslGfea86N9GPXMXUFZVwY++A=
X-Gm-Gg: AZFdTZdR1FZBFUxqoM3CZpHNwFaCmlrwrCafFSkDNEbefBycLuf2YFZPFD/XHSJq9Yt
 tX7VyA5Y5ZVAWSxYxvlXUxooccUGs8xE4MeVBBzy55TIWkfV6pp4wqvVyKyWD9HT+d4FxvC33ni
 9SPMjl5ww9LOzTwn/SO7nnyFhV2LJywcE9Mejx/ymH/TqXOOEnQvFkqSM/uMA91EdJ6/z7h/WLm
 hjTOQpbhH6HoPUbgGtalTEzp5QAjMLlQSHRPgf77xQzUbEuRuBnMpL6A6Y8FRsBfQlj7mXuE0et
 dN7jtVs1X1/6vNx552DOiAgDZvPZt+9KYg1hVaExxawAEviCtRgd5eWuGc0dvHrL3SqIuIBNe7z
 no31ebWg0chzn98ylPAe8L+hXrkMBiN0Cvj05818SFo5J8A+ewCf6hYSL/ZFbJUFDjVnKB0dypp
 r7U2n1Y79M1/izs2nDRN4lCY/rB2Oi1J4qizg=
X-Received: by 2002:a05:6512:10d1:b0:5c1:7da5:7171 with SMTP id
 2adb3069b0e04-5c5a40135b5mr5113080e87.56.1798463049373; Mon, 28 Dec 2026
 05:04:09 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 28 Dec 2026 05:04:07 -0800
From: Bingxian Yan <yanbingxian86@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 05:04:07 -0800
X-Gm-Features: Aa3M54pcHb4-V6rttI9ApcBQbZUFJ8ORbWlL06S4FCbjvDab3nIyPIablqXFe34
Message-ID: <CAKoTxXOsAVPh6jnQ47y80PZJzS4-PxOos+NWfPuzf-OFsfSHPw@mail.gmail.com>
Subject: [PATCH] drm/mxsfb: use clipped framebuffer address
To: Marek Vasut <marex@denx.de>, Stefan Agner <stefan@agner.ch>
Cc: Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
 imx@lists.linux.dev, 
 dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use drm_fb_dma_get_gem_clipped_addr() for the primary and overlay planes,
so scanout starts at the clipped source rectangle when the requested
plane extends beyond the CRTC.

Signed-off-by: Bingxian Yan <yanbingxian86@gmail.com>
---
 drivers/gpu/drm/mxsfb/mxsfb_kms.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/mxsfb/mxsfb_kms.c
b/drivers/gpu/drm/mxsfb/mxsfb_kms.c
index bbc2a2df9f16..166d873419ec 100644
--- a/drivers/gpu/drm/mxsfb/mxsfb_kms.c
+++ b/drivers/gpu/drm/mxsfb/mxsfb_kms.c
@@ -401,7 +401,7 @@ static void mxsfb_crtc_atomic_enable(struct drm_crtc *crtc,
 	mxsfb_crtc_mode_set_nofb(mxsfb, bridge_state, bus_format);

 	/* Write cur_buf as well to avoid an initial corrupt frame */
-	dma_addr = drm_fb_dma_get_gem_addr(new_pstate->fb, new_pstate, 0);
+	dma_addr = drm_fb_dma_get_gem_clipped_addr(new_pstate->fb, new_pstate, 0);
 	if (dma_addr) {
 		writel(dma_addr, mxsfb->base + mxsfb->devdata->cur_buf);
 		writel(dma_addr, mxsfb->base + mxsfb->devdata->next_buf);
@@ -556,7 +556,7 @@ static void
mxsfb_plane_primary_atomic_update(struct drm_plane *plane,
 									    plane);
 	dma_addr_t dma_addr;

-	dma_addr = drm_fb_dma_get_gem_addr(new_pstate->fb, new_pstate, 0);
+	dma_addr = drm_fb_dma_get_gem_clipped_addr(new_pstate->fb, new_pstate, 0);
 	if (dma_addr)
 		writel(dma_addr, mxsfb->base + mxsfb->devdata->next_buf);
 }
@@ -572,7 +572,7 @@ static void
mxsfb_plane_overlay_atomic_update(struct drm_plane *plane,
 	dma_addr_t dma_addr;
 	u32 ctrl;

-	dma_addr = drm_fb_dma_get_gem_addr(new_pstate->fb, new_pstate, 0);
+	dma_addr = drm_fb_dma_get_gem_clipped_addr(new_pstate->fb, new_pstate, 0);
 	if (!dma_addr) {
 		writel(0, mxsfb->base + LCDC_AS_CTRL);
 		return;
-- 
2.98.0
