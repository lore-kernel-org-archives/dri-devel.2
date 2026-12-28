Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BCAE606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 22:48:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WCV9HJaU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0707B10F391;
	Mon, 28 Dec 2026 22:48:25 +0000 (UTC)
Received: from mail-dy1-f227.google.com (mail-dy1-f227.google.com
 [74.125.82.227])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EB96C10F234
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 22:48:01 +0000 (UTC)
Received: by mail-dy1-f227.google.com with SMTP id
 5a478bee46e88-38adaf3b69aso6082499eec.0
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 14:48:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798498081; x=1799102881;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=kTGhsPQqmukmVgqzgZjlLxBtil3QPF5AX/CmVq1C0GQ=;
 b=QlKbwMe5YmcWD7HYmdeTicEK5jzLoVO3gceSCoL5jmN22KvfujSsdkT12pa2uApBKi
 P8K+ECoqCKp0dStaShp6UDPgSP4slHWITVtXjePBLgA+h7N4Df2FZt51gJ90ugOLAR5/
 tppEPDEXDcCvMNpw58dokD/42R2q75GuWQ282rH1cQ/cZU0ZKqTw/KUkXH3Bq56F6WLa
 W+0/hN3IIGJNNWvPD9A5AFEFRu/M0jKuOa0mak7yRFqnqdZaqTCWWQtrjvN0+i5PFoQg
 bituaUT2hkszU+HU+bIv4jX0ftvf9mk29dVHxrVeb1MuzK3KWOK+lRhsAxF0asW3hR4N
 qFeg==
X-Gm-Message-State: AB4q+uEdpQ3y3JOMG7vlSpkqTr3gpRNh2ObMdl9W0vfq/HmSpbVGvVkJ
 +FFTPKNFy3CT68rkmviACdn02Mr1PhNVflyfWJPOhUvhIZlRfg5cEQ55mvug7yWAfMRfEiyQl13
 +epiIcsVUlhvTnseqTSq9VwPdaxVBW/tVjq7LxppKbw9ODAKUnK1px7KoxZWD9MTLoh+Ued7Q+6
 8lkA/kBLXhDyJWkofqEMjxlyTWSy4V++GkpqyvV2INuO8uErtZFWxkKMgXqrRBx4wy/rr/VExbx
 zOX7Q5gPV3h14Tp3pru
X-Gm-Gg: AZFdTZfhJNg7m2JODTZEBWEa2jDngMn+mvewnPYWI4MjXr8Prf+9KIAwg0+zIVgSiME
 skBWBdS1vjAr/ZO1FVeF9bVTyw5no7IqsoxPLslbafpj62OYE/aSp9qY4VK8PJUyuhFll/Ft9B7
 Qq71kPQYaI82Z0JnbDBWdIg4dvJmSFa+GXJFHEdRgkgykFg0Lg8A3FftKBHPMRpGw9vP+moWvG0
 44q2ezLCENkYgkzp5AhrOLOVuZPoCyfXQF0FoLlJCsVXoEyJ0ZfO1WAHLVd5wlRuUxxXOcsK3PI
 J4ANB5d2GIc5EDMsOEamRLHZggR5uZEpfspZbAAmZod8xAKKW1h0p/uzEFUN/u2oqYV+nrGgZf2
 j1UN0BwZwqo5soFY1x1npgBFwXKVnP2vZ7u7Gyis7Tyam/s17Iztfo2cA+ARI5T6P3MUeFD9RHw
 mkzsC9/grgPuWNZ6KBDa9Grl23FEbgB9cZZACe1fOw
X-Received: by 2002:a05:693c:2d82:b0:38d:5ce7:e0a1 with SMTP id
 5a478bee46e88-38d5ce804cemr4392144eec.1.1798498080940; 
 Mon, 28 Dec 2026 14:48:00 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
 by smtp-relay.gmail.com with ESMTPS id
 5a478bee46e88-38a9a31a689sm1463289eec.11.2026.12.28.14.47.57
 for <dri-devel@lists.freedesktop.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Mon, 28 Dec 2026 14:48:00 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-5623d11e28aso18166721cf.1
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 14:47:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=broadcom.com; s=google; t=1798498076; x=1799102876;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kTGhsPQqmukmVgqzgZjlLxBtil3QPF5AX/CmVq1C0GQ=;
 b=WCV9HJaU0nin5JCELKS8/O+O6yK6CC718DsCsHmSC7OUNNmxcpr2JvrHbSNfQQrEE9
 Yoac/gkWMCiPYj58hvbDRY39tECj1idiMdbMjattAhx1r2hh+zv2jMQKSdxmjhLZQhQU
 rCgDtjboY8cca3/TMDzxZmwqSLK95DIrS1eGw=
X-Received: by 2002:ac8:6785:0:b0:560:56cf:4922 with SMTP id
 d75a77b69052e-5608f45da5dmr277021501cf.24.1798498076353; 
 Mon, 28 Dec 2026 14:47:56 -0800 (PST)
X-Received: by 2002:ac8:6785:0:b0:560:56cf:4922 with SMTP id
 d75a77b69052e-5608f45da5dmr277021261cf.24.1798498075904; 
 Mon, 28 Dec 2026 14:47:55 -0800 (PST)
Received: from vertex.localdomain
 (pool-173-49-113-140.phlapa.fios.verizon.net. [173.49.113.140])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5623f78a111sm23376981cf.14.2026.12.28.14.47.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 14:47:55 -0800 (PST)
From: Zack Rusin <zack.rusin@broadcom.com>
To: dri-devel@lists.freedesktop.org
Cc: bcm-kernel-feedback-list@broadcom.com, linux-kernel@vger.kernel.org,
 Martin Minkus <martin.minkus@gmail.com>,
 Zack Rusin <zack.rusin@broadcom.com>,
 Martin Minkus <martin.minkus@sonic.com>, stable@vger.kernel.org
Subject: [PATCH 1/3] drm/vmwgfx: Reset the device on probe if it is still
 configured
Date: Mon, 28 Dec 2026 17:47:45 -0500
Message-ID: <20261228224747.1196706-2-zack.rusin@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228224747.1196706-1-zack.rusin@broadcom.com>
References: <20261228224747.1196706-1-zack.rusin@broadcom.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kexec doesn't reset the SVGA device, so the next kernel's vmwgfx finds
it still using the previous kernel's object tables, in memory that the
new kernel now owns. Setting up new object tables can make the device
write cached resources back through the old ones, and unhiding the
display while the old screen target table is still defined makes it
reset that table, which overwrites a page of the new kernel's memory.

If the device is still configured at probe, write 0 to
SVGA_REG_CONFIG_DONE first, which makes it drop its object tables and
guest-backed objects.

Fixes: 3530bdc35e99 ("drm/vmwgfx: Add MOB management")
Reported-by: Martin Minkus <martin.minkus@sonic.com>
Closes: https://lore.kernel.org/r/20261222222511.3490860-1-martin.minkus@gmail.com
Cc: stable@vger.kernel.org
Signed-off-by: Zack Rusin <zack.rusin@broadcom.com>
---
 drivers/gpu/drm/vmwgfx/vmwgfx_drv.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c b/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c
index 0f101aedb49a..78fa6a59a24d 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c
@@ -995,6 +995,15 @@ static int vmw_driver_load(struct vmw_private *dev_priv, u32 pci_id)
 		goto out_err0;
 	}
 
+	/*
+	 * After a kexec the device can still use the previous kernel's object
+	 * tables, which are in memory that now belongs to this kernel. Clear
+	 * CONFIG_DONE before changing display visibility so the device drops
+	 * them.
+	 */
+	if (vmw_read(dev_priv, SVGA_REG_CONFIG_DONE))
+		vmw_write(dev_priv, SVGA_REG_CONFIG_DONE, 0);
+
 	dev_priv->tdev = ttm_object_device_init(&vmw_prime_dmabuf_ops);
 
 	if (unlikely(dev_priv->tdev == NULL)) {
-- 
2.53.0

