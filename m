Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38A98606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 13:13:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r79MOvGo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7C12010E402;
	Mon, 28 Dec 2026 13:13:47 +0000 (UTC)
Received: from mail-lr2-f5.google.com (mail-lr2-f5.google.com [74.125.230.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7D5EA10E545
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 13:13:40 +0000 (UTC)
Received: by mail-lr2-f5.google.com with SMTP id
 38308e7fff4ca-3c81b62f0e4so10018651fa.0
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:13:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798463619; cv=none;
 d=google.com; s=arc-20260327;
 b=T1tT4hVMWde3w71mLSw1i18SwBgf87Q+tp70csT8Ef6Q08ufN1f6EMFTx109r6E+RV
 xJnTo9RXPiU5jhhU1CPRwNO2paArBI8hThDz7RZmWiMtJF1vwPDKg/QMmHlhDZc2XAQo
 ye9QRVzQRHrWSAEYAtF7CD6bMw7GjxhoFTERDF7YEhYuVBv7BC73cB1DjENgR6tpBS9q
 rVJtGgkUkiVxpUHhdwXSIHGkquqAsQKAmGXhzJ+Je9J1uznS6GKFAddhKNJeGlc1nfmT
 IWXW9LEYHnKzRQ+g2+nkmMZlW7+an3tRD/+Wjn9fTVRkIXbG7qbyJwNrqQsLSQFPgTe1
 S5rQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
 bh=4gqhXsdYrgLOHT3GPcTe3fXz/iiXZ11T2VzRs2ldoWY=;
 fh=q/DKs9kiMc7lMutgUPvJaDwclHNLlz0UDjl/j16IVQI=;
 b=fTw5Y1NB6zrj/V+Hcw5RXUA4k4ekKoehS/TQbwMB59EhQexuCnzu3DNCuBMML5uZL/
 gW9uhk9aztjj1DQo2UsRUxrqbR8BcvXlQkfb2j5IbatpcQq24TWVmvoA2Y7qyq3DleBp
 AbLRTIDN3xkfGYleefzgSoA2gFYbstuLNLkPW9rlgGc8z/lZuFG5tUyqFPYmmgbwB729
 H5HvCoN0+w7bCBAygKT2hqvN1ezSY+DJAsz2ykhTahzHZMzoJ5tAVRRaltlkuPz/cKI+
 4FhrAjzqVAg9+b9EDoGJ4w2SE8h5L3wdUpF/dZzUv3h4FAGftA3fkz/1N7bYhpQVfiJC
 ThQQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798463619; x=1799068419; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:mime-version:from:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=4gqhXsdYrgLOHT3GPcTe3fXz/iiXZ11T2VzRs2ldoWY=;
 b=r79MOvGosCjUs7j8tcjtBLL2yBWF30CHxZIIAY+Lefpd0FHE1iqOsIAdR2uMCRND/b
 rKcHw3xza5BWmMMEh6xLS3/ss0L9fhqwimCk+i8j/IMDSdle1KXEfuR6+8kla0DF+dpA
 pMeALYsfBjUI3DYk5QO89oJ6YgG1z0bUbb9G4/tft7PBJkTJPLHob1nutiv+uWXAcjt1
 G0R/c8ywLZ92qBzhQgyvpXGeQxXf5m43dY/5RgWmo+dmQxaJhHpImLlMhhWbpGV9UU7N
 XmPOoBNpMs8fHrPCkNMtIWjm2g/uBGMIRMb0S7Xdh99rvq3AJruiojsmdnoPAN5Vpbc6
 t+tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798463619; x=1799068419;
 h=content-type:cc:to:subject:message-id:date:mime-version:from
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=4gqhXsdYrgLOHT3GPcTe3fXz/iiXZ11T2VzRs2ldoWY=;
 b=NqfNPXN/ly7ddnZjH334+1dw5nqVt7/vrrEPIuz25z3x/tYS4pqpqZmePNHEPotadn
 mX1fRexhNbhUfgHXww9Q5Pc9VjGM7MWNj40snahA4gAYN+X/jE1UFjXHqeoQsTYpIYRz
 VCtLmUUHCaq/Mx60HYNpawdmTxklpowCtj6d8ZPwIwvvtCgVy3HYU5g6IxPJigDcqJN3
 xFOA3i3gn/tYB7A6HzYsP+H82GiCiOFj11MWbCUm0KZfToC0SeN/aChSm18/D7s8XX/V
 dGOsbkOYh2atK8ZD9amiohVZl3jGB0b4SsLDBIOTd8szLROyk4JDVXAB/BE0NDxOyc2O
 SpHg==
X-Forwarded-Encrypted: i=1;
 AL+hErHIu0+OSlH2wwfLIVf3TI0dNbkiQxXFBICssHXIHBnDgIE0vJcCLnFaMBXUNVY3gs8A+bODypQjZuw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG+ZkyaBdARO1FOXocBvohu/zMJvHD1EzCw9i/qCmfr85eg54oH
 0JE2IOyRumyR5Dr2L6ZKQ2L+a39gX21sN9tvbmtNeOwc6/MbFo31LakCukgo9+qzyFD7txVmE0X
 Di3jWBP0uRc6MK5p/NhcRJS1LzWmFkfo=
X-Gm-Gg: AZFdTZeuw7tOFLLGFsSgA2d1O0iGHe7N87cSnBivPhNWO2TwMwEdgR8CYpeBI/aukqV
 ajHkLstx2Zy3HjTEllaB2X/Dqax0Oy3PdeVQ18GQVw9EXYjDTTGsLHOUUxIPF3TJnr5wjiribMs
 zyrur7l0OoSnd7Mo4bPvohXm0tYseZ33md5f59XTT3WTfh1Bn2wbnluX+rXxjU7st54+TVHlztG
 yh9QiY9gS2SdlDzFEeyMlN+014Xhw1gYoaHSk65vRb6Lg5G0oeg/GFqOT123A07+zpDkcvdC656
 hSoMSwfRH8Z98SLEHGKLgNAG2I6Bjnqbp9jdJYvCKAd05RkmkPe/vPQhvAZlnOsDUVCZubmpBSl
 1hUr4liaKqJx2Wh0Uqk9lpG89JouRUIiXRoEpFTQdHLHWGfy7zVhKSbEFZ8hcqQnlZdaH8/iRNJ
 cIDwqZmwFie5m/sg==
X-Received: by 2002:a05:6512:2513:b0:5c5:c52c:de32 with SMTP id
 2adb3069b0e04-5c5c52cdf95mr3898061e87.7.1798463618537; Mon, 28 Dec 2026
 05:13:38 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 28 Dec 2026 05:13:37 -0800
From: Bingxian Yan <yanbingxian86@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 05:13:37 -0800
X-Gm-Features: Aa3M54pvqZ62FFveBRptqIDG_sf9f6mvNzbEzmZ902z68ij7v2fhxCbKE6rPuD4
Message-ID: <CAKoTxXPtHG3ch7qytx-D_fdKm=aZesh+-BL8qC7=YzGoUx-6VA@mail.gmail.com>
Subject: [PATCH] drm/xlnx: zynqmp_disp: use clipped plane coordinates
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Cc: Michal Simek <michal.simek@amd.com>, dri-devel@lists.freedesktop.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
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

zynqmp_disp_layer_update() computes the DMA dimensions from the raw CRTC
width and height and starts from the unclipped framebuffer address.
Plane clipping from drm_atomic_helper_check_plane_state() is stored in
state->dst and state->src, so a plane larger than the CRTC still fetches
the full requested rectangle.

Use the clipped destination dimensions and
drm_fb_dma_get_gem_clipped_addr() for the DMA descriptors.

Signed-off-by: Bingxian Yan <yanbingxian86@gmail.com>
---
 drivers/gpu/drm/xlnx/zynqmp_disp.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/xlnx/zynqmp_disp.c
b/drivers/gpu/drm/xlnx/zynqmp_disp.c
index 0753236b9546..70621e62fce5 100644
--- a/drivers/gpu/drm/xlnx/zynqmp_disp.c
+++ b/drivers/gpu/drm/xlnx/zynqmp_disp.c
@@ -1165,10 +1165,10 @@ int zynqmp_disp_layer_update(struct
zynqmp_disp_layer *layer,
 		unsigned int width;
 		unsigned int height;

-		width = drm_format_info_plane_width(info, state->crtc_w, i);
-		height = drm_format_info_plane_height(info, state->crtc_h, i);
+		width = drm_format_info_plane_width(info, drm_rect_width(&state->dst), i);
+		height = drm_format_info_plane_height(info, drm_rect_height(&state->dst), i);

-		dma_addr = drm_fb_dma_get_gem_addr(state->fb, state, i);
+		dma_addr = drm_fb_dma_get_gem_clipped_addr(state->fb, state, i);

 		dma->xt.numf = height;
 		dma->sgl.size = drm_format_info_min_pitch(info, i, width);
-- 
2.98.0
