Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23103606A688
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 20:47:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DAH91FGy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7FC8A10EEDB;
	Wed, 16 Dec 2026 20:47:37 +0000 (UTC)
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com
 [209.85.214.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1A33D10EEDB
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 20:47:31 +0000 (UTC)
Received: by mail-pl1-f175.google.com with SMTP id
 d9443c01a7336-2f4f5bf835dso253855ad.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 12:47:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797454050; x=1798058850; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=RveetzB49nLEqV3EJD+MysLS5oTjvP0wVU3vhK8KVE4=;
 b=DAH91FGyOk6+zZwqUkbF2HbFNMreeVP30elYa0+aZev4gIf5f/JI32qA5czEOFfY14
 hGSX6lBQ2xjg9IUqTzXSYQB5kDqy+BIrBP+cPK5IJhgJiO/tEVKdAVKBjaeIhKI4fmqz
 ZpjUysw1e1SsCpdAB2JuoNNr9DIXHfXb8QtFBoe9A3SWEGHYOXPn/sJm7Qcd6b2VQX4s
 qhptwB433YiU/RscGaO65ausRdMrQJWThvDLKPuRmRLJ7fgQwcYrjYVIADapZpYyLXPa
 FpvDigjWbft09B0J9T6DEor68jKwJP7vta5vnEoog8UPDs7jCKOztYBJy9wYmkYa92sf
 6U8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797454050; x=1798058850;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RveetzB49nLEqV3EJD+MysLS5oTjvP0wVU3vhK8KVE4=;
 b=FTG0LpCAwSH8rq66sgxUOvk35lpzVaYgWbohuuMO/1TybFFx6g5AXIlEU0Msbc7ycs
 DTNn3W8wWicnCJUx9ifOicJPJd+GoesAaOFfg+TWcyYByOCytPENb5bAa2EUj8DErQBF
 2008WOLcfgzthZY7sgOKPsrFRy+4dy3RXhRooYo09I4OUYPvfwhQIdeyDts/SJRzQ6Jx
 gpZGSZZOkAkX3t5v9xcXieq2s7L1vcQylWux/4RX1jYrUesDkzj8FxdzLGiD9Qw5Oc/f
 RutWC7oTX9rv/fqeJjv6f/i5ZFo3zstu25tn0eQV2Wxf8qF2pRmwLC5FOnLNVEQeEV7Y
 MafA==
X-Forwarded-Encrypted: i=1;
 AL+hErE/qcDGMtZ4kslCun4EJi5Ql5Yof79jRuiWyr1t8PtRLgOSVZV9IhaOAxFW66pKeBK+7kDdtyvLTF4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFkgU0xlblDJ5KpZKlx6d0UgS/4wDBFoz3Jx7Bb24zW5DtuJPEc
 PWQMW8GOpJsVWcEVMKu5P7C5ID016B0NBJTu6oq1hzHkPM4uuPcGidQ=
X-Gm-Gg: AZFdTZf730e0Pp3JWPvYsSJUl46RE7ioYnp4ZfIAX8cfA2xPMasZ5e/qnwNUP1WN2VJ
 L+PYi2g56rgtzIwQX7EU6Jlh+/vHFNEQc3exCp+zdutyRZSike+1L5WJhFlzfn8e9dW2/xSGctK
 0TjXeW/SCK4bAAwGfjuQgaARybF54v88uPYfCL3AbGYbAH9IFlezqY83t0bdehAtqiCp3KHPy4W
 e0NDPx+5xlhBZoC3lsUXnhTHZTocvbo9wtoJKZTydEwhrV4V5IyE0V5rBmZO5sv7MKuTUfCQhXS
 QydldImX3l0vGRhCzh3J3Pkmo8UbOscWYyGHguX+ir/qHe54S4Oa06G9I+6mK/UU8qYPnENpXhi
 uTSocBFH9lK4yC7O/ekLH5W9shrkaBghJXmvmvg4AwGlYYAhm30+V9pj5lop32oBMustEDGqnJG
 K5KH0x7BT1FlGJVHgU+q42UHkjxh85rbmlycTH1F5PFVp5m3IAOwfVueMUuobPC3HV6ectqTYR+
 p4jXD9dLZzxzI7ev0iLFPQR+1Bz9bc7FQ1O0hAavab8IhIdA5Qi3tCbUi3Ju2Al1bqum2uXmVVK
 OpfECWuJ6xRxtL44qdG6VSSJ+Qc1mI8YCBzxUJ7KzJkze8dK9XwAAVTrrRZdKhC9VaWvP4hGFZx
 TAA3c8uxQ6uQXaA==
X-Received: by 2002:a17:903:110f:b0:2ed:4b23:c417 with SMTP id
 d9443c01a7336-2f51f26ab5bmr37047585ad.11.1797454050361; 
 Wed, 16 Dec 2026 12:47:30 -0800 (PST)
Received: from localhost.localdomain
 ([2406:3003:2002:639c:f436:49d7:b03e:eb57])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f516ea1829sm44061855ad.1.2026.12.16.12.47.27
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 16 Dec 2026 12:47:29 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Lucas Stach <l.stach@pengutronix.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: Yige Jiang <yigejiang86@gmail.com>,
 Russell King <linux+etnaviv@armlinux.org.uk>,
 Christian Gmeiner <christian.gmeiner@gmail.com>,
 etnaviv@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH] drm/etnaviv: clear MMU context pointer on GPU unbind
Date: Thu, 17 Dec 2026 04:47:24 +0800
Message-ID: <rc-900-20261201-vc-377-eecf4e877f7d@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

etnaviv_gpu_unbind() puts gpu->mmu_context but leaves the pointer set.
struct etnaviv_gpu is devm-allocated on the GPU platform device and
survives an unbind and bind of the etnaviv master, so on the next bind
etnaviv_gpu_init() calls etnaviv_hw_reset(), which puts the same
context again. If the GPU has run a job and no DRM file is open at
unbind time, the put in unbind drops the last reference and frees the
context, and the second put is a use-after-free. Root can trigger this
by unbinding and rebinding the driver through sysfs.

Clear gpu->mmu_context after the put, as etnaviv_hw_reset() already
does.

Fixes: 8f3eea9d01d7 ("drm/etnaviv: keep MMU context across runtime suspend/resume")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
This is independent of the companion etnaviv patch about the MMU
global reference. This change concerns the per-GPU context pointer
and can be applied on its own.

Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y CONFIG_DRM_ETNAVIV=m CONFIG_DRM_ETNAVIV_THERMAL=y (object only, no new warnings).
Not runtime-tested.
Trigger: root unbinds and rebinds the etnaviv driver through sysfs after the GPU has run at least one job and all DRM files are closed.
Found by our LLM-integrated static analysis tool under development.

 drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
index 1ae31fdb2071..18f5864bfead 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
@@ -1869,6 +1869,7 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
 
 	if (gpu->mmu_context)
 		etnaviv_iommu_context_put(gpu->mmu_context);
+	gpu->mmu_context = NULL;
 
 	etnaviv_cmdbuf_free(&gpu->buffer);
 	etnaviv_iommu_global_fini(gpu);

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
