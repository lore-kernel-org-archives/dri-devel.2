Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E396606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 08:36:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fd7AHqtu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C871110F048;
	Mon, 21 Dec 2026 08:36:44 +0000 (UTC)
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com
 [209.85.128.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8951610E818
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 12:30:53 +0000 (UTC)
Received: by mail-yw1-f182.google.com with SMTP id
 00721157ae682-8b8ed09eaa3so5490677b3.0
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 04:30:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797769852; x=1798374652; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Vbj2fRLjC3fgjko4PsVh8D4gGdbAP8uWqRpvlpEMonU=;
 b=Fd7AHqtudqVFopBnLFTxLDe1eiBHBAYpnAoisWmShlb3yO1kkU81V6FjMJ9TwRmRAV
 l1zXA9UHYggVI702LlnY135q+s/h8FMRzGEhK3vMXUjLxELjk00MR8uKJwAqUwPtYu/G
 As3h5Gk+Ifr0VmJNuIPUqbjt+9hVuiIRq5RM3vttc9+MN0K62rF0nq1KTLz98FCAov9T
 zIy0k1DlM3mpoy/3vn1kknP4ptLL93eVw+mZZHg0HeOSflVYjM9IVJVPB8AaFOwmemMm
 WCUz4InIz25/SSFHYGxJdngSsNuOHHEGJNj42zxX3/ZDm245WrWNFZzgRPmpxo0ylAw7
 wrkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797769852; x=1798374652;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Vbj2fRLjC3fgjko4PsVh8D4gGdbAP8uWqRpvlpEMonU=;
 b=dayMmGz5IkGfUIe6mO1Tkata+eeM0j7Tfl7/Ca+SEpIniBZ+WKQhArt2+hq0ymTosr
 Y6cjk9oqQPQ6HtFMJz9EbFXj9k1NgA8E6bH9XdzfKIalCn0tfNLxTj+UVu3fhOj5n3yd
 lH5kSUGwyZu7XLNgTFLl4YVvEt87kQwGtdmlp1zyJzs/6cAUAhxLgaeZTjh9ZIa4Xirx
 CEiTEcePEsmZP56Q/GZC7cRGoPuBzbo1nMwHYF3agYop6PYfWAkjqTH4GbT2Y4LIz6VW
 S5k3fVcncH3QVWQ39vH6xDQrLtxoubLkFW6aWuXsRUbqYDIA9zE6YPYksFO5VME+6UA4
 T8hg==
X-Forwarded-Encrypted: i=1;
 AL+hErEnSy0PQNZ08uJHkMI0AaFW8FyoarYvX2NU3wzecOdiFJeRwC4K3iQm8eFpcG/lhPJHqpiERiCLJqw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF7MitRbl7KtvaT1isWRg/wHx8LcmIEW02bMxoN5I244W11QhE0
 T5K4QEpZB0la0CvsqzzgTWLgeroTZJUQohTny/tr4rp6B5zVDJv3KjXm
X-Gm-Gg: AZFdTZfu+VZADRjQsqxcPwVkeU6T/t2zGXbmoQPRCN8Y8MVDHemNjNWdZuZpc1plr5R
 c7LS6ncqcJoku88V77U8wsY304q6fKamSWW1fZ6tg/O2AWYOrUu5VWwusg6oW4tDyTmzUhubzNB
 HTSQr+mCqZU8bsnnmhXenGNCWwytuMe9ZhQJ9RWiKVioW5d+HimhXgLYQmESIt14TGYKq30ahXR
 9VYiEgoEf8HLYYY+SWp2qBIMLT2ar4pjoTrlNbB1fTYWzzbdqgbdh7liGjR/wTgFue5XQGzio4a
 p71o8OjIqI4CPJCYd7j0F1m+AhYTX+QdvclTmdNPKbAm6ZpbcbjpaZ3pF+TQbPY+7A/0IBHIV1f
 N+cUM+qDaGcuauHcFJjDsiYYxQcoYTSkhqaR5/Y/tRH5mQgM0bt57Zc1dwBY2y/zm/L/oLYMZl3
 x5eKw6rO9KWcL0nfhtYX3eQXC5sm/j2B1Ig7ljlaADL+qPRxm8XPuWc5E56cHmYDSq95+I2kcQF
 loPrBdp5XG5XTtRWaZQbB6ZcwBS5aCKB6TtkmX3J4UfXReZoCpzKdgBh6H5PArxEodOJrhqe+uy
 xqI72Y2uuzAVqhRx/2fByew1MiQZMLqrtJgAjVOom+IWxbZDEwWOW7FQ5mIY59155MXg2rQ8wrC
 owYPbI1KFHuhceOF7JD/vqWfgROp3R43uDPjuxSc62Y4kIQIIPcSERDw4+DEnQYqSWmkz9yGKcA
 EzmJr/o8Nh3umwFHamebvozkIwe9fC47VjPMgJafmJCEg4DO8xSNN9iPEkUT0ajieCZgfopnVG5
 RvnyMgE3QVWOOSoMPI=
X-Received: by 2002:a05:690e:168e:b0:681:dd7a:f393 with SMTP id
 956f58d0204a3-681dd7af5edmr1068407d50.71.1797769852167; 
 Sun, 20 Dec 2026 04:30:52 -0800 (PST)
Received: from localhost.localdomain
 (104-12-105-135.lightspeed.miamfl.sbcglobal.net. [104.12.105.135])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-681d94a5551sm1603675d50.6.2026.12.20.04.30.51
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sun, 20 Dec 2026 04:30:51 -0800 (PST)
From: Jason Perlow <jperlow@gmail.com>
To: Boris Brezillon <boris.brezillon@collabora.com>,
 Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH v2] drm/panthor: Let devfreq manage the cooling device
Date: Sun, 20 Dec 2026 07:30:50 -0500
Message-ID: <20261220123050.75359-1-jperlow@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261220062121.67302-1-jperlow@gmail.com>
References: <20261220062121.67302-1-jperlow@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 21 Dec 2026 08:36:09 +0000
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

panthor_devfreq_init() registers a devfreq cooling device but nothing
ever unregisters it. The devfreq device it points at is device-managed,
so after an unbind, or a probe failure after devfreq init, the thermal
core keeps a cooling device whose devfreq has been freed.

Set is_cooling_device in the devfreq profile instead. The devfreq core
then registers the cooling device when the devfreq device is added and
unregisters it in devfreq_remove_device(), and a registration failure
stays non-fatal as before.

Fixes: fac9b22df4b1 ("drm/panthor: Add the devfreq logical block")
Signed-off-by: Jason Perlow <jperlow@gmail.com>
---
v2:
- Use the devfreq is_cooling_device flag instead of a devm action
  (Sashiko review). An allocation failure for the optional cooling
  device no longer fails probe.
- v1: https://lore.kernel.org/all/20261220062121.67302-1-jperlow@gmail.com/

Build-tested only (arm64, W=1).

 drivers/gpu/drm/panthor/panthor_devfreq.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/panthor/panthor_devfreq.c b/drivers/gpu/drm/panthor/panthor_devfreq.c
index 8b215e24b02c..38fa44fe2b17 100644
--- a/drivers/gpu/drm/panthor/panthor_devfreq.c
+++ b/drivers/gpu/drm/panthor/panthor_devfreq.c
@@ -3,7 +3,6 @@
 
 #include <linux/clk.h>
 #include <linux/devfreq.h>
-#include <linux/devfreq_cooling.h>
 #include <linux/platform_device.h>
 #include <linux/pm_opp.h>
 
@@ -129,6 +128,7 @@ static struct devfreq_dev_profile panthor_devfreq_profile = {
 	.target = panthor_devfreq_target,
 	.get_dev_status = panthor_devfreq_get_dev_status,
 	.get_cur_freq = panthor_devfreq_get_cur_freq,
+	.is_cooling_device = true,
 };
 
 int panthor_devfreq_init(struct panthor_device *ptdev)
@@ -140,7 +140,6 @@ int panthor_devfreq_init(struct panthor_device *ptdev)
 	 * the coupling logic deal with voltage updates.
 	 */
 	static const char * const reg_names[] = { "mali", NULL };
-	struct thermal_cooling_device *cooling;
 	struct device *dev = ptdev->base.dev;
 	struct panthor_devfreq *pdevfreq;
 	struct opp_table *table;
@@ -260,10 +259,6 @@ int panthor_devfreq_init(struct panthor_device *ptdev)
 		return ret;
 	}
 
-	cooling = devfreq_cooling_em_register(pdevfreq->devfreq, NULL);
-	if (IS_ERR(cooling))
-		DRM_DEV_INFO(dev, "Failed to register cooling device\n");
-
 	return 0;
 }
 

base-commit: 078561e859fc2ad49dd792a5e8a96606664dd236
-- 
2.53.0

