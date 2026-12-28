Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5511D606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 12:45:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mIiZiTso
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B5F9510EE68;
	Mon, 28 Dec 2026 12:45:27 +0000 (UTC)
Received: from mail-lr2-f11.google.com (mail-lr2-f11.google.com
 [74.125.230.75])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 831AE10E37B
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 12:45:21 +0000 (UTC)
Received: by mail-lr2-f11.google.com with SMTP id
 38308e7fff4ca-3c4c70879c0so26202611fa.1
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 04:45:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798461920; cv=none;
 d=google.com; s=arc-20260327;
 b=ahHQU0ue61/zdkEmQ85v15BOUooaO8lwTbQCfjAmL4mN2e0+YwAnHDV4bOkgcdMore
 WFN/ncZgMqwO1hvBTS4P6CSY8PV8xvRKAihYLYF9LPoSQhYO59BCZMGcT7ZElyR/MO75
 6RL5iIIBwRgKaBgmG+hbyIKYQqQSTNcfURlfRqS5S4SpwLLJdlXQB0lxcswAIt4JW5Y/
 zRhDXjtudC5uuNsxNRA4B7YDvfalx7z9mlGZehU+nWHNhjeJ7KuGa5J/axTQeyxqyMlF
 5Qc1LePrfcTy2RtNYGr8X8G/IQXfOSiV3Rru/LyfVZDzar2v6G01c57GI8hhcRu2tSpW
 5GhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
 bh=6SE8BO0qRh63yWDKU51glI2ctDvWb5v9CBoJJySs0KQ=;
 fh=DUCWVFA/VgXFq6/p6I/8f3mhOms96P2UunB2fJoruKY=;
 b=RrezjcNVGM0c5pWYulSoEn6tBezVqSBrbpb+KujY74u6UiERlUVErd0FPkbjy2V3Ib
 FmUCLi10W0srUZlIUQFv4edE8S7T9IDlFgtnvmR7JrpFp5yU8CxBbQrsAuQs1WaHlJPh
 vlzzc5eGmboWqXGLmMhmTnt3AksM67qHzVK7cF7xCMLkfHDA0n2lKQfdaqlm6ps3h4eX
 nn0dV92F4MgsKaeB9oQ6z/iA7Zw3bACJXUrFcU63vZyD+y7ULrNpMKuqwO7WxHwjiOLJ
 pyqc7xhustdwG+tJ0vFOuToleqKq4J0faC5SN+m8fH8pxbhEuSirFcEXN3Tg1Mom+uSV
 +ixQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798461920; x=1799066720; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:mime-version:from:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=6SE8BO0qRh63yWDKU51glI2ctDvWb5v9CBoJJySs0KQ=;
 b=mIiZiTsoKsceIYqcPWWGhaV0YrkQAuHn2irsJu3rdFfdtQq0onlmAurNC4L0QojglN
 XvInJh7Po5xv2C8fKwXONGcEb6pWEVsROxHUudvWIFBBgupA+DzuPjmRKwW1eoSueZ1d
 J34FnX16IFKJDor068Ocp6by/V7qyJFGf07e3Xyfc1/R6N/7iA4B5DtKCZY9H/7XTh0g
 SGYwTbx3rz68rIq4omDO9+0Y1vWKHh005hezzF5bJLE3o7jsb7Phz0CHpxkpoZZ/x0EK
 I3D/ngllka8e7B0inusn5a1wMS+FuGUHjYjbWZTF/gPGWN9scE44VG3Fdp7ADlX2MpZC
 13ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798461920; x=1799066720;
 h=content-type:cc:to:subject:message-id:date:mime-version:from
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=6SE8BO0qRh63yWDKU51glI2ctDvWb5v9CBoJJySs0KQ=;
 b=1y7efcALQthn6by27+gXN1xYpmgjKaRQaV/xvc840fpb2mYOXlTFQC9b/VD0TwO45R
 5s2YGN1nPdbuB3p0SMYue+wtd/pxYCInuwz7WfYkzNFDtgS1OWwv7JCVzO6WIt4mgNPP
 wVr//f+dkExWo41aZTnhaKVzDH90K6J/o3uNDxeiXPbPSzo3FDwQMhpobtUaIv5VD0oj
 fqTq0rSSYeDpYWePHVWpXlu9DL+k2tn/qDsN277MYJDqOEpi3tuIPrutNCIJ7rGr+Flb
 C1M1eQdSINeu/jEJ4M7ER31Wm3dmHxpPweWBM1gfsTc7lvFkVMLrJDFZ5zv1uRca/nNX
 3r1w==
X-Forwarded-Encrypted: i=1;
 AL+hErGjETIdWfVkfW70WeCcX+T2geBlu1NB0Ue/zCZW71DeAobkO1e6xdx7nFOr4Dpy5kA1gX8O2dsZfdU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFIY4OjDGMdOmZMYizFlJLS8zSTtNvVOdgGxyhqhJ40zYgNs7/j
 9xswqyDEdPmdn5xNFbfhy7Y9KOApj9DfksUaMOU/wLn2wEC63JF5sQIBrHW7iKchob3Eu8VdkiY
 HoPCurB7J7Rt37vjWwm2NV/4G8hBG0+f9AQzcW/XzNdEt3oI=
X-Gm-Gg: AZFdTZdo55L9pWn6O9UqJQIbar04VyqPGkHTcBN3rrjYq1ivRdC5+ZM84SbzXz82Vr/
 X4CAQxhZUi6Sy+yO0z9L9xsulkjRVjth1lHdhiGDlzrQRnB7FM1twCP9K9aSyucxINjiscBBKNM
 6QbhVwI/gNUPT4oz0qj9sBKSyeeN22IIn0zMg/3hcy5HxKaA6r70TcnIxPtZF3wDGwm+YbtaTyx
 JpXJgG7+hR5TelIcLGSJiHQZ4BQ1SPdeZCVsQRDd7ua7mRZqMbyXS9xfl4UK2GWvoDEnUMp/W6M
 8Z4oY+oZD8Tt+i3prI9kbhxTB748AUjc5Jf9qyZTk+4c3VMcYx4HUlo1HS3dLKN7bPo40KqT9tD
 HdX9isKM9HTXoJVmJeva35nDtUidbsuh5GohpW/U2SRiroqYe37HoTpk2Cfo5dcuP4Zh2gIpfYT
 RiGTMNH5vjJG/PpQ==
X-Received: by 2002:a05:6512:3c95:b0:5c5:cf8a:b0f3 with SMTP id
 2adb3069b0e04-5c5cf8ab3d2mr3040049e87.14.1798461919413; Mon, 28 Dec 2026
 04:45:19 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 28 Dec 2026 04:45:18 -0800
From: Bingxian Yan <yanbingxian86@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 04:45:18 -0800
X-Gm-Features: Aa3M54o-ga_6tnQIMdvMcMvsZ4Cp3sjPUKUHDeHN9muVJoz_NABec4iKqYDuXLo
Message-ID: <CAKoTxXOkhDHZgTfMztvfJcKLcTLKRoMmpPOKeWThp79WXTg+Yg@mail.gmail.com>
Subject: [PATCH] drm/imx/lcdc: use clipped framebuffer address
To: Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>
Cc: Fabio Estevam <festevam@gmail.com>, imx@lists.linux.dev, 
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

The plane check calls drm_atomic_helper_check_plane_state(), which clips
the source rectangle when the requested plane extends outside the CRTC.
The update path still uses the unclipped framebuffer address, so scanout
starts from the wrong pixels in that case.

Switch to drm_fb_dma_get_gem_clipped_addr().

Signed-off-by: Bingxian Yan <yanbingxian86@gmail.com>
---
 drivers/gpu/drm/imx/lcdc/imx-lcdc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/imx/lcdc/imx-lcdc.c
b/drivers/gpu/drm/imx/lcdc/imx-lcdc.c
index 30469f98acd1..1edb77bed8c9 100644
--- a/drivers/gpu/drm/imx/lcdc/imx-lcdc.c
+++ b/drivers/gpu/drm/imx/lcdc/imx-lcdc.c
@@ -151,7 +151,7 @@ static void imx_lcdc_update_hw_registers(struct
drm_crtc *crtc,
 	u32 framesize;
 	dma_addr_t addr;

-	addr = drm_fb_dma_get_gem_addr(fb, new_state, 0);
+	addr = drm_fb_dma_get_gem_clipped_addr(fb, new_state, 0);
 	/* The LSSAR register specifies the LCD screen start address (SSA). */
 	writel(addr, lcdc->base + IMX21LCDC_LSSAR);

-- 
2.98.0
