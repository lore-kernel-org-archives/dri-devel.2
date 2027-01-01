Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8C34606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:48:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=llS0y3cP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 78CB510EA0B;
	Sat,  2 Jan 2027 10:48:05 +0000 (UTC)
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com
 [74.125.82.172])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3255010E4C8
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 15:26:46 +0000 (UTC)
Received: by mail-dy1-f172.google.com with SMTP id
 5a478bee46e88-38abd922fc3so14142147eec.0
 for <dri-devel@lists.freedesktop.org>; Fri, 01 Jan 2027 07:26:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798817205; x=1799422005; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XGiYjsRP+LNlCzCwFlBus1YturzqHS/ri92ul6bZ9HU=;
 b=llS0y3cPOrNiEGcnGTE57HpUqAJmWClMm77QFqFiCb+gZYopVuQst824hVofny6OUR
 fr1mVZpP5NxteqiKbI0OqO1o2zW8bxVBKdELdsCKB+Z2g9DfruwkNj2JyyLMmUhsran6
 hfxvKynJeExguuuilFJ8qQkQ/ZHZ2jNTw+hVfcLHS6wKskDGkxiH969d2IBSvNkzExlI
 CT/A/CbzZFJuH7/CaDrjjfZSfBMmkEiZR1SX4AmFbIBfsJcn75vwH1JwNlDhaiKNDWpe
 sk9l/JGTrCpdpO2QiYNT7b0t5eYZIxeKuey21gE3cGMH01mX2HBih4lK2/rnuKqUVngH
 UTuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798817205; x=1799422005;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=XGiYjsRP+LNlCzCwFlBus1YturzqHS/ri92ul6bZ9HU=;
 b=q7yWL34xC60Mu2HDCg1sd/Rtqk22U/B+RNqN6GMXAb3EE4+A8THG4LX8n941qbA60p
 n7FSD5SJ4PpFmcw1oDmtYqD6R3vBUyynTkIheDWz+EvJfaKux7b0vjFnGPQOAdnWw9rl
 BkV6fKX7/o2EqW9l9Mu+5ZkGfwJFqoqc6UHJwQ7bvEGH3lvTqkzxFS0rHRgsRcsQ++/y
 WTWG1xCf3X9HUulcfDue6fUk6tkbCckOWpG7cSnlROqruyPYCBYwQAU9Z5pey0+prfus
 8gzXYmvjjK8+sNsgglrqC2ZvJ79JpBJtltWvOy0MUG0PNvbDsjuFsp6GKp8kMIkIzTJO
 ZJbA==
X-Forwarded-Encrypted: i=1;
 AL+hErFww0PmwcWqti3ClwQIKYwH7+KPCuNPNd7XbbLHrqhHCnw/GpRvaDQuBb10jzt6trBICXz7LV2s6Z0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHD/sGxlDb+L6smusaP2cRh3sJBeNpmGi+sEMvDx2j4gYvsvO/v
 WaS8JsK4jgI0AgL9y6g9/aiEfNlDIWcxiG+0Ka6EPVAPq1caV4RAhuKw
X-Gm-Gg: AZFdTZcr2GN8Ou4mFwlx170OXMVsZUsUZJWORf23AKzcEc+ZEw9jGt0OiXfHZjNZYX8
 /4TjGMA6AgfFUn64Y9I4x6la4adJ8/kybPl3MMpv/Hxmb1SjkkRBtNGn0MPmaElGmkNG88y+Lvw
 ccJ6KjOJaFIySXiQumHlnOoMpO/HKZNbWBg9ZybKH50PeowSzoK0wc5vhlosc4Z5DIRPMJVpDbF
 MGLx7hVb/egYN5mwuEUKtuxA0f61ME84R178dVolJjiHim370cpPFytGrnKLHcnermhUHhmKLZq
 0aKIL7hZBXswxyWGRaOgksWJR7BtJqCSw8ch1RY5zguAnWfAzZxwxOZ60TM8gqOP1BMUE+xMVj3
 kWQXNo73TCl9344djWqiDwg6PRtvIOdqt+fg9Jt88iwyg/1S/O8QjYWJD7UhJAxOqklDqUPNJ7H
 R/usoLMOhaj3J/q2elQqmsaOcCjZS2LzLVNr4oQbiCnpsvBSFmAQvRvCknUM2F5Xw3fNEiY6IUw
 o+iHcpyvDhMHOSz0w6E+Apbe4PsEFSJD7NINYwX0/Wl/O+LpIjl9ydgW/J7OiUAQHOnCmDYh/Rt
 by+oGjzWe0oLhNYX6pwNoYBuSEDo7E1sNbbYaA9vCmtjf7SKZ8E+DpYz5qVv0QgYxaQeOemDebG
 Fn1up5h6MdX7vG/Pn
X-Received: by 2002:a05:7300:238f:b0:386:b526:251e with SMTP id
 5a478bee46e88-38b27845c59mr46345479eec.10.1798817205249; 
 Fri, 01 Jan 2027 07:26:45 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net
 ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38ab4b131c0sm127173639eec.4.2027.01.01.07.26.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 07:26:44 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>, Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
 Robert Foss <rfoss@kernel.org>, Arun Iyengar <aiyengar1990@gmail.com>,
 Sidong Yang <sidong.yang@furiosa.ai>, Gyeyoung Baek <gye976@gmail.com>,
 Igor Paunovic <royalnet026@gmail.com>, Jiaxing Hu <gahing@gahingwoo.com>,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] accel/rocket: Release the devres of a core before its
 slot goes away
Date: Fri,  1 Jan 2027 20:56:26 +0530
Message-ID: <20270101152618.a7f8f0c4ee84b9d2@lapis-mainline>
In-Reply-To: <20270101152618.1e69f08d28578c16@lapis-mainline>
References: <20270101152618.1e69f08d28578c16@lapis-mainline>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:47:58 +0000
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The resets, the clocks and the interrupt handler of a core are devres of
the core's own device and point into rdev->cores, which is devres of the
DRM device. When the last core is removed, or the only one fails to
probe, that array is freed before the driver core releases them:

  BUG: KASAN: slab-use-after-free in devm_reset_control_bulk_release+0xbc/0xf0
   devm_reset_control_bulk_release
   release_nodes
   devres_release_all
   device_unbind_cleanup
   really_probe

Open a devres group per core in rocket_probe() and release it in the
probe error path and in rocket_remove(), while the array is still there.
An early error return leaves the group open; the driver core releases it
together with everything else when probe fails.

Fixes: 349a91af66d6 ("accel/rocket: release the shared device's devres on teardown")
Cc: stable@vger.kernel.org
Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
 drivers/accel/rocket/rocket_drv.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index 40d2966f767b..816248b62628 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -185,6 +185,14 @@ static int rocket_probe(struct platform_device *pdev)
 
 	guard(mutex)(&rocket_cores_lock);
 
+	/*
+	 * The resets, clocks and interrupt of a core are devres of its own
+	 * device and point into rdev->cores: group them, to release them while
+	 * that array is still there.
+	 */
+	if (!devres_open_group(&pdev->dev, pdev, GFP_KERNEL))
+		return -ENOMEM;
+
 	if (rdev == NULL) {
 		/* First core probing, initialize DRM device. */
 		rdev_group = devres_open_group(&drm_dev->dev, NULL, GFP_KERNEL);
@@ -213,8 +221,10 @@ static int rocket_probe(struct platform_device *pdev)
 	rdev->num_cores++;
 
 	ret = rocket_core_init(&rdev->cores[core]);
+	devres_close_group(&pdev->dev, pdev);
 	if (ret) {
 		rdev->num_cores--;
+		devres_release_group(&pdev->dev, pdev);
 
 		if (rdev->num_cores == 0) {
 			rocket_device_fini(rdev);
@@ -241,6 +251,7 @@ static void rocket_remove(struct platform_device *pdev)
 
 	rocket_core_fini(&rdev->cores[core]);
 	rdev->num_cores--;
+	devres_release_group(dev, pdev);
 
 	if (rdev->num_cores == 0) {
 		/* Last core removed, deinitialize DRM device. */
-- 
2.98.0

