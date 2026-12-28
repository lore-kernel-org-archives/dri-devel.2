Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35D61606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 12:51:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BDwjR4PF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 965C810EE88;
	Mon, 28 Dec 2026 12:51:45 +0000 (UTC)
Received: from mail-lr2-f2.google.com (mail-lr2-f2.google.com [74.125.230.66])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 50AAA10EE88
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 12:51:39 +0000 (UTC)
Received: by mail-lr2-f2.google.com with SMTP id
 38308e7fff4ca-3b01baa85f2so37284121fa.1
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 04:51:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798462297; cv=none;
 d=google.com; s=arc-20260327;
 b=gsweVV2kslmBqVxmv8/nNG+WHDu9utGAXdBFBJbVvY4DabSemYCQzWdyKTU67FZi59
 FmFjzJQfeaT5NKHtrP9OI1QC6ZpSDppANtvk80975ItyZCZeBERAZTwOWITG93XhXVHO
 O/LHc2wj5GrDwrWuI9SI4G7YmEjn2nOCtTwMMzXC59q9S/dmQxyD/2ChH+gvUUsKV+Kn
 adJ/GKXchR4KbnYXQkss2CmqNy0LB1e1Co1u/u3+6B8FXwmW7tWGHYlBK6oRNSIdy9g4
 A/BFRvqbwckbFZJpuiqGY5D3LvqSL1m4pW0pF/r3dVf2ayzz+gupoK+Hdfx1Wg0yfa3L
 cIFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
 bh=UlM1VoKxm2gTuOvoZ7xfH4ppFsGcwEMr9Z/ZgvGgBls=;
 fh=v3LfQ9EIjtwjlGSKjAZZJpK8W34TLbEpVcUlHhCE/tI=;
 b=D/N6c6iw8YunloHXl6ohys71BybCeWxxHyvB7njYxKSID8fVbizJPSRJqTImIKg0i/
 MzThx4n4DklUuDI2lnmD8VSVFB4xM0CniDTozDqYj2DfdGi2aMRQRgIHB5WAMlTC6dib
 vn83ekiPvnyoeent0WBL4AQUqSv8OZ4ID41s7+bJxjK87IF04uGRLZ+FfeTt615GYwy4
 IffA4eBx/2nP91sbSu/Pu/TA6TuXcDm4FKG4tdZ4SeETXSt9HJZxq8uncv5stnlrfXeb
 NESjpg1fR0J9G3A0JW6vibgMsTMf0N2ZInb2EjELMUhYfobYMHlrob7GXNJ5l0nh5aXp
 4j+w==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798462297; x=1799067097; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:mime-version:from:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=UlM1VoKxm2gTuOvoZ7xfH4ppFsGcwEMr9Z/ZgvGgBls=;
 b=BDwjR4PFUwm1J9Ys43fdZVcr+ABuaDSLdJmCHJFM9kqdeRZv6YJDuwbJRn1RszGaUm
 /2xQjVHMueb4+v2yzjBd2QQAzyPLm/QqX+9jZw2L+eW4sOJjIItht+dPxv9igRFNQx96
 cpvGrEg0DvCBCa2IvjfUWYjwzXodP1o1pO2FzPICX3mAQaipuBm5f5VdLiokcSeeAkYJ
 jo2CsHoce2IE+uMhBRe52Gmx3Lge6K9xREUyTjojzUR6o9c8AG2Ga4ZhgxHDzwsC6fhg
 134z1mmgTwImE9MtpqZEM73Q+xa7ql2+hAv2DLVZiOZMJINO5fw0i85EwXp/DW7220/8
 uY4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798462297; x=1799067097;
 h=content-type:cc:to:subject:message-id:date:mime-version:from
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=UlM1VoKxm2gTuOvoZ7xfH4ppFsGcwEMr9Z/ZgvGgBls=;
 b=QNfBLISAaTYzW0hRTUsrA0r3X5DHJoUvf5Nc35fs1o1ioZcB5t6NHJx5Qjx4MEgC3S
 uFU6K/x8GXAmyUyBNYclszcLjLoEQoujp9wKA3jWbjpRq/eQCRhcldMbhS3Ysa98Cn1t
 piRnIm3GVAelZvXlXArzAXFz+aKMyarWdp1N1VBsW6RTE+sqZATgITW+DhpnQdawQEW+
 TWABe3YhKLsQOOHDlR4vcfMhLgvxSym3EUBiFGrgs14HbkPjq2e+Pq2hgnEoAptfFid6
 F47xgk1UxYl9qOONQgiBxjZE1tGPvk+cMMadnqty24CVf8pv6W1DbKcY3tVB3chVvz4+
 B61A==
X-Forwarded-Encrypted: i=1;
 AL+hErFgxWvy2lMOAIq88dmXbmCBAAVmj/UCBLd3es/XrtU0LgSRmncmhYQgmUnob7onr+axIDzbVDsJrFM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHAil7+KZRPfYs3Hfe6z64nI4V32i1SwH7C3jk2ET7jiNVhYbO4
 HMYYU/cymHhq2Uk63DIcL7pif3tvH2tO/ARLubuNno+EZpUZQufAHXI/p/f+mX+iYIO1eD8ECd9
 LEed7br3wiEddxdE4XYuO1MLfgeiyA3g=
X-Gm-Gg: AZFdTZfIlQQJBiaHoT5v9xe5wYXavJD7dNhb85t303umvReVgvpzrKioQrzKwZiS+/q
 WQn1fFd5Qdu6HNe+iLiATuSRiNlL6xfQXXgfTk8KVvHHO6bSGhCwPXTUer/b05mDXQsy/H3w65j
 isfTW+NTXYlzLjHCIVSwEhlBeQ2BcijloTQoUCEFGtffzACpAi3W0xJ47G95asBIjgxJWXUEkGT
 Uz8MmhY4wHGOuNxy8GQJAiG6RRqTDgB3QFrd3Gi07SoQKIRSlPJ6NCbzLOYeHn8s0mOqwky0vui
 BLAhEJTKpxE0SwiQpdNDow2VGefVBo4MABzw1XaQ/oA+70TapXFHI0x5QZXaLogC2Dr4RC/Qz6b
 VJkRRN4zGUgYI2DHiYFxWskNS0F3Z+xTkB3X7xMP9feY41E+fWKMr9HwmF05uplQ1GNFywS6AqP
 jgmzRsEDwPmEhZKQ==
X-Received: by 2002:a05:6512:3b08:b0:5c5:76b7:da0c with SMTP id
 2adb3069b0e04-5c5a3d2c499mr4055169e87.47.1798462297371; Mon, 28 Dec 2026
 04:51:37 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 28 Dec 2026 04:51:37 -0800
From: Bingxian Yan <yanbingxian86@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 04:51:37 -0800
X-Gm-Features: Aa3M54rYHe8PPWyOOPG6uPnH89cxz1saReg9Me5uT6u8Y6Q8GRYTHJv6VBvbdaU
Message-ID: <CAKoTxXN0ms7V5uR1ML8WhAOfX=L2Cz-N8s46pSKa5-pGEnKeZQ@mail.gmail.com>
Subject: [PATCH] drm/lcdif: use clipped framebuffer address
To: Marek Vasut <marex@denx.de>, Stefan Agner <stefan@agner.ch>
Cc: Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
 imx@lists.linux.dev, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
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

Use drm_fb_dma_get_gem_clipped_addr() for the initial and subsequent
framebuffer addresses so the address matches the source rectangle clipped
by drm_atomic_helper_check_plane_state().

Signed-off-by: Bingxian Yan <yanbingxian86@gmail.com>
---
 drivers/gpu/drm/mxsfb/lcdif_kms.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/mxsfb/lcdif_kms.c
b/drivers/gpu/drm/mxsfb/lcdif_kms.c
index c67f58a408d0..b43049f1697a 100644
--- a/drivers/gpu/drm/mxsfb/lcdif_kms.c
+++ b/drivers/gpu/drm/mxsfb/lcdif_kms.c
@@ -555,7 +555,7 @@ static void lcdif_crtc_atomic_enable(struct drm_crtc *crtc,
 	lcdif_crtc_mode_set_nofb(new_cstate, new_pstate);

 	/* Write cur_buf as well to avoid an initial corrupt frame */
-	paddr = drm_fb_dma_get_gem_addr(new_pstate->fb, new_pstate, 0);
+	paddr = drm_fb_dma_get_gem_clipped_addr(new_pstate->fb, new_pstate, 0);
 	if (paddr) {
 		writel(lower_32_bits(paddr),
 		       lcdif->base + LCDC_V8_CTRLDESCL_LOW0_4);
@@ -697,7 +697,7 @@ static void
lcdif_plane_primary_atomic_update(struct drm_plane *plane,
 									    plane);
 	dma_addr_t paddr;

-	paddr = drm_fb_dma_get_gem_addr(new_pstate->fb, new_pstate, 0);
+	paddr = drm_fb_dma_get_gem_clipped_addr(new_pstate->fb, new_pstate, 0);
 	if (paddr) {
 		writel(lower_32_bits(paddr),
 		       lcdif->base + LCDC_V8_CTRLDESCL_LOW0_4);
-- 
2.98.0
