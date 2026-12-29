Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58531606A682
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:43:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fR8L/wjX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B570110F362;
	Tue, 29 Dec 2026 18:43:17 +0000 (UTC)
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com
 [74.125.82.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 20CF810E983
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 18:43:05 +0000 (UTC)
Received: by mail-dy1-f176.google.com with SMTP id
 5a478bee46e88-386bd881d39so10440652eec.1
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 10:43:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798569784; x=1799174584; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=v2A633SkHX3D+x9Mwx2b9jF5JFB8hHitNl8bhW4q050=;
 b=fR8L/wjX/C3Z5r9DKGgE6zA7WJyf8URWNQvH2jOYCZAXs0FOTPTVrQ2u9rnULz7bkH
 9B5uKOc5NiIrBjlPUh2JjhCKEVFkPFsBWysV4bqCGrLYm7bqx4PYo6ftKV6hkEseFT+D
 Jbn707SE4J5b3fNcCxKvcFXGF6lrVNiP/6OmNR/42gvY+GxuYsmECwZX6WvCn+yhqo2g
 Hk1IAdAQU1Q560W1NX31ziw7P+iw6T/Fp/UNPJY/fWt7hzg2btwD9ucJmsCzYaYfxnlE
 D6uTB+1RFermzyrdwjfQx7LmHP6hIqpRnojIWmEUftDIze8I+y/7Tgb+OLq/biGoqcfB
 opiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798569784; x=1799174584;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=v2A633SkHX3D+x9Mwx2b9jF5JFB8hHitNl8bhW4q050=;
 b=jLQtApW/bHmM3UMIWN9hac36p5afBCs+meg9B/8o2brdPukzfk27rAkPPbrS0/jWRN
 ZEbX2Yff8vJLJiopvcT3jR+rbw1s6zrKSeaMquYQBOfsNiQgCVYLE7R+4o4VFrfMVygL
 NBZVMLkSL+52J/9uJVHv22EYYR29k5eRDOxd/jEq2ASog0OcpChvUYfppDrDv+qeuS0J
 P/t7GMakwRA9tKcBl2rZX6RcuN7sS4ZuadnWfcL3/3bowEskty9xfG4uGtSFAXFldqKU
 0ybfsHTiJVG2nauhLxioNFmurm3B3fcvDYcF/6CZtgvv6yhe7UsxSkVQeDsZEB6vTPn4
 O1Fw==
X-Forwarded-Encrypted: i=1;
 AL+hErEsYxgZGq0U8Z02lV5PySGWKkynxIfXXR4CIE2k9sLbwU5XurONieZcs27GP4We/Pu3SwZwU2NhUUE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEZAL+N1QNU/Z3q7RHGeKPPvbb3Krp9Rl4M9uVX9kM1Np94BHae
 HpCHu0RohgW23+UEqyy/GxlqoGhiT59em/gfydJC8ZAQK0rjfA2ht9GH
X-Gm-Gg: AZFdTZdLM7YeRhkDn7Dd/HBIRvaLaeq7TCiTCtcXSUSipkfxt/kLpBygKkB5+iF+jDj
 CllUCtAR7IdXlQzzqhtybPLcY7bWhK0fNnSH3k8mUAOmZJlgVsPzTlK/Ivy/kUtmKsZjFE+2ZjF
 w+2XLMCdIri58EJQCRs+i/Wkj86xYyWgoJbKDO8wPynq80TRVC/kT366OQusSS07IsfFc8My759
 lC0Dor9w6DefuzQCySoJ8ERar1slgBrpOhCq59gb0cBoRsIhDGU3G0MKFKB9pqLZDrbH4w5hQLa
 ixH4LcBvLpworuZG74PNngaZQQT0TREav1NyuhDjIat4BtoaCZtonb+NKO+FG5kuReQK06NLI+4
 EqeLLI11V20A6yheavaKyfAufzZyGVr5Wm8IlG6hCekDEKqSikGQkfklko9NiBQ92d2mxfy7Z3y
 dnTLslITfDT4Shn2mlun+ZpUFLOcNjRLco4YEMSIwoRWLjI7L/3sOKcR4BwoGGqM4dNDK7maK4H
 p53Z+jw8krtJKAuyjEhxuUlHSNXQLUExMklSwscukypmCoZyhz3oBkh5jUF0PXdNYBZjWal4jXM
 t+tCCb3A/nTm1gU5rvNdpNJIOF78IYFL7AcEQmFu72MZ+6hvcGpQPWd3Z3BUFGeduEJXJBMImMt
 b1ehbRwNwGoAH
X-Received: by 2002:a05:7300:1913:b0:378:314:4042 with SMTP id
 5a478bee46e88-38b27893b4fmr37570719eec.14.1798569784219; 
 Tue, 29 Dec 2026 10:43:04 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d4f4535c9sm22381291eec.5.2026.12.29.10.42.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 10:43:03 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: airlied@redhat.com,
	kraxel@redhat.com,
	dmitry.osipenko@collabora.com
Cc: gurchetansingh@chromium.org, olvaffe@gmail.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 simona@ffwll.ch, dri-devel@lists.freedesktop.org,
 virtualization@lists.linux.dev, linux-kernel@vger.kernel.org,
 Wahid Khan <wahidzk0091@gmail.com>, stable@vger.kernel.org
Subject: [PATCH v5 3/4] drm/virtio: release the suspended state on unbind
Date: Wed, 30 Dec 2026 00:12:36 +0530
Message-ID: <20261229184237.3310076-4-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229184237.3310076-1-wahidzk0091@gmail.com>
References: <20261229184237.3310076-1-wahidzk0091@gmail.com>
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
index 09b0d1bf5ba..969cfb0a7e5 100644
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

