Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3F31606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 13:17:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NQgylE3d
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0162010EEAF;
	Mon, 28 Dec 2026 13:17:05 +0000 (UTC)
Received: from mail-lr2-f6.google.com (mail-lr2-f6.google.com [74.125.230.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5121C10EEAF
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 13:16:52 +0000 (UTC)
Received: by mail-lr2-f6.google.com with SMTP id
 38308e7fff4ca-3c2b628d437so32527111fa.0
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:16:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798463810; cv=none;
 d=google.com; s=arc-20260327;
 b=LwZIsC+qWzphMuHAa5yTf4as/kCW9UEsWay9KWUfSK9yKo8cblWr5/cNxf3ge0Rbq3
 96iNi7lBt/Ge6z+US2gVF8hrCmTH/klaTHGuBzUqXQbT5nawxVx5Pqn85iYyue7jlbyL
 NWrXhAMKWJr0Xq0tG0VNU3U+oxDY3XqvHfCuQzfwSjd9TGFiwjl1G5Qa2HIZCH1g485U
 CCuCePsW94B0hgsiiiNvP8Bj68qkhg1s0HijQSZZnivZZr8bTNfKkPFzsw1vpqWYTnS6
 kzSiOXnN2pooCid3ffoprbQEETp4MZ7+/GLGW7mUoMXi7a2zqDCohSMNHL+IqT3uUPOy
 GWXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
 bh=45ZeRiwcjhG70JYaNn7zdHKTmi+L/IsxCaeimdudZjk=;
 fh=wqEdyjC7/ostWGI1VkUiU+qSE/Q+m0L1qCdNPI+Nn4E=;
 b=ipRD/DT2CHfZg/OQ31UdSp7umaQRYUMmtiOG1pFgKtH5AmGaqSjYpBmMG8auM6tGVo
 HuutdEn5C/FS+5qGPDp+SXjzXtLN0GbCmSuOhyd7P25OFBkU4nXR6cFm7LnjWDFixvas
 WvllVU9Iyi+tFsZVrXF3jxcVEITifaMFrslHuxqhLijc6zHXQUF8RIeL77j1vJj51+bH
 5PcD7ifG5gq9660fx8wXFjBhJm3xSoCJzsTwbMUvZBjKEt5BlpS0nFrapEr7EhHC+wmL
 KQCLZd61I5wWU2AseRA4GPu5svwizgGK3YhbaMox6piMIJQ2YfA6YJqJY8wwX+hjpPUQ
 4yhg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798463810; x=1799068610; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:mime-version:from:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=45ZeRiwcjhG70JYaNn7zdHKTmi+L/IsxCaeimdudZjk=;
 b=NQgylE3d/xfzBlaoyAGLcWVQbY7r9Jz2mAYUJpweTgKWjN0HRTzvV4Qh4/piV/N3r3
 35H+37ezjoL9wSlhzcKz6M6XujEvX1NXQPNp9WIpI/awbHVywZcnFuadE/yoqRNEgazH
 k/JPo7bF4OeoDUGt3YParZ45+14DRrhyYQFGDqsj99NaedN/h+DI5ZOfZGYVdwFEOPvI
 +2WBq2ieHKBat8pYq/i0kO6RceClnxztLoBNNDf192SYU5mqIWEOOlbdJ+s4GFqbnOpo
 IpLRROG51VbitwzNzo72sQMk2paBF6FkBSRyRPq4iITm/IXEIMbAkY1WO0m4llNBPJBq
 YoIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798463810; x=1799068610;
 h=content-type:cc:to:subject:message-id:date:mime-version:from
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=45ZeRiwcjhG70JYaNn7zdHKTmi+L/IsxCaeimdudZjk=;
 b=gBaoC2laytKVKKZ/ZlPylVkctzwESZYKwK0hADkRseELLiZs57c/W90xoZbNQn14S8
 lBmvOw5nf1XL7Yo5g1l6qzU/TV9kIOtAAQn77cgvDNHCI3s3U3OAIEiQUkXYqODpnqPA
 kIIjjOuV9iYk3knwk7OROoRxz6UwxIPWQVlgPsYMPBWtjro4LGj80tBEwCN0nKGTEGEI
 StVSAN8iQItDj97J3ovxn9VzZIiuVD1ry0nr7D9yjD/K0m5beCFhGTz/QxdZUH5rYRtQ
 EAMgVw1/zA5Xzf/2/Quux7ZNJun7roIFos1tsvFsMGosJl3A974nUsrT4RQ1qXIvj/pp
 W+ZA==
X-Forwarded-Encrypted: i=1;
 AL+hErF9IMgxpMnkRfDNj1PKMLbj4fr4MdAhY8Tr1FpcWOxN2eRgXdrOUEaW9OZjLyfJhfnDa4bgaK93Yzw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uErceN5EGeuM6sftA+fmZM2iSCIU2spLW7zOWxrPYtpz3mDtaLs
 pwQwCvW7OwHOaTvIX90SkQMz5xVLrcdAXOtQV+gv7vxom3ujYxkjYd75CxuPvyAwAyGLy1CaMuq
 9r0C+uMaqboIkCVhFdpiG78wUfw1Nz2ZinaSOrQ+kuaXM6Bc=
X-Gm-Gg: AZFdTZeGshKPSQEgwQYLjJ8HQeD0CNzAaH7lnguSOnkPYD9heg6S/hQQraBwbeeQWpR
 PQJ1Jjv2t28K815s393A3BbvVuTumwUSwyxAwcRIkn4q3OK2HZVC2Au1E0Awj5iW3XDDJf8iaxT
 lRtA+hVW+9gPWXt5cOrFLoq4tdhlowXmoWglMngptQSzDVkapm9lXLIVeJznpIN8Kqp8gB3HauZ
 qRy8t0ixWKSpukSMMw+De+uYK2tRPC9Q6MB5+s59K0koLy1HMsnfwZYRoC8jAxWhWA5SRnM6L9M
 vCSC7ipgUgho4O0FmjUngf42r3ySibU8n/RUrCCfz3dwAMX8Xop7QWQSGXsJsOfzS37Qg0Ynboh
 5QWEqrASmN25yf85nCHFL8fjB/kb7nXPKjo4qcBq7TDPP1TiHfx5sJKALixSZwdqE2QNIl95wlH
 ppD/G9MEVDZHmx
X-Received: by 2002:a05:651c:1508:b0:3c5:2a2a:125b with SMTP id
 38308e7fff4ca-3c52a2a1bfcmr28890441fa.13.1798463810332; Mon, 28 Dec 2026
 05:16:50 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 28 Dec 2026 05:16:47 -0800
From: Bingxian Yan <yanbingxian86@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 05:16:47 -0800
X-Gm-Features: Aa3M54oZs3vumAQpoecCVDtZSLFnA3dTqtJXBOWU0LwSCrg6Ja-VFkK4LvzD3tY
Message-ID: <CAKoTxXMPe0trm=0esM5dgoZ+F1vG6+7tbeejX7zk7bQfbygTdw@mail.gmail.com>
Subject: [PATCH] drm/radeon: use TTM helper for dumb map offset
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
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

radeon_mode_dumb_mmap() duplicates drm_gem_ttm_dumb_map_offset() for the
dumb_map_offset callback.  Use the TTM helper and include
drm_gem_ttm_helper.h.

Keep radeon_mode_dumb_mmap() for the GEM mmap ioctl, where userptr
mappings are still rejected.

Signed-off-by: Bingxian Yan <yanbingxian86@gmail.com>
---
 drivers/gpu/drm/radeon/radeon_drv.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/radeon/radeon_drv.c
b/drivers/gpu/drm/radeon/radeon_drv.c
index ad5dc88fd9bb..bc310b225054 100644
--- a/drivers/gpu/drm/radeon/radeon_drv.c
+++ b/drivers/gpu/drm/radeon/radeon_drv.c
@@ -42,6 +42,7 @@
 #include <drm/drm_file.h>
 #include <drm/drm_fourcc.h>
 #include <drm/drm_gem.h>
+#include <drm/drm_gem_ttm_helper.h>
 #include <drm/drm_ioctl.h>
 #include <drm/drm_probe_helper.h>
 #include <drm/drm_vblank.h>
@@ -1300,7 +1301,7 @@ static const struct drm_driver kms_driver = {
 	.ioctls = radeon_ioctls_kms,
 	.num_ioctls = ARRAY_SIZE(radeon_ioctls_kms),
 	.dumb_create = radeon_mode_dumb_create,
-	.dumb_map_offset = radeon_mode_dumb_mmap,
+	.dumb_map_offset = drm_gem_ttm_dumb_map_offset,
 	.fops = &radeon_driver_kms_fops,

 	.gem_prime_import_sg_table = radeon_gem_prime_import_sg_table,
-- 
2.98.0
