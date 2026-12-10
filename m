Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73D2A606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 23:21:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJIFdw6S
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E93E6112FC6;
	Thu, 10 Dec 2026 23:21:38 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9C65710E043
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 23:21:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 425A0437CE;
 Thu, 10 Dec 2026 23:21:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 711C11F0092B;
 Thu, 10 Dec 2026 23:21:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796944874;
 bh=hzPu6z5eJz5pD9c6zWYyTd5c5UF5lOZIuVSXmTtUkcI=;
 h=From:To:Cc:Subject:Date;
 b=SJIFdw6SE6FWSn5k1fCX0cvWgT7tYJgytKM/xaobTfOaeE+/ypzZhIDvL7EcStyE2
 aglrnSSQBFc7FnQApnCReD9dQ6KOJ32gJOkbGkmMeLbX46JtqUhy2doH6p74vNRHiq
 ZfdsuKZ9UmJSb8hCJ3674MHEWrIe1xs4hL7Ji7txBkHnQK9beKMhEPDrtzopqQ7fYu
 NcRlrSLOSE9J+KrxYoP5N9uyHU8acJzDbDhBSjngy+MUSr6eTD0zdLb43n4wbFQGl6
 8G3ROxibUnQz9ZmS5JLMItOUHwdXo6svNbNd1nZg3nMlCENChvt6WrzQhmjrAfdCfV
 E6/9DEcMpQkXg==
From: Thorsten Blum <blum@kernel.org>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
 Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
 Pavel Machek <pavel@suse.cz>, Andrew Morton <akpm@linux-foundation.org>,
 Richard Purdie <rpurdie@linux.intel.com>
Cc: Daniel Dadap <ddadap@nvidia.com>, Thorsten Blum <blum@kernel.org>,
 dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org
Subject: [PATCH] backlight: Reject negative max_brightness in
 backlight_device_register()
Date: Fri, 11 Dec 2026 00:20:22 +0100
Message-ID: <20261210232022.88014-2-blum@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2513; i=blum@kernel.org;
 h=from:subject; bh=xwPeVc+dXj0WmXMBz2kOKkr5QaYWRrhmSu38wSRsQpY=;
 b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNnSxtukT78Vll4lP1Gy127+As1JD5jiWJxf8Cn6RLQuC
 LE411PTUcrCIMbFICumyPJg1o8ZvqU1lZtMInbCzGFlAhnCwMUpABM5z8/IsF1nm/fh9Sr6T5ld
 L3+I2XFu6o32bVnbPusdsTi8tmHZYj5Ghv/qh/uma9lOuD9Juur2gh9KF8+JfNRUvxjiXnJJ+J/
 /Qz4A
X-Developer-Key: i=blum@kernel.org; a=openpgp;
 fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

backlight_device_set_brightness() compares an unsigned long brightness
against the signed max_brightness. A negative max_brightness value would
be converted to a large unsigned value, allowing invalid brightness
values to pass the range check.

Reject negative max_brightness values in backlight_device_register()
before allocating the backlight device and log the invalid value. Also
document that the value must be non-negative.

Fixes: 9a2c61a921a8 ("backlight: Catch invalid input in sysfs attributes")
Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 drivers/video/backlight/backlight.c | 9 ++++++++-
 include/linux/backlight.h           | 6 +++---
 2 files changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/video/backlight/backlight.c b/drivers/video/backlight/backlight.c
index fc9bb303e8c5..db3a4a0ce119 100644
--- a/drivers/video/backlight/backlight.c
+++ b/drivers/video/backlight/backlight.c
@@ -371,6 +371,12 @@ struct backlight_device *backlight_device_register(const char *name,
 
 	pr_debug("backlight_device_register: name=%s\n", name);
 
+	if (props && props->max_brightness < 0) {
+		dev_err(parent, "%s: invalid negative max_brightness: %d\n",
+			name, props->max_brightness);
+		return ERR_PTR(-EINVAL);
+	}
+
 	new_bd = kzalloc_obj(struct backlight_device);
 	if (!new_bd)
 		return ERR_PTR(-ENOMEM);
@@ -522,7 +528,8 @@ static int devm_backlight_device_match(struct device *dev, void *res,
  *
  * RETURNS:
  *
- * struct backlight on success, or an ERR_PTR on error
+ * A backlight device on success, or an ERR_PTR on error.
+ * Returns ERR_PTR(-EINVAL) if @props has a negative max_brightness.
  */
 struct backlight_device *devm_backlight_device_register(struct device *dev,
 	const char *name, struct device *parent, void *devdata,
diff --git a/include/linux/backlight.h b/include/linux/backlight.h
index f29a9ef1052e..1e5b89a7d360 100644
--- a/include/linux/backlight.h
+++ b/include/linux/backlight.h
@@ -176,9 +176,9 @@ struct backlight_properties {
 	/**
 	 * @max_brightness: The maximum brightness value.
 	 *
-	 * This value must be set in the backlight_properties passed to
-	 * devm_backlight_device_register() and shall not be modified by the
-	 * driver after registration.
+	 * This value must be non-negative and must be set in the
+	 * backlight_properties passed to devm_backlight_device_register().
+	 * It shall not be modified by the driver after registration.
 	 */
 	int max_brightness;
 
