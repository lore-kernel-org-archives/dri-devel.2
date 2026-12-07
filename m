Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFB81606A339
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 15:31:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YdiWZpqm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2DB7C10EABC;
	Mon,  7 Dec 2026 15:31:22 +0000 (UTC)
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com
 [209.85.210.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ECDC910EEBE
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 15:31:15 +0000 (UTC)
Received: by mail-pf1-f170.google.com with SMTP id
 d2e1a72fcca58-8e32ddf6faaso314457b3a.1
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 07:31:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796657475; x=1797262275; darn=lists.freedesktop.org;
 h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=g9cwQDtQIK1niOV0D2viWyVByRbnMXS/KZhDbqaUCnA=;
 b=YdiWZpqmsxix6XLIdC3M9TT//G+auQjzF+/CQdeNx1PwqJBeldER6lRgqIlNv6CTmD
 JLFMdW9eJRqmMERRLiWdiryEWDfQANsMA6EFAg3ZNokH4MxjRpLmm03w1uZNyKBqSFYZ
 Mv1JdxQUmik6SpG4CI8f5RUvJrRIV6J21n316N8Us46gIuI9hVkrxb+lW2zNSQg7JY8i
 Vto1vIa/SbFphYEmy8FuPOT8+IryBtKThlOBMcpSdF6Njg/J/1gH21jl26lzt5WL7N14
 NJoTy6rJbmNVBs3BGdeAFlNUDlXjtgWNV9HdMUBAAEPCaAcRbunAAuiw4lUdcNb74UVG
 9FTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796657475; x=1797262275;
 h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=g9cwQDtQIK1niOV0D2viWyVByRbnMXS/KZhDbqaUCnA=;
 b=jbqcH0hzisqCxzcxuqgTTHcivc0t38pi+l+EKMXtFwMeFZdwvfIMkppxjIIMrrWyWK
 fAon693UPg76iLKmLK8NiLp9kgRFDuIA2vVPa93NoTRS3GWXaxf+qaWDwfKxibZ7Sz4u
 Sbcbj6v/aQ/vneTRKcPwO61YMlstkg8cfrtx2LUsZeqA72iq+9tpCoXg5S5VImXQ+IHG
 U+trRtkn/FWDHKzZFN8NuB/bALM35tR0vRKCYIGNqLVNNPmiCPrR8M2t4qq2GqRGmz43
 X8iAD2Hh5dQNUz0hvkRNfHUWFzFGK8xepWQACJgdo9KcfQeMDiFuA710Z9bs8Lf8BrjJ
 UoAg==
X-Gm-Message-State: APuU4Z+4UzXn4alQDDxDP5uQGn3xjYUhy/e3TFALbamx7IBNhBB6uoFP
 pK4V+JPeMszDm2YiHbSex2H9TNFbmKMq8fvz55HD526QhOxXRMXsNrje
X-Gm-Gg: AZFdTZfKwhSpljd62NXZ81Pcsm1sWPjUPw26FX2nC33klp6/x05XFL4YfDCmOJ4b2BX
 dEi7fwhDORReCNw3gQ9h8Mz/6hwS/0Z10SvRaP+kMRDMBqhhjACOJ7V79/i64CtzgBlNd1anL3u
 eD//ZtpvLNG3g1BTpjWGBANTbAo5XvCRwaRMX696MSGlOzM3mZzqoVAEjXhtf+PpjqCnzVqlW8p
 ZnZwSXfVAf+Axp+85RHb9nVm1jjcUNCWlINWWGnO/vxCsoBDqLVY2IK2IRi9vGy6M0jDYXYCpws
 hECVyAqTu1EUj1ttFFzwCpzd9oXvXQYzAK9VwsGN/oGKVHVkkIowf0eQnGVFU71zQNrG1VmRBWx
 a3epcvxxHMnv3J6nR4aX4zDVnTdBU+By5KW26ACHD1D6TNqii/NLZYtOT9Xg/vtR9J+GCvOFgWO
 x9kje5TOpsJMMlt1xA2lkYp5O+WEZk8v5B0pgLAA18fV2lNeW277/S2ICqWYwYyWOc5G/WW05Jw
 /IAM/4dNa7TxFO1jReAcR0pZQlz7HYCA4r300jVozaHPo5XRoN1kd3q+N+kdWVanmdl0JiYovRj
 P/rNLuWB/wc/Hb5W1zWpoW/XxiaGjML1yb7xK5w7
X-Received: by 2002:aa7:88ce:0:b0:8e0:ff80:915c with SMTP id
 d2e1a72fcca58-8e0ff8097b3mr3493852b3a.50.1796657475305; 
 Mon, 07 Dec 2026 07:31:15 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8de134963easm6110111b3a.48.2026.12.07.07.31.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 07:31:14 -0800 (PST)
Subject: [PATCH] drm/tiny: sharp-memory: Handle errors from the optional
 enable GPIO
From: Alex Guo <alexguo1023@gmail.com>
To: Alex Lanzano <lanzano.alex@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 15:31:07 +0000
Message-ID: <179665746714.1180766.273992870611362194@gmail.com>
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

sharp_memory_probe() gets the optional "enable" GPIO with
devm_gpiod_get_optional() and only tests the result for NULL. That
function returns NULL only when the GPIO is absent; other failures, such
as -EPROBE_DEFER when the GPIO controller has not probed yet, or -EBUSY
when the line is already claimed, come back as an ERR_PTR.

In that case probe carries on and succeeds with an error pointer stored
in smd->enable_gpio. The pointer passes the truthiness checks in
sharp_memory_crtc_enable() and sharp_memory_crtc_disable(), and
gpiod_set_value() then rejects it, so the panel enable line is never
driven and the display can stay off. The probe is also never deferred.

Check the result with IS_ERR() and return the error with dev_err_probe(),
as the other tiny DRM drivers do for their optional GPIOs (for example
ili9341).

Fixes: b8f9f21716fe ("drm/tiny: Add driver for Sharp Memory LCD")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

Similar fixes:
  46120745bb4e drm/tiny: sharp-memory: fix pointer error dereference
    (same driver, same kind of missing ERR_PTR check in probe)
  ili9341.c:257/261, ili9163.c, mi0283qt.c, panel-mipi-dbi.c check IS_ERR right
  after devm_gpiod_get_optional() and use dev_err_probe().

 drivers/gpu/drm/tiny/sharp-memory.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/tiny/sharp-memory.c b/drivers/gpu/drm/tiny/sharp-memory.c
index 434e73bd25a5..fea8c4cc735b 100644
--- a/drivers/gpu/drm/tiny/sharp-memory.c
+++ b/drivers/gpu/drm/tiny/sharp-memory.c
@@ -552,6 +552,9 @@ static int sharp_memory_probe(struct spi_device *spi)
 		return dev_err_probe(dev, ret, "Failed to initialize drm config\n");
 
 	smd->enable_gpio = devm_gpiod_get_optional(dev, "enable", GPIOD_OUT_HIGH);
+	if (IS_ERR(smd->enable_gpio))
+		return dev_err_probe(dev, PTR_ERR(smd->enable_gpio),
+				     "Failed to get GPIO 'enable'\n");
 	if (!smd->enable_gpio)
 		dev_warn(dev, "Enable gpio not defined\n");
 
-- 
2.43.0

