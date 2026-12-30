Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1775606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:51:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a/peEACy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E9AD710EC34;
	Sat,  2 Jan 2027 10:51:32 +0000 (UTC)
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com
 [74.125.82.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E363F10E0DC
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 10:47:24 +0000 (UTC)
Received: by mail-dy1-f182.google.com with SMTP id
 5a478bee46e88-38d1f92f073so3865179eec.1
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 02:47:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798627644; x=1799232444; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=gVAKW0cR0GEupSySgZJakAA5RwLT/LbvbYhw/msMPPE=;
 b=a/peEACyETn2P2BYLaGcTpHWuB01CTKJxSQtVIBLPbe2jocu67gYOtc+GLPauEBpVD
 d7zJW3pxyJiu6Q/mvUGbTcbi5SOHclJQg/V3i00N57F1LCU9ybPiXG9ZbYewfn/fg7wC
 pj9L3paBkqPCzJmVFs0lF/CxIM1oKH7EbQvddg9gzgBF14r6TUfww/lXhpWw1ktP/mbi
 yQtxNUlnaJlaC0LaK9hewVo9tOMpLnAutjlMh4ApEbdXpWw+xV6d4UhbTA6ZFhDSnUsS
 OOt+SeTSgA5y3piKopU/WdAfZ1KK2NbWUF/ysx1fKHOOtwHRmAz0zn31IknidPYcK7RA
 YrWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798627644; x=1799232444;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gVAKW0cR0GEupSySgZJakAA5RwLT/LbvbYhw/msMPPE=;
 b=ysj9KvpzLEySmdi27yuR/CHiwkeImse4OQ4CXsm/RDnZQmXB86MYjw60AZ/+owhA//
 PSv+ZPVghPbADhDC7vQhctCjPmRExCJ6GmMirOsJTYqK3w5gWVSMlZnRY6CY2kbK2ne/
 lwR59rRl/ush1C6Eqeq9VRQP9FAIq9WhHx28m2RhBGUQ2V4erJKNTCbHKDRfOSn5n1V2
 rvJ1XjBKCBhkSMb51fhvA+eaTIjhnhWdb9ivTzN4xkhOTdxvqjnUWNekvhrk298SGQlL
 oI9sEVNVbKA1Vtg/VMUIOMPEjcSQ+Yh3rwrDA201t3aj1+CXx593wv1jyQLnVG4ilskE
 tRRQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHLgekeJzehdinKMy7jNDQMmVU3jld546AJN+ATHdda0C9TFeVu1bKu4yiB3zFLeHGv5DCi60DDRPE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHCugnhuYpCJYHFDv+Nk3bz1eW1D09+Yv9HUrtGo0IIDLIGDn4G
 8WxRugbdQbcs/c07+uEmvmYjhRSRHX5oJB0j5i4iYWWvHbssqCaFM7M0
X-Gm-Gg: AZFdTZd3qeXSsxepQc/ptSBM6OPFnXU54YCNRY8sB2hhzK/PNGvzLGyeRbIIGh1al/Y
 BCmWd+SRNVGqqVaYSwLVfo400IeFeNIM16pJQ/ISUqNpAmXjJUFRjuljl+Yw7yvmMulyjbwAu9A
 /5MqrtChlVWf5AMO0o6uwBRuJbretq4RwYV/R9LSGYrdbAe4W13BcLWm/8/PthF/VPJ3Xb7n50s
 lLNHzNaWHV4OEIE9C2Mb5/fLpznsQgB6hmvwbYs3IfA2zolomEf6NFrxHvKfevR1q/l5jzCZqEs
 KGKWMk4gqlJPPY6e8najU1jizZrVKTrduamRcGgnefqm9PN3hkNobBtXCA2SylmKlk6l7fsSyf2
 cl1fGI8gZFtZN4yetcP8XOiNd6FCT1yPTeyOIfq//hYEb1qJ/Pny4aif3wg7VBK2nLfRH1sauKK
 sv8MxZ12cGnFBllsHdlQemW29+QjRIdfj30umrKmwjUsOtGX9wc3xTeMS85QrQ8GoLJ8pREJiN7
 vzjpRyfFS4VnuCSf8gf1vAtfsc4mfk6BMFwrv+HdkCnl36JsZ6LMu765y5duRv0IN5lYIExXjjo
 XYx5u2oJxmq07bOqC3CtHdhR0i1b8WX4phpcUJBf9mxw0K1Vb1fsr2LlIu8gYzgoh6F0Ax7bkPB
 GzwkfcEfKBr3nJG/Z
X-Received: by 2002:a05:7300:4305:b0:38a:a118:b2bb with SMTP id
 5a478bee46e88-38b278ad987mr39953984eec.5.1798627644042; 
 Wed, 30 Dec 2026 02:47:24 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net
 ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d20786ef2sm56353949eec.7.2026.12.30.02.47.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 02:47:23 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>, Igor Paunovic <royalnet026@gmail.com>,
 Arun Iyengar <aiyengar1990@gmail.com>, Gyeyoung Baek <gye976@gmail.com>,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH] accel/rocket: Tear the device down after the devres of the
 last core
Date: Wed, 30 Dec 2026 16:17:17 +0530
Message-ID: <20261230104711.12a127184be9-utsavbalar1231@gmail.com>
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
the core's own device and point into rdev->cores. When the last core is
removed, or the first one fails to probe, that array is freed before the
driver core releases them:

  BUG: KASAN: slab-use-after-free in devm_reset_control_bulk_release+0xbc/0xf0
   devm_reset_control_bulk_release
   release_nodes
   devres_release_all
   device_unbind_cleanup
   really_probe

Without KASAN a failed probe ended in a NULL pointer dereference below
reset_control_put_internal().

Move the teardown into a devres action of the core's device. It is added
before everything rocket_core_init() asks for, so it runs last.

On an RK3576 with KASAN, loading and unloading the module three times and
unbinding its two cores by hand three times gave 14 of these reports. With
this change there is none.

Fixes: 349a91af66d6 ("accel/rocket: release the shared device's devres on teardown")
Cc: stable@vger.kernel.org
Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
Tested on an RK3576, v7.4 plus Jiaxing Hu's RK3576 series. The bug
does not depend on that series.

Gyeyoung Baek's component RFC would also get rid of it. This is the small
fix for v7.4.

 drivers/accel/rocket/rocket_drv.c | 35 ++++++++++++++++++-------------
 1 file changed, 20 insertions(+), 15 deletions(-)

diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index e62a20edeca7..96c96912c977 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -172,6 +172,21 @@ static int rocket_core_hw_index(struct device *dev)
 	return -ENODEV;
 }
 
+/*
+ * Runs after the devres of a core is gone: its resets, clocks and interrupt
+ * handler point to rdev->cores.
+ */
+static void rocket_release_device(void *data)
+{
+	if (rdev->num_cores > 0)
+		return;
+
+	/* Last core removed, deinitialize DRM device. */
+	rocket_device_fini(rdev);
+	rdev = NULL;
+	devres_release_group(&drm_dev->dev, rdev_group);
+}
+
 static int rocket_probe(struct platform_device *pdev)
 {
 	int index = rocket_core_hw_index(&pdev->dev);
@@ -197,6 +212,10 @@ static int rocket_probe(struct platform_device *pdev)
 		devres_close_group(&drm_dev->dev, rdev_group);
 	}
 
+	ret = devm_add_action_or_reset(&pdev->dev, rocket_release_device, NULL);
+	if (ret)
+		return ret;
+
 	unsigned int core = rdev->num_cores;
 
 	dev_set_drvdata(&pdev->dev, rdev);
@@ -208,16 +227,9 @@ static int rocket_probe(struct platform_device *pdev)
 	rdev->num_cores++;
 
 	ret = rocket_core_init(&rdev->cores[core]);
-	if (ret) {
+	if (ret)
 		rdev->num_cores--;
 
-		if (rdev->num_cores == 0) {
-			rocket_device_fini(rdev);
-			rdev = NULL;
-			devres_release_group(&drm_dev->dev, rdev_group);
-		}
-	}
-
 	return ret;
 }
 
@@ -233,13 +245,6 @@ static void rocket_remove(struct platform_device *pdev)
 
 	rocket_core_fini(&rdev->cores[core]);
 	rdev->num_cores--;
-
-	if (rdev->num_cores == 0) {
-		/* Last core removed, deinitialize DRM device. */
-		rocket_device_fini(rdev);
-		rdev = NULL;
-		devres_release_group(&drm_dev->dev, rdev_group);
-	}
 }
 
 static const struct of_device_id dt_match[] = {
-- 
2.98.0

