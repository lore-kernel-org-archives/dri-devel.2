Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04F53606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 12:36:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=shM5YryQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6A0EC10E1FD;
	Mon, 28 Dec 2026 12:36:34 +0000 (UTC)
Received: from mail-lr2-f11.google.com (mail-lr2-f11.google.com
 [74.125.230.75])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1FDC610E339
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 12:36:28 +0000 (UTC)
Received: by mail-lr2-f11.google.com with SMTP id
 38308e7fff4ca-3bd32b6aee5so37060891fa.1
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 04:36:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798461386; cv=none;
 d=google.com; s=arc-20260327;
 b=bL5x0d5S3mwFF9AvKSJRKGEEpvL8kHc9iCUOHQRr9MNGwJrG7f8p8YZyx6fi3n8lvq
 rdC/D0X2HV93XgF/E/aAnOIj6MZEU0cGPu4yT0rP34j9WbOH64R7nTiYIQ8IGhyw8smp
 1P0tB2GVXvLWko50s6WI3Y9VeU/2dRE1+6p4g3+hIi9y3nmgFkUp8Lm/pB1TxqWnd/Qn
 Q30MQoaqbTffayvouZPnd6R6v3mdjZql61VOiDpDXHuBqwElR/H5q8hzvrEQUPDUdRwO
 urPqm374xXzDcti1tvUAKcU9+WfPMucW3BdUJUJLToa9Ue92XNz0oPA5LU1WfSgVs62C
 H9og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
 bh=NzaWvFtW6N5/8Hq2VQnFPlkpjGX62K8Fq35/jjGFapc=;
 fh=Yke8PsTJww0oGCwTfhtypefL8I5IBh/3bXslIAYNzg8=;
 b=kmxMdVsTzAcPfCHZ0C7CORX7sRjRT/LLQV1O4oVGeyzKR3W6PGiHfr1gLgrUJJDsOl
 bE3k2XV5R0j/eMF91RxD4MmMH6SBcTNXieuCKKLtEpvTpzFdYEUV/GFynaS7gKCluxEi
 +3I9f81+T9XHquekdhLl+5Y3gzUqW9glg6y6g6nd0V+l/MhpqUaZPRP/Xz3jTFudEW6D
 rkvedXgOQF4s3pqYYp26bUFxE41ee+1UDHzt63stMCsVai8INYG6x4YBt7TM1hglXBCP
 HhBUe06b9R37+2fKaK1IXLomf6YIKkbZJ8HWS62Zux91IhUYinaUasyteSbFrDvdyVcW
 G/Sg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798461386; x=1799066186; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:mime-version:from:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=NzaWvFtW6N5/8Hq2VQnFPlkpjGX62K8Fq35/jjGFapc=;
 b=shM5YryQKN5HeTTOi83Bi94DCyy6L/unSaw+c+utEEs1KsYmGDnv8NxImv7aMkgWKs
 5+Vl1/wfUD9/P95j5l6VEg52wjxrOy48irz1BgEuam/jIO/QZEtfucFpt6XemHo32qMt
 +6ZYtNEiKNSUKGzSSQXfwfF8NnEhn13Qr4R+dscUwtbs5vQpXXjxyhqfe8WeUIxiUXV5
 7IGKZJ5o3gKE4etXRGPg+KoBTPGDuOdohMzEOIe1Nap5KYRCSp+NV9Komi3e3k/CZ0gM
 u3d+p8nIm3eZPjfmPI7GcKoB+6+tEcOvfUjs/NUQpo6x/HzuFZhIlGuNbyZJRv7fmxHJ
 bMCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798461386; x=1799066186;
 h=content-type:cc:to:subject:message-id:date:mime-version:from
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=NzaWvFtW6N5/8Hq2VQnFPlkpjGX62K8Fq35/jjGFapc=;
 b=rXZ708ffs8fMI1D+pd+RZRTSujUORZ6JNmt+7pG/hW0Ak9K/xwuSVj5E6qLLUxNaS4
 wOun5KJywbgUTJLXAwkm2csTaACgV4XxjgbwvuIFHt1Ew0haTpEGAvZYIfg2VI9gEhMz
 5foOqReJS+US7PGQiPZFGb5V2zEMPujKzh7MfO9RvJAN/p/ZElg9TKCF6fG8Nzin8WTL
 9fM4sdJ5+zvK2CJJLh6poH/vYA810PfWu0RtqcwT4xVFxErmWo4D7hdTOxcXDiMxTnyQ
 zmluQZSSTvFIC37gfg1E29ENkvuctPHo7b3LynpkL86k6qBsb//BI3uOlOOA/8SeZ5X+
 lwxQ==
X-Gm-Message-State: AB4q+uHU/M5gRtgHm1ZesI11bmzdbaVCwuUjLNk6vbFe8W5kbTZE31d5
 SObCMFLGgFU5OgtCHcY95NDQ0NLT6NexDM+QlnTYmrylzYY0UPsmNGNvOwlkFGYiyXZ+JGyMMyH
 XbONoIUxoKTNzspCbTFYHSpmDaHhAwx0=
X-Gm-Gg: AZFdTZdA8P4fP//9aGZhhslZxa/xbu7XfdsLb8iRLdNejMG3t9E2Kkth0Q4F0R64bPs
 Hd6Am/Un4CpAI0N7dkyPgQlvgAtda6GvUV/xlXQXWVS++iTgVJj4AOvfg7k7euGP4y79c3/H2Zp
 3G8AKD/f9ZYQvtEs5vvHgeIUeKsS5BowxPSZxRc7ZjiO/UzCvR2mZ68kspR/+mB8SK/Q0xafQOP
 mh/WA1r48O4YNICklQXjBSZQWSo7nSbl1rriC9S8ogFSpPrYv/Xqr4RLA80yrPvYPXo+sFjjAyN
 3qdRVSZng707ykTyVz2x5kaPkZFC/l9BA92TPjDWKZP0pSd9UFOBK6i21FH+iJKZCIDDKcNF902
 Z/mC/40Jkz9Pu1OhgsitXEUnWbglv1i1CCC4SB4fDFjPLEq3uw12kyGSM/X8p1tQCi+TzFRXMCI
 yyVnnToZQAl3ECMQ==
X-Received: by 2002:a05:6512:1387:b0:5c3:17b2:e3a2 with SMTP id
 2adb3069b0e04-5c5a3d09715mr4347349e87.29.1798461385779; Mon, 28 Dec 2026
 04:36:25 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 28 Dec 2026 04:36:25 -0800
From: Bingxian Yan <yanbingxian86@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 04:36:25 -0800
X-Gm-Features: Aa3M54otuTMoj5HJyEH75IXuCUsrEoKzJiLWglf1tKRQqsQKbwabfa1rPz1ZTKg
Message-ID: <CAKoTxXNSm6+SwgwocqY_sjKvHz_ygx2M0gaGtz=pOgX6Dw3uDw@mail.gmail.com>
Subject: [PATCH] drm/hdlcd: use clipped framebuffer address
To: Liviu Dudau <liviu.dudau@arm.com>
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

drm_atomic_helper_check_plane_state() clips a plane that extends past the
CRTC edge and stores the visible rectangle in state->src and state->dst.
The driver uses the clipped destination height for the line count, but
still computes the framebuffer base address from the unclipped source
coordinates, so scanout starts at the wrong pixels when the plane is
clipped.

Use drm_fb_dma_get_gem_clipped_addr() for the scanout address.

Signed-off-by: Bingxian Yan <yanbingxian86@gmail.com>
---
 drivers/gpu/drm/arm/hdlcd_crtc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/arm/hdlcd_crtc.c b/drivers/gpu/drm/arm/hdlcd_crtc.c
index f288a9c7775d..dc380d00e40a 100644
--- a/drivers/gpu/drm/arm/hdlcd_crtc.c
+++ b/drivers/gpu/drm/arm/hdlcd_crtc.c
@@ -280,7 +280,7 @@ static void hdlcd_plane_atomic_update(struct
drm_plane *plane,
 		return;

 	dest_h = drm_rect_height(&new_plane_state->dst);
-	scanout_start = drm_fb_dma_get_gem_addr(fb, new_plane_state, 0);
+	scanout_start = drm_fb_dma_get_gem_clipped_addr(fb, new_plane_state, 0);

 	hdlcd = drm_to_hdlcd_priv(plane->dev);
 	hdlcd_write(hdlcd, HDLCD_REG_FB_LINE_LENGTH, fb->pitches[0]);
-- 
2.98.0
