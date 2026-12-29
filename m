Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E0F606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 22:52:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oaUCEXrV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7A15810E068;
	Tue, 29 Dec 2026 22:52:16 +0000 (UTC)
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com
 [209.85.210.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A9E5B10E068
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 22:52:05 +0000 (UTC)
Received: by mail-pf1-f179.google.com with SMTP id
 d2e1a72fcca58-8e647b688a3so3576953b3a.0
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 14:52:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798584725; x=1799189525; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=shQF2plKHZZxamtKdNkliVfauPF77pUQESceMMMsyRA=;
 b=oaUCEXrV0G+y/UC9WaL0NLG7G2wIDoTVdQyifphFwnXZ5xpyhgeDQxFUb8kHhLEbQm
 rFYwCxHI/D4ozg0ZVFs5uhV+7VmRfRSBnPtFkxQwZ2T6Ree1l4ak7WEbWs3DBAzISQqT
 Y9Ru1+VtPyIaPCADnxe2+OBsRskYbHAiom75SL44nOW90WLB8yj9103GObw3xdVei3qq
 RrznwTA2+6IRT/NYinKPcFY66REGxXq5iB61h6mZmrRa9FDA9ctyph+ZSVTXFeP5lBSN
 r0vc3hs54OsT6TGoSjUzo6My5fSd/YMctcFbJgjcCNdRk+1vsQLjfFpLhtbG2EUL8dJ0
 KvNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798584725; x=1799189525;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=shQF2plKHZZxamtKdNkliVfauPF77pUQESceMMMsyRA=;
 b=iTNMAcZoc9IWf5oma92KHl1K1oNj4ZlyDIcnkZ5bP0IguAFpoAKHFFrFhT58r09fpg
 Vi/U/tKHxvhztjMuCe4p5bLRo3EEj2LtWYDtIAX1i/HLuAA+mbsbJ4LJjD9QuPoqREjv
 cgwEYDkX441YRdDN4YQOazbXq91PLq4m8/y1OLjFVW/cddW5YdcWf6JqVU/lowBxBzbL
 053XwWx1E4bIVaoNU6tV9pa5KEj0aUK9Qpu0fxvAbYO7nctEFo+BlG0m7wwHqOfglHYt
 GsjqCRVAwVymyCwJI4LPq8AjsDSC1bTqJIpr9EklWhPiqN1VSejf0KU3KDmzTEEDwlHP
 CZVg==
X-Forwarded-Encrypted: i=1;
 AL+hErH2jl+/CNebi898fJr0qKNS8+8HgYf+Fw5a+io8CeS8CCEXo5b0oIKLEllgoi+cL/jmBjDFSG6ySjM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHjDPhJpMomBzdSWmlIaMuPlCXY4g/aTbBVTtCykRUkEaoSpCVN
 Ip9s6JMIjtz1HLuZrZ8CzhAeKbEkMswT8tBq7KcxQztgyuzTJoJ48TTI
X-Gm-Gg: AZFdTZdCT3P9iY/Uu69qrNE+rMjViyI1pVuRMZqhQNRVy4ky6A86i3ikcwCgOuGxvI4
 QylDFyhHwp/f8Alev/DvTIoL6ILIwm7zI1ERJmQ0fi/tZTzYsrFaKZfPR8cYM6BXqKPZ2jvfRe4
 /QYAPNmqkutttpLQSOY/HapDgJhx2sDTBmzkXWnOB8Yu0JbV5IgOAuquoSwnH9GVOEBwzcHYQgZ
 bJrJyEbi4GPwNjc+eJo1C1Lhq7fsGuX0z7EolZqXbFvguczqaqLguTZcio1bVx5LTTvhz9eJ5nF
 EtFhTnVmX+wr7jihrn/fdsw46hyXTkTHJYeTn92yIR+s/GttUBNhVjJhpbrzMcvkPZOg838r+W1
 NGUI6ktl48WtZmSv6eZTtZ0928Kca/dByp1U7ASm9dzReBLV6RZIlJt5fnLhf3pOAkSOGJKShZx
 jXrurTgSuZNRkzOKfgilRxm9FOW0DPbG+VLcgqEWdKPPsYXYC0KTpsrEFhCAfaCGLc6qbAsb2+S
 uyTvrikIHeiIYJTLUGicHWFMje0xdFfWJRW39k/nEOi5oK/7F84ubsSKHTy9vaSESLUMizfFl+Q
 WPZZZKA/x9Gh7tuf1q9p3aFOS+Jh/c9RjrMYoZ2Di97M75Iet01GMkXK6PyHiIliHkCDLpKKQt0
 GEt2ADAs5Tqci
X-Received: by 2002:a17:90b:5346:b0:3b0:a7b5:c044 with SMTP id
 98e67ed59e1d1-3bbbaead3b1mr12266853a91.1.1798584725008; 
 Tue, 29 Dec 2026 14:52:05 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb9190443dsm47483088a91.3.2026.12.29.14.51.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 14:52:04 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: airlied@redhat.com,
	kraxel@redhat.com,
	dmitry.osipenko@collabora.com
Cc: gurchetansingh@chromium.org, olvaffe@gmail.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 simona@ffwll.ch, dri-devel@lists.freedesktop.org,
 virtualization@lists.linux.dev, linux-kernel@vger.kernel.org,
 Wahid Khan <wahidzk0091@gmail.com>, stable@vger.kernel.org
Subject: [PATCH v9 3/4] drm/virtio: release the suspended state on unbind
Date: Wed, 30 Dec 2026 04:21:38 +0530
Message-ID: <20261229225139.3461470-4-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229225139.3461470-1-wahidzk0091@gmail.com>
References: <20261229225139.3461470-1-wahidzk0091@gmail.com>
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
it. The state holds a reference on the drm_device. A device which fails to
resume, or which is removed while suspended, does not get that far, so
unbinding the driver leaves the reference in place and the drm_device is
never released.

Drop the state in virtio_gpu_remove().

Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support suspend and resume")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/virtio/virtgpu_drv.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.c b/drivers/gpu/drm/virtio/virtgpu_drv.c
index 196003a57a9..1eb8154be0b 100644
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

