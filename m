Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B76B606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 17:01:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jC6w1bZI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E920310F807;
	Tue, 29 Dec 2026 17:01:28 +0000 (UTC)
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com
 [209.85.215.172])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9F82C10E117
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 17:01:18 +0000 (UTC)
Received: by mail-pg1-f172.google.com with SMTP id
 41be03b00d2f7-ce146f2b8f9so2734313a12.2
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 09:01:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798563678; x=1799168478; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3MV6B5KKjdySpdcEu/7mUcGpGbtifaHWg4nL/nn10UM=;
 b=jC6w1bZIdf9HnhoITS13rcr2dcnJH/aktgVBsz4egF471KAs/gVe0uin0I1gAFtcKO
 oIM7nZe/C9ighbaxPxi7oFC6qJfiQ+DUdQhSynfV2xvdbPIecSJFhjP+UXJt0OjDumOx
 kn11j9c5wmJYFZDlF3mWFIDWmeiBOm8JnAH9CBqK6mc1pj+ZTsnz8llottCUbY+kqozC
 lc3AcTF+iyKKLdKjY/vIp/jnl49V4a3m+crphJ3JFGSCQAegR7h2grbWdDSPKxAgMQca
 HQbNA+cIeoQCsZe0sNJUdcJLIdIdntDeT2vheGn+fSiixYAAQfcaQYRLHEk+2l14S8DG
 cLTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798563678; x=1799168478;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=3MV6B5KKjdySpdcEu/7mUcGpGbtifaHWg4nL/nn10UM=;
 b=IKOD/eGWRWHOdluFO5vz6fBC+qz6bjQ1m1CvVVbOcPnnmmAr2eo2PAryCF932OIiLc
 KchnG4RRVgU0RAlCgOMWN28ULq9QGWiya4wZcW3f7nRwyIocG7lBr8PkenunxP4NIXhZ
 9vZe0hCnXaOPcR7mKQaatEx2jhoEzkzB605c/XX6Mp2zWmc5hm6nXSC9JYnniE8CYrd5
 TC6ulju4tTaLxbFd12gz6CrzLHYGjkUzyRwc1VcF3Lbq23meYl/YwuVHBUdphA0FHjN5
 wlioat0giUz03aOFxBz5z+zVuDVxPY+seccrx0V+QeQlUdUmvRE6tszGab8A3CBvOIlL
 tkuA==
X-Forwarded-Encrypted: i=1;
 AL+hErHvcFPaPAWata3FVR0rJxT45jFRiN8vhU7FlpIjXm7o94+OHkdB2OS/YdGI/344Ix+vXYOZaM++XLU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFJq2GIaSaZYC8vhaa0qiVDreNbGEoexY1G9A1JoJi0CHQLgNfW
 aHe++TeRKUfoZdOyu9Kv046SyXgv/6+T9mSzrLM2pux3O6AhovXPE4bqlk61FX/xxCU=
X-Gm-Gg: AZFdTZcm6tV1Lsp4ohep1BWMyoeF2rbipA7rDJfSzgXuYyo7xDJV+U08dqT0fDJ3/1M
 powRTBzAwCKv5VhqstaTGBtOv8x2WvY/Y2Uw4uJrJRVBc4nnWpU7keCrb57IBp9pTeCrjiTI0aA
 L+G7pRy9KiO/ZaItIUE52uGblJ3yLBezBIhO05Xb5Gv25HCSy+xQMjqzlL+2AEKWgP6OUtTvpXV
 bfIu8WVPR+Mr8E1HahXOKYWoSZ/6ZWt1BMwyp+UTjoRXy9NzHdFfwPNh5iCj0krYq4drWDa2v0t
 1dJxCTtBKzm7JFLvAGYyGe54NNYkpmb8jqDoCbg8enDgwg8/bYEeUThZzyLrqkBy8ulf5xFlciD
 dl8dRK4YNvbKsecqKyFQKMxDwkaimQClFJMjYdCnt1soXa2IDPhaG0KpghkyRsqzr8z3QvGtcf4
 6azPs47HtDG20wJooXkwBhTLHDRUmSn4EFWACWbzFqIudSX87DUoAwN8Uw3Y5o+MOWYKWPAEyAn
 HavxLJHMUYq60SRUl6YvbaVuruUN3n+K8juMHp5W4ecfQsMGCw6LPAVjnCcf/MlXWKAY0H3Wvnv
 Kg36HZd1zDXd4PmTbpUAUAoFDYQR8UdmCSl6ja4lISOinG1WTRSgD7S9FIN3cU+gMwDHe3npOEO
 qbKDUSDH4Wjsj
X-Received: by 2002:a05:6a20:10d1:b0:3e2:86b6:9bf4 with SMTP id
 adf61e73a8af0-430dd31dd1emr24371587637.14.1798563677878; 
 Tue, 29 Dec 2026 09:01:17 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce41d34fc6csm22173201a12.23.2026.12.29.09.01.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 09:01:17 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: airlied@redhat.com,
	kraxel@redhat.com,
	dmitry.osipenko@collabora.com
Cc: gurchetansingh@chromium.org, olvaffe@gmail.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 simona@ffwll.ch, dri-devel@lists.freedesktop.org,
 virtualization@lists.linux.dev, linux-kernel@vger.kernel.org,
 Wahid Khan <wahidzk0091@gmail.com>, stable@vger.kernel.org
Subject: [PATCH 3/4] drm/virtio: release the suspended state on unbind
Date: Tue, 29 Dec 2026 22:30:48 +0530
Message-ID: <20261229170049.3268035-4-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229170049.3268035-1-wahidzk0091@gmail.com>
References: <20261229170049.3268035-1-wahidzk0091@gmail.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

drm_mode_config_helper_suspend() keeps a duplicate of the modeset state in
dev->mode_config.suspend_state until drm_mode_config_helper_resume() uses
it. The state holds a reference on the drm_device. If the resume fails
before that, unbinding the driver leaves the reference in place and the
drm_device is never released.

Drop the state in virtio_gpu_remove().

Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support suspend and resume")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/virtio/virtgpu_drv.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.c b/drivers/gpu/drm/virtio/virtgpu_drv.c
index 1b5ca5e3ce1..b16020cd252 100644
--- a/drivers/gpu/drm/virtio/virtgpu_drv.c
+++ b/drivers/gpu/drm/virtio/virtgpu_drv.c
@@ -142,6 +142,15 @@ static void virtio_gpu_remove(struct virtio_device *vdev)
 	if (drm_core_check_feature(dev, DRIVER_ATOMIC))
 		drm_atomic_helper_shutdown(dev);
 
+	/*
+	 * A failed resume leaves the state saved by suspend behind, which
+	 * holds a reference on the device.
+	 */
+	if (dev->mode_config.suspend_state) {
+		drm_atomic_commit_put(dev->mode_config.suspend_state);
+		dev->mode_config.suspend_state = NULL;
+	}
+
 	virtio_gpu_deinit(dev);
 	drm_dev_put(dev);
 }
-- 
2.56.1

