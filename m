Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 857CE606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:34:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TmU4oE22
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B533A10E2CB;
	Tue, 22 Dec 2026 08:34:47 +0000 (UTC)
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com
 [209.85.208.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6A2DE10E421
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 23:51:53 +0000 (UTC)
Received: by mail-ed1-f46.google.com with SMTP id
 4fb4d7f45d1cf-6d0388e5a53so288295a12.3
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 15:51:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797897112; cv=none;
 d=google.com; s=arc-20260327;
 b=EqP+DB6xqc/yeR6W28ZbTSSTa51I5/DUv26ggjYfacq+AOUB7cKBvoD4BF1BvHS1w9
 fqg65ybjwWLXjcTXLcSUzF4Z62Lmr/XjU5ruqsWeW8frMqUsP2HEyRs1M2Ehj0rsSr54
 oeIc4fp9cnwq0X/pSLfc+ZsHbogPGfJdwr4RHZSvIpMDpZyxuTA6suXzmXjBDVAHTonf
 P+C4QMf++/kkyA+gFlGdpXauv+jpEb86Iy/0m/iIommzndBKwE//cWt3zgI63heWJwJp
 sNHgkyMm8IyW7JhbA8iFmlJEmRIIuYScOY5EVtQe+HqiMovSDZ01CzvKeWcEGfy2miTv
 O9Dw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=5XsORFJiKx71rT0VFC0ReQm2AbXmaLc2WG7giI/zvqQ=;
 fh=z09CUlJKKDekJ8G1BJ36lynoocBRBHbb7sFldR7koIc=;
 b=KBQRqK4VIpaJfldZLD9I16uv1WPutWEgTj/mI6w9IcZXShR+YuaYrw+efyx15N6bQD
 Xwea/hj29WQktwu2UIN/ifMWsI1jz/wkn+2yeBLN9Tld+nOUYxP4bOm+7DfdAU21wRod
 uXa5jTZXNbmR7M96/HOk9qzcAV4bajX5tByGBxHJYbZr+2QF863KR+3F6hrivaCNrq8W
 H4bNbsF7FtA37APZU+yrn1pa3Z9KJICBMCbzKBEUhNuo7u5XBDZCndVBoyP2P6zeQx53
 cCswcw4esoaFVJGamBK/MwKxB0FuWrSi4e/3ZTh5qfsnTe/iKdntrzutGo4u6Vr7TwUs
 7Vtg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797897112; x=1798501912; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=5XsORFJiKx71rT0VFC0ReQm2AbXmaLc2WG7giI/zvqQ=;
 b=TmU4oE22GqTsB4FJOfeKMrp6Xr2XiMJDlFmEim7Xcv77wbdTjM05lsr+f2fMhqkYdD
 xMhmQrAgCkAK10fIjFd43pvSU2Wc58dLhacd35Op8ta0xfs39EngOAjrLM9uSbsZrmOE
 171FP/jcwVQzXGssOxcdNZskmt7zYsr62B1a4L+HivHtqXYWyULjHRDLO5qUxR4HRxJN
 z+CHWbMBggdyUKpBryIsRiYMPLkVht1Js7VwIH4BmG7yrETUYt/T7b4NOur0xSztYuew
 YK8a3XAU6kq2QE/oztR5FOxYsukQ/gXU+O/8/vibNLDxwEfd4+1pdZ+fglBm3cc8/RWv
 hN2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797897112; x=1798501912;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=5XsORFJiKx71rT0VFC0ReQm2AbXmaLc2WG7giI/zvqQ=;
 b=pJdhI/c221i1wJVi/yFw5smKScQz3f6qw0bgPw+2f/xmKsS2mnYf7Me+lKh75a884p
 qV5JuG886L2v+qCCp+WlFkcgDGAwOthD4gJTFbKkNSuQZHN/1Pf5Sp4+5evvF5rLm+/t
 XwXbw7hwbKAsS5h2U6NcFJ5yVQK7J70Qct3ilK6/Vo5XjQZbrAHNHlatqAPBqs9yqZ0y
 r+/ry3QCy5dr4KRdgbIBZqVdWu1onrVPBapRufPsx2K5xiUUj8ypzRbT40sW4fEwSOEG
 r6djrVtY6aTUVLJ2P6nLbhvPa3tJUbdXiBxa/M/lmiXpmMTYfFIHi0HUKrRrYZlxkKmH
 pCFg==
X-Gm-Message-State: AB4q+uEVRhXFUMkDfxsbSO72nNMVoHnMmUFHZOimdA4naBNkUWmq8O5k
 eOgaRyhYYq4WS9LWZEDk6wPifGuKjAT4TGbM8RpY0mdh2NwzSeeNk78QWTz6Xc4uDNQmKd54JAY
 o7/i3C978CGwfZa53q4ElceyjNGpf9qb2kQ==
X-Gm-Gg: AZFdTZe6HadCe+jcp3fxl8XzJa/zm+efDFNWVR/dG/pjwJV4W/rBc3JLnzRX1TO9+1S
 MFNPCCssqcMemfsxQgDFmmDEensVrepAIycAvOqFCpnlnZCxFlrIXg3C1u3beonczLblDPXQbtj
 eFSBLSsEJ/wRO/CIyCyiYjNhyYRRTETDsXVCw1YjN8/Kmm2lnHlbmnGSUUV6EILTUSb8mKbhBOX
 6VkOBnTqBxstoqIgX7k0hYbUVZmWyMGwHBbu31/4w+nMyL5WwMLDCgh5L5fLSAk4jMac7TUWe6t
 vJfsdO8fanCHqtRnNOKRXmefHlWXAe/5++NHUiSC9WLC9B4tG7zqFxprJ0NqLh7IahvAaNrmFaV
 POSXX8wqUIkUKi07k135dLHfJqpvR+O20kALJ2JIkMltxfoDzYYbzWgK+32g=
X-Received: by 2002:a05:6402:4505:b0:6d1:ab32:a59 with SMTP id
 4fb4d7f45d1cf-6d2ff8cc72dmr103608a12.30.1797897111443; Mon, 21 Dec 2026
 15:51:51 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST; 
 Mon, 21 Dec 2026 15:51:51 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: john3909@gmail.com
Date: Mon, 21 Dec 2026 15:51:51 -0800
X-Gm-Features: Aa3M54qaO1-A3HXexA9PJkdIjySFdQhmlmP77sIuL8BtPxB7Z_sPrAVrjpU78EA
Message-ID: <CAG_2M5-R1a1eMrcOTwpKyXDq4a5ohf+EFEnAvgzJ=zN8pQdpaA@mail.gmail.com>
Subject: [RFC PATCH 01/13] drm/nouveau/gr: preserve GK107 global context
 buffers during suspend
To: nouveau@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, lyude.paul@maintainer.cc, dakr@kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Tue, 22 Dec 2026 08:34:16 +0000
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Existing graphics contexts retain mappings for the page pool, bundle
and attribute buffers across system suspend. Allocate these shared
buffers with the preserved instance-memory target on GK107 (chipset
0xe7).

Signed-off-by: John Syne <john3909@gmail.com>
---
 drivers/gpu/drm/nouveau/nvkm/engine/gr/gf100.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/gr/gf100.c
b/drivers/gpu/drm/nouveau/nvkm/engine/gr/gf100.c
index c2a9dd9..24ab422 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/gr/gf100.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/gr/gf100.c
@@ -1994,6 +1994,9 @@ gf100_gr_oneinit(struct nvkm_gr *base)
 	struct nvkm_device *device = subdev->device;
 	struct nvkm_intr *intr = &device->mc->intr;
 	enum nvkm_intr_type intr_type = NVKM_INTR_SUBDEV;
+	/* Preserve scratch buffers across suspension on GK107. */
+	const enum nvkm_memory_target ctx_target = device->chipset == 0xe7 ?
+		NVKM_MEM_TARGET_INST : NVKM_MEM_TARGET_INST_SR_LOST;
 	int ret, i, j;

 	if (gr->func->oneinit_intr)
@@ -2033,17 +2036,17 @@ gf100_gr_oneinit(struct nvkm_gr *base)
 	}

 	/* Allocate global context buffers. */
-	ret = nvkm_memory_new(device, NVKM_MEM_TARGET_INST_SR_LOST,
+	ret = nvkm_memory_new(device, ctx_target,
 			      gr->func->grctx->pagepool_size, 0x100, false, &gr->pagepool);
 	if (ret)
 		return ret;

-	ret = nvkm_memory_new(device, NVKM_MEM_TARGET_INST_SR_LOST,
gr->func->grctx->bundle_size,
+	ret = nvkm_memory_new(device, ctx_target, gr->func->grctx->bundle_size,
 			      0x100, false, &gr->bundle_cb);
 	if (ret)
 		return ret;

-	ret = nvkm_memory_new(device, NVKM_MEM_TARGET_INST_SR_LOST,
+	ret = nvkm_memory_new(device, ctx_target,
 			      gr->func->grctx->attrib_cb_size(gr), 0x1000, false, &gr->attrib_cb);
 	if (ret)
 		return ret;
-- 
2.55.0
