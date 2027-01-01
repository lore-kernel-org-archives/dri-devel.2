Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73CB7606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:50:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gy2nzB1E
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8FCC110EB32;
	Sat,  2 Jan 2027 10:50:25 +0000 (UTC)
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B6EE010E4C8
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 15:26:40 +0000 (UTC)
Received: by mail-dl1-f45.google.com with SMTP id
 a92af1059eb24-1d6231bbce7so6987091c88.0
 for <dri-devel@lists.freedesktop.org>; Fri, 01 Jan 2027 07:26:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798817200; x=1799422000; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tFDHZAfGropX8nF4AjSiNIknsi3nRYkjtWLeF1fA51M=;
 b=gy2nzB1E0y3colIzMfeA21XRZ139WYzJ6sBAvl3DpUNnXXJ4WyL8WTgsvV6fh45kTT
 o+pij4JvjH1+E2ZRj18eSHheSHtIuI2yDyG8B9Awl86DuG8Xt6PbHxU3iEofsZpJuk1z
 BlCI2mkvSlaNd6YQM7wD0mHNpR8u6O7oNa+J4kpNU55XUuqFy1qoFWlTDzoJh4sjVOV5
 hp5rYZNS8hOagyE8RAZYWADU9/LU8PgBnjrWmJPCJjINQqR0AGwAjaeievMnoKQbAOvv
 pDsEnpI5UnRKfxwwoiltLxV61WaZqnFOvduweB7kqdWklgSbF5xYpZvLqZZfCGo1Wf7y
 rqMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798817200; x=1799422000;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=tFDHZAfGropX8nF4AjSiNIknsi3nRYkjtWLeF1fA51M=;
 b=Qwmqjndd37ISW+dAvBMVqGMxtIg5lWo7idm0/6zb1rjuLK6xPhRSSWpHze/XLlyiOB
 xqUJ975CM3jwiVq5etnsQ/o93j3vXdD/t73ISaLIZI9ELsoywPJ58GtG81mDaEkYVI/0
 nlwzLRaq8kKBruONKB5k28DLbyXY5IIC5EORhTIYGFpnmnyj57RFL6Rhrd+slC6hCctW
 ZCjcxSk0gIyrK0YhKuBu2Z/SAmJyV6P/24ovZoirFvcEjn4ovoVuJqrtp83FdhqZvzBY
 BEUyW/oE3wCwcOpjrxWSEuZj4YEjSyC5rapAc+U3sPcnNStlET7RNc0OSo8LQIi7qrtJ
 wb3w==
X-Forwarded-Encrypted: i=1;
 AL+hErGPjfL5DMrhSAc6S3ygQ7boSPtvoYJ+0rj4oF+2dpUTAIoWEH4D6RPdKqx1Y8uA6f3dGD5roYmUcxA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE0lMHb6PsR1lXMMsEyF6Z8JBEiWpLlyHCloY3dDYykfgFRs/HE
 Mmay8dMouRSoIgrO+0MypRYRga/0ehGjtIpO4xQqYsqPUyY6n+nGdUI9
X-Gm-Gg: AZFdTZcWAvQIolXN3tFj+ZBL5MtX8wm10XV6GKHAiJaVjd12m9Bh5+e3nGzesZfEzi9
 +/n5XU6wsrlIKYLyaQ15P9mLVPpS9HiepnDcLbVTULU2PTNiORykIAyv2td2ZehiROAsER3Uejy
 K+TWDjdL/cZVGumTFuS7GRm6HP4HXGix3uBC7bIDxOM5YcojBwAlH8T7QD9GuQsf//tI/gX59DQ
 5Fl5RYEJN2ZABF7DhgINmKYot7wIkzOfJF5jksGYexuZDP/PVQlAcwfH6389s9e3c5RCaLMInGe
 pHr7p6BJuCdHT88qa1SmGhUwipeAxa2QInMtRY7qnMtdMD3W4b0xe6bc91qtYNT6iHr+OcuXU7h
 qSsZI26vjcQYY/lFeh5TfHSP0aEKjQpMIeLcoTooAmrVfZSQmDCdPEvpdgyMC5PJi9sjtOyvCgy
 NtJBb7QPKb4ZLnMHKw6vQxL7dkpyCMkq8V62jFm8KuRma1cTA9UcvyGVKGMrrcaor0stFkIgxts
 rYYcaO4ttcg6qSj8UuqsCST7GrEUDgG/tjHOZd0P+XcMHsOmUEoDzPao3p7HSj4kS1x5GkcbWj6
 BN9cgOSoBCgVIkprfZQaUT2HdNyGYZTar+bRlVaEmOz8ipCqJtZ8e+glSGtsBSdLBG5xVG53zTu
 ZlVE3vuVNLO6K59XI7+Ii1YrslGszpuYoZylbuQ==
X-Received: by 2002:a05:7300:5b83:b0:38a:55e5:5aa2 with SMTP id
 5a478bee46e88-38b27893c5amr48285939eec.13.1798817199710; 
 Fri, 01 Jan 2027 07:26:39 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net
 ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38ab4b131c0sm127173639eec.4.2027.01.01.07.26.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 07:26:39 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>, Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
 Robert Foss <rfoss@kernel.org>, Arun Iyengar <aiyengar1990@gmail.com>,
 Sidong Yang <sidong.yang@furiosa.ai>, Gyeyoung Baek <gye976@gmail.com>,
 Igor Paunovic <royalnet026@gmail.com>, Jiaxing Hu <gahing@gahingwoo.com>,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] accel/rocket: Serialise probe and removal of the cores
Date: Fri,  1 Jan 2027 20:56:25 +0530
Message-ID: <20270101152618.8a3a8356efb90db9@lapis-mainline>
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

rocket_probe() and rocket_remove() change rdev, num_cores and the core
slots with no lock of their own. The device lock only covers one core,
so two cores can be unbound through sysfs at the same time. Both
removals can then see num_cores reach zero and tear the DRM device down
twice, or one dereferences the rdev that the other set to NULL. A core
that is bound while the last one is removed can likewise pick up an rdev
that is being torn down.

Take a driver-wide mutex around both. The lock and its name follow Arun
Iyengar's "accel/rocket: Serialise core probe and removal", which also
reworks the core slots.

Fixes: ed98261b4168 ("accel/rocket: Add a new driver for Rockchip's NPU")
Reported-by: sashiko-bot <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-292736@kernel.org/
Link: https://lore.kernel.org/all/20261206-rocket-fixes-v4-4-75a6279bce98@gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
 drivers/accel/rocket/rocket_drv.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index e62a20edeca7..40d2966f767b 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -9,6 +9,7 @@
 #include <linux/clk.h>
 #include <linux/err.h>
 #include <linux/iommu.h>
+#include <linux/mutex.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
@@ -25,6 +26,8 @@
 static struct platform_device *drm_dev;
 static struct rocket_device *rdev;
 static void *rdev_group;
+/* Serialises core probe and removal */
+static DEFINE_MUTEX(rocket_cores_lock);
 
 static void
 rocket_vm_destroy(struct kref *kref)
@@ -180,6 +183,8 @@ static int rocket_probe(struct platform_device *pdev)
 	if (index < 0)
 		return index;
 
+	guard(mutex)(&rocket_cores_lock);
+
 	if (rdev == NULL) {
 		/* First core probing, initialize DRM device. */
 		rdev_group = devres_open_group(&drm_dev->dev, NULL, GFP_KERNEL);
@@ -226,8 +231,11 @@ static int find_core_for_dev(struct device *dev);
 static void rocket_remove(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
-	int core = find_core_for_dev(dev);
+	int core;
+
+	guard(mutex)(&rocket_cores_lock);
 
+	core = find_core_for_dev(dev);
 	if (core < 0)
 		return;
 
-- 
2.98.0

