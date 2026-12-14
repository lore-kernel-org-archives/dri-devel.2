Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BEDE606A696
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 14:36:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=LO6PRLhZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 84E6C10F6BC;
	Mon, 14 Dec 2026 14:36:00 +0000 (UTC)
Received: from forwardcorp2d.mail.yandex.net (forwardcorp2d.mail.yandex.net
 [178.154.239.207])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8C39F10F6C6
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 14:35:51 +0000 (UTC)
Received: from mail-nwsmtp-smtp-corp-main-68
 (mail-nwsmtp-smtp-corp-main-68.yp-c.yandex.net)
 by forwardcorp2d.mail.yandex.net (postfix) with ESMTPS id 32D0A80726;
 Mon, 14 Dec 2026 17:35:50 +0300 (MSK)
Received: from [127.0.1.1]
 by mail-nwsmtp-smtp-corp-main-68 with ESMTPSA id hZYi4M1aca60-zfm99UZJ;
 Mon, 14 Dec 2026 17:35:49 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex-team.ru;
 s=default; t=1797258949;
 bh=5wE7+BCla0A0dONhiMKQJudKykHrsfF+6n9GMnIOlsU=;
 h=Cc:In-Reply-To:Message-Id:To:Date:References:From:Subject;
 b=LO6PRLhZRo5cc42QpqmBo/yLKXj9KPhfpTOlli4l6O3Y4JkmDM7ehHFFHft/t2oxj
 dXFik5//JT1zRhFL39GTSVI0BuIisYo+UMOG0cogOg7VmaHfLOiI04ws/GFEJnzOW9
 yyEu/CWKhFz8/56ZoBPxxHfQ/U8vm7y2p/Kj0DK0=
Authentication-Results: mail-nwsmtp-smtp-corp-main-68;
 dkim=pass header.i=@yandex-team.ru
From: Mikhail Rudenko <xyzzy@yandex-team.ru>
Date: Mon, 14 Dec 2026 17:34:14 +0300
Subject: [PATCH v4 3/4] drm/simpledrm: validate framebuffer size before
 acquiring aperture
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-efi-earlycon-v4-3-b4b2bb62a6e4@yandex-team.ru>
References: <20261214-efi-earlycon-v4-0-b4b2bb62a6e4@yandex-team.ru>
In-Reply-To: <20261214-efi-earlycon-v4-0-b4b2bb62a6e4@yandex-team.ru>
To: Ard Biesheuvel <ardb@kernel.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, 
 Javier Martinez Canillas <javierm@redhat.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Peter Jones <pjones@redhat.com>, 
 Helge Deller <deller@gmx.de>, Hans de Goede <hansg@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-efi@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org, 
 linux-doc@vger.kernel.org, Mikhail Rudenko <xyzzy@yandex-team.ru>
X-Mailer: b4 0.15.2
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Check the framebuffer size against the memory resource before
simpledrm acquires the aperture.

Acked-by: Javier Martinez Canillas <javierm@redhat.com>
Signed-off-by: Mikhail Rudenko <xyzzy@yandex-team.ru>
---
 drivers/gpu/drm/sysfb/simpledrm.c | 28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/sysfb/simpledrm.c b/drivers/gpu/drm/sysfb/simpledrm.c
index 21ddf4502ecc8..af4ce286fd6c8 100644
--- a/drivers/gpu/drm/sysfb/simpledrm.c
+++ b/drivers/gpu/drm/sysfb/simpledrm.c
@@ -747,6 +747,13 @@ static struct simpledrm_device *simpledrm_device_create(struct drm_driver *drv,
 	if (mem) {
 		void *screen_base;
 
+		if (size > resource_size(mem)) {
+			drm_err(dev,
+				"framebuffer size of %llu exceeds memory range %pr\n",
+				size, mem);
+			return ERR_PTR(-EINVAL);
+		}
+
 		ret = devm_aperture_acquire_for_platform_device(pdev, mem->start,
 								resource_size(mem));
 		if (ret) {
@@ -756,13 +763,6 @@ static struct simpledrm_device *simpledrm_device_create(struct drm_driver *drv,
 
 		drm_dbg(dev, "using system memory framebuffer at %pr\n", mem);
 
-		if (size > resource_size(mem)) {
-			drm_err(dev,
-				"framebuffer size of %llu exceeds memory range %pr\n",
-				size, mem);
-			return ERR_PTR(-EINVAL);
-		}
-
 		screen_base = devm_memremap(dev->dev, mem->start, resource_size(mem), MEMREMAP_WC);
 		if (IS_ERR(screen_base))
 			return screen_base;
@@ -775,6 +775,13 @@ static struct simpledrm_device *simpledrm_device_create(struct drm_driver *drv,
 		if (!res)
 			return ERR_PTR(-EINVAL);
 
+		if (size > resource_size(res)) {
+			drm_err(dev,
+				"framebuffer size of %llu exceeds memory range %pr\n",
+				size, res);
+			return ERR_PTR(-EINVAL);
+		}
+
 		ret = devm_aperture_acquire_for_platform_device(pdev, res->start,
 								resource_size(res));
 		if (ret) {
@@ -796,13 +803,6 @@ static struct simpledrm_device *simpledrm_device_create(struct drm_driver *drv,
 			mem = res;
 		}
 
-		if (size > resource_size(mem)) {
-			drm_err(dev,
-				"framebuffer size of %llu exceeds memory range %pr\n",
-				size, mem);
-			return ERR_PTR(-EINVAL);
-		}
-
 		screen_base = devm_ioremap_wc(&pdev->dev, mem->start, resource_size(mem));
 		if (!screen_base)
 			return ERR_PTR(-ENOMEM);

-- 
2.56.1

