Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 264BE606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 13:07:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wTpHw9sb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 781DD10E5E0;
	Mon, 28 Dec 2026 13:07:26 +0000 (UTC)
Received: from mail-lr2-f9.google.com (mail-lr2-f9.google.com [74.125.230.73])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E948510E84D
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 13:07:18 +0000 (UTC)
Received: by mail-lr2-f9.google.com with SMTP id
 38308e7fff4ca-3c260d08c2eso31691751fa.0
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:07:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798463237; cv=none;
 d=google.com; s=arc-20260327;
 b=TtStK6MPk2hCfA9rQ6kcaZyRpX7OiHjXzLDh5h806jnIxET9gjhfHMgnhHsGZM2Vgk
 TDpaJU/b5Bwn6PyvY3DnzKB7UVkBItdmp/IGPzCUTDlx30V2+5PfzVDko52yxqn8mMn2
 5oDuH2biJ40aUr3C1/HsW8g7bUIAdmXyzzsYqKT1TGWsWU7oFcIwl0M32VvA0VjuoJq6
 J16U5/xDdcI3XiqgW8n634OsqZM0gb3EMV0aLCPVZ80Q9eO4SvLJQ903RVa2GyZaX4VC
 OdImON78SNrjvRIauK3dBF678ta5UR6TSWr4jANKG3HT3Yjo81K3dIOmqVHlSb3EO9yX
 Bp9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
 bh=N87q7zAKk51jdi+KJoNz87ywg5eUZtHYQJkrbGEAr1o=;
 fh=PLjLJtqxhjpEzRvAH1Ka4E2rfuK7NNO75QLxao9z+pI=;
 b=dvCTLRtgdR3MfLLEyfYvXUDpasu/rhBgOmRqyz18o/CSe70wHsPqnbo77YWTNNU8pS
 PoTnaffrR4NDL19jWvNc7q7bX4tpR/N6bdZaqavTf+UuySf5YkJ9lHW6KU2uByX3Hd9M
 b3+6safdRFo2xNA9jv/Jj2s6Ngsrq2KDf10gTQmp8EsdRxiAHkpCtrG12KtMU/GdPWQ0
 lcH9Z+yQrJSF7q4jG+hDZS6QwEM+D9ND3pxGQgcgL+dX2+hNfTEAx86IQltGh7RR8VBI
 XJa3rvyXRzNBOAC/NWHPSCB4+eby6RC9xhY4+P8hMqRUBQ+BBOsS9Fq5X34oYymfN+Wg
 JeiA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798463237; x=1799068037; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:mime-version:from:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=N87q7zAKk51jdi+KJoNz87ywg5eUZtHYQJkrbGEAr1o=;
 b=wTpHw9sbFVBdlrmviOAdc1DvyvW7PxGNfG3P2RigRESaKOUiIFWMGh5tm/LGTv/ZkG
 P8161zCkeivjHwEw+8jip5FJI1CbDPt6uoUmCGPJ3+MhVvId4ayacBqa6TySPDE6RgGd
 YNeYS7RU7FhNG6PBQHq9XREm2JIHF9CgDTqkH0U245AgvnkSd/4roG8W4fCnNq6r6TMI
 MBDoRZ9qiSsc+5pA/VnNXv0sz+6ps+R30auivC5bMg4KuC0AYxu9NoSSdbTI3mlxm8W8
 VIxcI8Ajs42BF2rTDJ4UOMfII8trPVpYgL4/rP/ikOoZAtpZcw1gpKS4AOlKzczjFJtY
 wD2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798463237; x=1799068037;
 h=content-type:cc:to:subject:message-id:date:mime-version:from
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=N87q7zAKk51jdi+KJoNz87ywg5eUZtHYQJkrbGEAr1o=;
 b=lIIoHseFzt39vraYu++3hB0rtoWEVZ/Q26vmwYmNukLf8mXGED3E9jduMUPN0S0/wS
 MNqMdpil9Dec4FkKABd9qFlruaW0pIVWhto6jBZeD90g4+e8NviA4GR22PipNFCmrYux
 odsNiNWoLhZa3pAb/1y6h491qI1R2GRWCsWiHP31Ynk3nVzNzVywbUqC4pB8RPuUk8Md
 q8Zxf00+NLSB3lpWkf/gGLfSFtcMzMj7a6B8+Wmh0ZfyxJDSvoLjkS+7OQrI04HwE0+3
 xbgSdAx9ADoREMswi3NrWofSNFPIMeQviPDsbg+mMI7IUA56GwvNrMML6WvzG000S3zd
 rBrA==
X-Gm-Message-State: AB4q+uF+xdtS+tau/y0xMYF+5Cxw2Yufaw/2m3qP9J+MuMTxczcCb0p2
 jmWStz+oKhqgNV4oyDHp1/zvw2ap4ovT0ufE4w+PO+u5VsvIAYc+R36WGTqxJ/xS2vmmSklmJNN
 ViWKXtv/K/gdH/thXVzpV00UXJ3d24CxB1fiYhxUIuN6z9XA=
X-Gm-Gg: AZFdTZeda1y90oM7StjTXqf9k9psK6ZQFn3BVch3txWiQCeYVDAcIcUnHr4Y3g9pg9H
 7vxxpExc4BtdZbP2e3Lrm9694id8V0qOrAPIckubtkHkOsq9HpS6thJ4D9rgOwWOnsR7eO2TWz1
 YefVZevBw2OsQ8f/zpj//QdWh3c5WcyJ1AyP3KUq1fEXrHAgm/EFU1u42Qq/XhMjvrBUUmjWcLF
 21YUpejQbnoyFgpF5VStQxFtDm0pAKFRMvtsJgB/qWSlOtIATcCsZuwVY/a6uA+yWXz0iNKnNCG
 xuPvJMSKur2xEjWvPJxg83TdjA1Dh/RPt0dB+h2TPxWmBwO2uc/CsSNGgdnMYAr/A68Z+rwmjfi
 zoNTEGDrJE3veyTjn3j8gy8f922WJpFbdOUUB2ZpqtglPJS3upy2x6OUVyH8Bv5C9HhEpx8v7EC
 GfuB9U1uoAb8HRPg==
X-Received: by 2002:a05:6512:3d8d:b0:5c3:8fd0:4b24 with SMTP id
 2adb3069b0e04-5c5a3cff730mr4539113e87.35.1798463236774; Mon, 28 Dec 2026
 05:07:16 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 28 Dec 2026 05:07:16 -0800
From: Bingxian Yan <yanbingxian86@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 05:07:16 -0800
X-Gm-Features: Aa3M54oO8HRaoGof1mfJetirSinVTAjJ2bVc-ZDTNfuUErhd4V-2yA4-sZyxehs
Message-ID: <CAKoTxXO5ethFFeSagCGaV1Kjh1rHCjH1PequgE6=aMzbqxgk+g@mail.gmail.com>
Subject: [PATCH] drm/pl111: use clipped framebuffer address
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The plane check validates the alignment of the framebuffer address and the
update path programs it.  Both use the unclipped source coordinates even
though the plane state has been clipped by
drm_atomic_helper_check_plane_state().

Use drm_fb_dma_get_gem_clipped_addr() in both places.

Signed-off-by: Bingxian Yan <yanbingxian86@gmail.com>
---
 drivers/gpu/drm/pl111/pl111_display.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/pl111/pl111_display.c
b/drivers/gpu/drm/pl111/pl111_display.c
index f5fe5c5e0df3..74fafe91edbf 100644
--- a/drivers/gpu/drm/pl111/pl111_display.c
+++ b/drivers/gpu/drm/pl111/pl111_display.c
@@ -117,7 +117,7 @@ static int pl111_plane_helper_atomic_check(struct
drm_plane *plane,
 		return -EINVAL;

 	if (fb) {
-		u32 offset = drm_fb_dma_get_gem_addr(fb, pstate, 0);
+		u32 offset = drm_fb_dma_get_gem_clipped_addr(fb, pstate, 0);

 		/* FB base address must be dword aligned. */
 		if (offset & 3)
@@ -413,7 +413,7 @@ static void
pl111_plane_helper_atomic_update(struct drm_plane *plane,
 	if (!fb)
 		return;

-	u32 addr = drm_fb_dma_get_gem_addr(fb, pstate, 0);
+	u32 addr = drm_fb_dma_get_gem_clipped_addr(fb, pstate, 0);

 	writel(addr, priv->regs + CLCD_UBAS);
 }
-- 
2.98.0
