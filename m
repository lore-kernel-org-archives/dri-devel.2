Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6333E606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 06:37:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FUa7z9IS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BDDB610FCEE;
	Wed,  9 Dec 2026 06:37:07 +0000 (UTC)
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com
 [209.85.221.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6F85110FCEE
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 06:37:01 +0000 (UTC)
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-490d59c3edaso306063f8f.1
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 22:37:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796798220; x=1797403020; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hgLxpH3LEm6Qly6PZhos0Gifa/hrNOwM+ajMDoFp79c=;
 b=FUa7z9IS18CuxU7tQ+l8O7vpBVU5ExIWpI0MWxWIZ6WrUNDB8fYW6J1KKX6FwzfdQY
 nFfKGwJtfTk4nRwuISxG55XUSN34aJCw0QNLLScd+X3vrXh1cGq1PpBbwjoXyxHV5SzO
 4r0rgTLZaxKzgBuRBQNhzzTw2IEL45Emhy5MO0CfCmQxxev8ypXh6lcRvnKhIpMmv1qC
 XUrPyRbbE1UUlV8PrEawlYVPu/Sa8n1Y22h0dQ8SVeYHe+gQmNnqI0aAdtUZIO67H64e
 AXugUdamFWRFocvfO3JeqPMh7VLLs+Ywrjq7K060jVGqbjpiR47bqHRoeoNRjp9RM2f2
 v0LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796798220; x=1797403020;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hgLxpH3LEm6Qly6PZhos0Gifa/hrNOwM+ajMDoFp79c=;
 b=LmP8VT5c0BlqAN77PR/f0F1eMvKpJu7KtRLEfB75xWWgZp7cdXz+rVEapWJ6v6xVlm
 BMpwq8f6wXqslFvAlN0eJDlWTwrW9GOdRoX/0r3KlaDjJuTILLxzp/dqgnS7O8YdO2Fe
 Xp/8fRqhwTKl0BxddnZ/tvUSS5ybbWULSwTbmz/+OAQaPhV6ClMRhnbIpvB2w50grtrR
 Oslil39UO2Lyx4o6GKEymJbyS2NNkSxrXq4RUxxpTxRQJEDzLYpvXOtZYYoXk6cPgMhm
 aLV+SDvFbfE5dwvaHFuP1PGgeEGcmtjVlVXkZT3y9mBTJ0AaX4YRyvU+E7Id2ISOgK8E
 ctSQ==
X-Gm-Message-State: AB4q+uE3XeKWscnlK5kqgtK4bifn4avdsCykcFyi68Ua4flqWXSYK9b7
 blryInL3T49buKXZBDx1Xe1yAC3YDkt3rTb4XTIGdrDVV4BEV4seAMvf
X-Gm-Gg: AZFdTZcFd9PjhoInAhWIMiWkQTwWZWhPevIwT4UJvCa12VMHkpfsLuN97vZjA7VuVwX
 2fIKFQXqeVKVdL7XUV3jaPBCHjiupBfbGEiiClAJDr3KAJdGmn3nYR64txvVzGcrJy8Yc++jch2
 VwiVgRqUI6oCWe3nn2kGDXosI9SriLR3VtM5dV4MT0a4VUOzu9v2TgwZUTV5ALoS7isI9XPsIRK
 dDXJpMt0FJDkLcyoOCZ5Bg9+eC8PqhoOvELTgWhuORUs7Pp9sSWWmARchnaVr7Ef5tMxEFiS2+G
 IUVm4Nec1/duSbLaMvOFy97mpnLvKXEOfXwSyMI2+197Tz4DSK217E23Un3QsCGqlYyB3o90T/N
 eqokHRUqr2a9GJO/pZHKJmJ/IrRGsZ3bpp5c65FCo8CSpJE+v7iQESb8OJRPHj7dh44r2+QynNL
 NSHgGI3h8A+ll8UioxB/BytVaK5iGP2OGMok86N95+ElqAVjyIo43L/ZyCPVa3o1gWL+Rq+Bv+O
 YhKGFZ1x/rgwUa/r5CMeTjOwoOs4UC58+V8ZwDBB2j+dh1xs6Dp40vOfn1N9Yskwi7pqxT5Xj3Z
 ZWkBLvKTTBka3GE9cU1toD6M3Ufu7J8jAcsYRQ==
X-Received: by 2002:a05:6000:2306:b0:48e:6651:5956 with SMTP id
 ffacd0b85a97d-4dd725e1ffamr11579968f8f.0.1796798219662; 
 Tue, 08 Dec 2026 22:36:59 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029c81365sm4133837f8f.52.2026.12.08.22.36.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 22:36:59 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Wed, 09 Dec 2026 07:36:38 +0100
Subject: [PATCH RESEND v4 2/2] drm/vkms: queue the composer work under the
 output lock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-composer-v4-2-ca5df3773e80@gmail.com>
References: <20261209-composer-v4-0-ca5df3773e80@gmail.com>
In-Reply-To: <20261209-composer-v4-0-ca5df3773e80@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Liviu Dudau <liviu.dudau@arm.com>, 
 Rodrigo Siqueira <siqueira@igalia.com>
Cc: dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vkms_crtc_handle_vblank_timeout() reads output->composer_state under
output->lock, then drops the lock and queues a work item that lives inside
that state.  The commit that retires the state frees it after flush_work(),
which does not wait for a work item that has not been queued yet, so the
queue can land on freed memory.  A legacy cursor update and a CRTC disable
both complete flip_done without waiting for a vblank, which is what makes
the window reachable.

Hold the lock across the frame accounting - including
drm_crtc_accurate_vblank_count() - and the queue, so the state that was
read is still the state that gets queued.

Fixes: 88ad7f3a5660 ("drm/vkms: Reduce critical section in vblank_simulate")
Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/vkms/vkms_crtc.c | 5 ++---
 drivers/gpu/drm/vkms/vkms_drv.h  | 3 +--
 2 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/vkms/vkms_crtc.c b/drivers/gpu/drm/vkms/vkms_crtc.c
index 4e15abfd92a0..d2c6ffbad07c 100644
--- a/drivers/gpu/drm/vkms/vkms_crtc.c
+++ b/drivers/gpu/drm/vkms/vkms_crtc.c
@@ -27,9 +27,7 @@ static bool vkms_crtc_handle_vblank_timeout(struct drm_crtc *crtc)
 		DRM_ERROR("vkms failure on handling vblank");
 
 	state = output->composer_state;
-	spin_unlock(&output->lock);
-
-	if (state && READ_ONCE(output->composer_users)) {
+	if (state && output->composer_users) {
 		u64 frame = drm_crtc_accurate_vblank_count(crtc);
 
 		/* update frame_start only if a queued vkms_composer_worker()
@@ -49,6 +47,7 @@ static bool vkms_crtc_handle_vblank_timeout(struct drm_crtc *crtc)
 		if (!ret)
 			DRM_DEBUG_DRIVER("Composer worker already queued\n");
 	}
+	spin_unlock(&output->lock);
 
 	dma_fence_end_signalling(fence_cookie);
 
diff --git a/drivers/gpu/drm/vkms/vkms_drv.h b/drivers/gpu/drm/vkms/vkms_drv.h
index 4f9f1614281a..290eeb988498 100644
--- a/drivers/gpu/drm/vkms/vkms_drv.h
+++ b/drivers/gpu/drm/vkms/vkms_drv.h
@@ -213,8 +213,7 @@ struct vkms_crtc_state {
  * @composer_workq: Ordered workqueue for @composer_state.composer_work.
  * @lock: Lock used to protect concurrent access to the composer
  * @composer_users: Number of users that currently hold a composer reference; the composer
- *		    is active only while it is non-zero. Updated under @lock and read with
- *		    READ_ONCE() from the vblank timeout.
+ *		    is active only while it is non-zero.  Updated and read under @lock.
  * @composer_state: Protected by @lock, current state of this VKMS output
  * @composer_lock: Lock used internally to protect @composer_state members
  */

-- 
2.56.1

