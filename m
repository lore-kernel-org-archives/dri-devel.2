Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16480606A685
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 15:00:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CfJuO6kD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7530710E38E;
	Thu, 31 Dec 2026 15:00:06 +0000 (UTC)
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com
 [209.85.128.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9674510E3D2
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 14:59:39 +0000 (UTC)
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bc2a925194so64816615e9.3
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 06:59:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798729178; x=1799333978; darn=lists.freedesktop.org;
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=kpmpkcYgTbigY3gGwsMgGQhcTQFKSAeR/jhOHdU4M8o=;
 b=CfJuO6kDpKtdrTiRBcctqSMrIEkiNtl8G7u5lB85Q0STXAHnINbMQBS+gxDXPkvBSK
 mQ0/nKzdF4GgGW0+wUVekq/A9rt7DQNDI94RfIMsvWuyIgO2nSNLkk9mn+4NgR4a2HDh
 NOtnMX+9DJEa009+HRnI72srfkv1LATwehJaU6CVy41w7xEWZyQPj/M6CIuNX+kwI4h7
 vsuIWKNGS6dkk/TFGwbaqcd/k4hiOmhI9l3U6jxxF7bctKaf+4R9AXmuNPo9ErlGbX4X
 uLPx33pn7aRcDHgDnUQkTAyj9I836czUW8UELPjg4fqtQU5doNxibLJ3O4b1RnJH7UpO
 G+kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798729178; x=1799333978;
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kpmpkcYgTbigY3gGwsMgGQhcTQFKSAeR/jhOHdU4M8o=;
 b=N4qGS0FDjkPDPdVmbMga+urqmg03qYnnulT+yAWw2VYdm+KV1Zus/7duIv1yku4xB+
 /qELpc7zlyMIK3eGl9yQItjkAapIjM6J3VBNS+dYc4MDc7/eHyOHoIWAxLsKmWfzr082
 ZsUwVAu49uMto+nhFnqUelbr4dqeRCDKVnkCKpztEQfuFzj5yGe2YlBCKv1IbzcgfAFq
 xe/jqH2nMJhC9hTqgf+KPVZh30dBFggz581JnwMRQOgKM6m474J3qGyqfyjHYR+vt6af
 huY//sRS4PM3z5nTXvicPC1ljo8rNomRVW1mh2lJE39fOpHSzBXxQslfGhbuLIxCkqs8
 M+AQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGXKt/jUapCklSW+ePdzJh03FE/KNTbUeUYWvrjQRnPMYb5ABcvKaZcou7JjhV08C+rcnN6IgRziqE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH60OfMdtoX0xiJp4DBmMiwVUl8ni/jMnX2oHr8x78RXiQLssUp
 Ep8IF62BUiRBpWBd7JZ66MI/hboK7DwpOhxD0D5fm4dspQBVutp7agM=
X-Gm-Gg: AZFdTZe1zpmsBwUBHZEgoJ4WuC6Sqz5mrycaTVquD7agXy9ku8DqApdUvo8UfSamS3b
 CYho3SfM5MHxdzdRRoSfZ4zTV79BVLURDpp72p1kQcpLSC6D42RKJp7dfJ47I5QFMgIh6A8NEWn
 vLQy4y7YLkWrZGHIOiw/7gMPxxVAMNsVjmVTfogxpSRFxzTpNNkqw8at0g4VdZ3aAJtNf/lQFuB
 esnndFYXtLktzTZnhUESExrUnVhjhfj4DnSM1QIeJ6PlLq8gw6pdVt4E+tsA+rtZ+Nsc0OdWtVN
 acMGeUU55FF+b4w1DeP2YYr4UtRk0SXAMUneMGFKHiCqMWbUmq18vW4jxnzPQIPSKOMybgfQoYy
 3mMm+ogylpcMyA7oO73wpaXz9DovRpXhsl8sDOWwDHGV7aSqs464VSWqpeSIUtl5HwRbalgKFkf
 8l3C+M8nPmRjz0tnGccg0YpbVT/WN/xQ/22fNr2YqYcc9GIh7oRQSHKJiZPP2O4GzzXFAii0E9Q
 iB6ge4FQ0xoNMrXIFNySY1078zhCYJ+ZhxCUkFppMKV053TjiW+S9Cobpc8U1mWIL1n88iDDd+Y
 djOdXIJgS8sHKH+gJTnvHt73TrHovKnIluceUB/z4gh22uRO9lYiZdJuOtqhdryCpHn34ONDdoS
 yjlRzUAktBiy73i6e5Co6bgFCpBLIIvQYo/R69iK4wrKD6SZTXjXh9AYLvCPS57Ua
X-Received: by 2002:a05:600c:6387:b0:4bd:ca55:718c with SMTP id
 5b1f17b1804b1-4bdcf8b637bmr437816835e9.25.1798729177897; 
 Thu, 31 Dec 2026 06:59:37 -0800 (PST)
Received: from osgroupL.lan ([148.252.145.90])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f14e68a5c3sm46573118f8f.3.2026.12.31.06.59.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 06:59:37 -0800 (PST)
Date: Thu, 31 Dec 2026 14:59:35 +0000
From: Jules Irenge <jbi.octave@gmail.com>
To: zhengxingda@iscas.ac.cn
Cc: maarten.lankhorst@linux.intel.com, mripard@kernel.org,
 tzimmermann@suse.de, simona@ffwll.ch, dri-devel@lists.freedesktop.org
Subject: [PATCH] drm:versilicon: Replace ERR_PT PTR_ERR with ERR_CAST
Message-ID: <azZt1wTzxGPDNsJA@osgroupL.lan>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Coccinelle reports a warning

WARNING: ERR_CAST can be used with primary

To fix this, ERR_PTR(PTR_ERR()) is replaced by ERR_CAST

Signed-off-by: Jules Irenge <jbi.octave@gmail.com>
---
 drivers/gpu/drm/verisilicon/vs_crtc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/verisilicon/vs_crtc.c b/drivers/gpu/drm/verisilicon/vs_crtc.c
index c24c1588cbe6..3220fd77423c 100644
--- a/drivers/gpu/drm/verisilicon/vs_crtc.c
+++ b/drivers/gpu/drm/verisilicon/vs_crtc.c
@@ -172,7 +172,7 @@ struct vs_crtc *vs_crtc_init(struct drm_device *drm_dev, struct vs_dc *dc,
 	primary = vs_primary_plane_init(drm_dev, dc);
 	if (IS_ERR(primary)) {
 		drm_err(drm_dev, "Couldn't create the primary plane\n");
-		return ERR_PTR(PTR_ERR(primary));
+		return ERR_CAST(primary);
 	}
 
 	/* Create our cursor plane */
-- 
2.56.1

