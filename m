Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 606CE606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 11:04:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V7+ryacs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3ADD210E6D8;
	Sun, 20 Dec 2026 11:04:12 +0000 (UTC)
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com
 [209.85.128.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 20C9210E0C1
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 06:21:24 +0000 (UTC)
Received: by mail-yw1-f180.google.com with SMTP id
 00721157ae682-8b8fbef93d8so283607b3.3
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 22:21:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797747683; x=1798352483; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=SkjfmPwnb+8xVFZjjSPvgAEKLP4x1TZMi47kwAmV4gY=;
 b=V7+ryacs4xUTJW8tIp6n1suuNjtrQMYmrWqlOVMgVcBWCldPZY2b6GdFKoFF/pEyvc
 DzHpez2RmhYOKXHGNEH7vEMWNcnnZj9WSM0gt+yv440JU6oyZ/BtcWcgLjU1PlaSbPzp
 mb+MCqkD4WfADJgdhttefW+eath0lImeB7IDD2OSw9F57tNQB+wDIfyQ4WumOg10zExo
 qHwo+G+QdGxsgQvItBLaS8OES9PgFxUo77sETMvErW5AxDKzUiD0GXWA0rn6hi5s6iqr
 flAeB1N2ba3CVe/TmPyUPsK0OPkP1jgfX13Mn4WMpEuH6CqBd9msv/rrPREv8I4LuHB1
 bCVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797747683; x=1798352483;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SkjfmPwnb+8xVFZjjSPvgAEKLP4x1TZMi47kwAmV4gY=;
 b=m8qBF5uFxxXH31vYie0BuH5u+H2AMnr58nAKr5vwT5l8JEoneUQdNctHl/vMnFhNjI
 uzLV4UbpO98njNxwojFIqfUZ886gaYjzoL4nlOrFm5LOvtKNhtpgh/xgJtWmjKnto7nX
 OQuzD5KoaxiE1sVdXRaQpcElqDFll5RS/vDThrLcRK1qArxczODlCZQ2G3fVRKtdqYIm
 0gVObI8SdvAOysD/ERSS4u7M1ndFYAgD0ooej/4VS0k22hOIgv9ANqh27KcUgiFddUxQ
 3lCK8GxlcPt4zJBHxuayjeTF9JHJsoZw5bKspOclEx4dY0ipS0ngiF+oFd+UuWKDIzER
 vefg==
X-Forwarded-Encrypted: i=1;
 AL+hErEBubLg8EcBlE6Wcmgo0lG1n6hwEY02t2l8o3aQn10jmbJdT0YO6f2TqNZ5q0PRqrRBxspSKdls0ZQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE/jiHZo8qZlWbBshYIhyvfOpZiqCGWpfWjA1fQMFdaPQq/nZWl
 /5yVXU2uV2mJLyKdHBJS/HdrDa8EhtQjScFKBbnEiAH/1nPBZ3HcmWsB
X-Gm-Gg: AZFdTZfYdU1ICzBTfax436uhVF0h4MW+HgE9bvBoai1ZT5IZOU2MekET7zorpvGQ53e
 02XPoKGsjGWt50Xi9tmRw9AZ6u5KvJ1LZIzFsHLcB/MHRqKK6pe0vxHpmJhHHPZcyf2ObhX41f4
 mFs7GYxxKsfOGGsSc7hBD/14sV6+yYquHQTwrXQbeo4iVLaxslpYgAGS+NET0siZoZ63bj/xpfA
 jWoaNfHtPF9z8mXMhr0jKdCXmDUQSw7IJRaBNTUv+cu3nYIb3aTVGlVcICKe5Kwm3fcHCT99dBC
 XfzhiN3N5sHqp992rYiPWaH1TslFaw3PVwqGGgoqmlc0yZMGu/j241fRPO/fAazwVvmxfHQX0Q8
 EfCXJthM/7Z1k11rr1zkenwFI5tEafqB7sRi+vA9pjh9s2i0E7NE1ttd0QCt34txmTZyK2EVn6m
 gyuca751sSosNjC3fpVaOfJZsJeOb0DmLSqfyNvc8Yt6qUddKnKlGwmOosV0hvBAlnJUoNq6Ivi
 YF3zuUA+Fi9iRoWRkuJ6zkzlhMvLePz43P+1MpV4rSZho7YXl46LSS2KC3RHlYZVj+pNj8p43Dy
 PAUA9QeBaUAROWlLZMBBiRRAdx1/fbDJzw2jAZBiavUI1pj46Lc4XR1Blcso81tZ3Yn46xClM4V
 8rhtCGJ8DkrbM0Q1Ebq2jbu2IkATlgwEIin1dZMvGfNk+X7Sb7RuEaNlwmtiEwncryzuXGdM7OM
 wkIqmcm27TSIaSwWawuAaFProCthxBZVXPutPyOEAaKLaotQtjgM9u74HnkOa+72LVYP52b+JCu
 fa+HIye7mOxaYduhw0=
X-Received: by 2002:a05:690c:fc1:b0:8b5:cc63:8114 with SMTP id
 00721157ae682-8b8e4dcf90cmr11575197b3.32.1797747682750; 
 Sat, 19 Dec 2026 22:21:22 -0800 (PST)
Received: from localhost.localdomain
 (104-12-105-135.lightspeed.miamfl.sbcglobal.net. [104.12.105.135])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b8e2d3fdcesm17617457b3.4.2026.12.19.22.21.21
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sat, 19 Dec 2026 22:21:22 -0800 (PST)
From: Jason Perlow <jperlow@gmail.com>
To: Boris Brezillon <boris.brezillon@collabora.com>,
 Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] drm/panthor: Unregister the devfreq cooling device
Date: Sun, 20 Dec 2026 01:21:21 -0500
Message-ID: <20261220062121.67302-1-jperlow@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 20 Dec 2026 11:04:04 +0000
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

Unregister the cooling device through a device-managed action. It is
added after the devfreq device, so it runs before the devfreq device
is removed.

Fixes: fac9b22df4b1 ("drm/panthor: Add the devfreq logical block")
Signed-off-by: Jason Perlow <jperlow@gmail.com>
---
Build-tested only (arm64, W=1). Found by code reading: panfrost
unregisters its cooling device in panfrost_devfreq_fini(), panthor
never does.

 drivers/gpu/drm/panthor/panthor_devfreq.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/panthor/panthor_devfreq.c b/drivers/gpu/drm/panthor/panthor_devfreq.c
index 8b215e24b02c..eb88f71d07aa 100644
--- a/drivers/gpu/drm/panthor/panthor_devfreq.c
+++ b/drivers/gpu/drm/panthor/panthor_devfreq.c
@@ -131,6 +131,11 @@ static struct devfreq_dev_profile panthor_devfreq_profile = {
 	.get_cur_freq = panthor_devfreq_get_cur_freq,
 };
 
+static void panthor_devfreq_unregister_cooling(void *data)
+{
+	devfreq_cooling_unregister(data);
+}
+
 int panthor_devfreq_init(struct panthor_device *ptdev)
 {
 	/* There's actually 2 regulators (mali and sram), but the OPP core only
@@ -261,10 +266,18 @@ int panthor_devfreq_init(struct panthor_device *ptdev)
 	}
 
 	cooling = devfreq_cooling_em_register(pdevfreq->devfreq, NULL);
-	if (IS_ERR(cooling))
+	if (IS_ERR(cooling)) {
 		DRM_DEV_INFO(dev, "Failed to register cooling device\n");
+		return 0;
+	}
 
-	return 0;
+	/*
+	 * The devfreq device is device-managed: unregister the cooling device
+	 * with it, so a later probe failure or unbind does not leave the
+	 * thermal core holding a cooling device that points at a freed devfreq.
+	 */
+	return devm_add_action_or_reset(dev, panthor_devfreq_unregister_cooling,
+					cooling);
 }
 
 void panthor_devfreq_resume(struct panthor_device *ptdev)
-- 
2.53.0

