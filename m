Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DB07606A335
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 19:43:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BxQsz7t0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7B48010F36B;
	Tue, 29 Dec 2026 19:43:39 +0000 (UTC)
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com
 [74.125.82.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9BE3910E88F
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 19:43:24 +0000 (UTC)
Received: by mail-dy1-f180.google.com with SMTP id
 5a478bee46e88-38d03109f4cso1395663eec.0
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 11:43:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798573404; x=1799178204; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Oc+UQq5uBf/7HNxX/MAMkojUQEnELRXfWYX5hUZaSZ0=;
 b=BxQsz7t0NnqMpWOMwZEo+HrV7QkVU2pW3eKy+ZXsrQ4couRkdWZLVGUA0rcKnqJSNJ
 GpURvvU0VS7AKKhr2BSJNB6maHliMdYVOXiLHG6FFqidC/8XetwK2sinsHcOaEzzCM3g
 KiS3AJYbxYbe00kk6QFzglHZLiGhlKD6bHKqV7dQTW4iL47Jca5TFD/OLnTokrr032No
 HOVfDeaqRxOz8FEXR83RSbqSFTYoIVAtaIpWWwgBMR7YHbcsWIfGP6mEYNrhrF5zCKPZ
 Xh4Ty31X1icoVnuGVGTSVqbj6uu500KsgiBd2zpmlgdf1mJcsDXXDBoIt+9p299hCSml
 GwQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798573404; x=1799178204;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Oc+UQq5uBf/7HNxX/MAMkojUQEnELRXfWYX5hUZaSZ0=;
 b=TvQ34iqSV9Z7AjqhUZ6trN6uAGIYsCpl2XOtVKuTQfvZhV4IvoBJI4SZss5EtpKLzm
 eXY+KXywzsYDmfdUFf1b4TjEq0Q4SGzeKbu7vDkdKcuKjqQfZstpl7coQ6an4AmB6dZ7
 XepnjhVcu08IfIrmGlpVnW16hOA/ZlKNGbq2fvWPRCO3PWdCzDdJ7KDGCcS8DGLobjy4
 rclU283Z1svMQ93kP+n8quhYkuBG411zI06yRhadIGcARpkPfF1Z7LtZGt0nW0T9BXho
 ZFQknQ/rzJlRhTjeldz33o/+IVuGAPlIcVH5QLHsXpmtmzvMBm8DfpITgS2Z0J+YAESC
 6WRQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHm17o3L3oZBK8PL/IHMh0bHizo5z0io+ZLWkG0RnrtGBZztUF8DZdG9QPZ6q18D6rntlfcAlRmmE8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGYxSEdzgnSHEKSnrZLMstsYTdySzQhkeD4MlGcqfYG/dmmgmzi
 aDYXTPZdzXuZx3pWyRsN405q61QH635/KTA80wuMPLBGiPtAoBo0T1Wi
X-Gm-Gg: AZFdTZdoI648fTLIURjzYidunVHFt3ZGIoRnkav96NyAEYN1SbS93917ZP0jfOc7lxk
 wLvLkw8Xkp6FiCQfp9zBEbAQ4XaAxbmy763S4ba3TvG/3qErJ24K8eshlgtwcg9c8HfcChB/Y5l
 DJHRl+7B/LORupstPNuOc1CWyDWV7I9ljOW2vtGcU47FZB/53JyDXM+kYrCay3Aym9s3u1CBRUY
 768Dd9SOc+NgvM2/gEANG5IkUJQ2vYk4VBeHzhOILLcYxn5/NCh1MdX1WrQfEwQlQnHCvnpNsu4
 mNp1rcX2bcAoUi5bhPZFC0mGh0WLnxwTUBZ2lKfVyMH2oOD8uXBFgm/9uQkxnHGvgZR0wbjNjYU
 EPdKq1eVc/xzPpOsAp/rWkfr6UCtWQicA5foVsH0+VM5vjxoVxuV2+tjaXokOZ0AVzNWEM4GZ7V
 DoPLP5if/Z5Lp/c2lc1oyjuB6XG++6JVI1RH4ZciMaM/8VxereDHB4og2cOqia+EvF6UOdkrc7f
 Bij5sycqIrdyNFgZhB88mgeAsxGMy3hn0baptAxedgWlXALIzzzVw5kqQkwnN+qPOtMlhbPO8mq
 KbIAXdPwfptHU/dZe9LDbgp+P1o6qfpx5QcHgwUmVzoTUhxDRl+ucXhDeqTEAjZTDB4JaSRcIL/
 SslH2cPUonhLd
X-Received: by 2002:a05:7300:d709:b0:386:b089:3520 with SMTP id
 5a478bee46e88-38b182e03c7mr32934476eec.19.1798573403751; 
 Tue, 29 Dec 2026 11:43:23 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d38c24c0asm38169039eec.18.2026.12.29.11.43.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 11:43:23 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: airlied@redhat.com,
	kraxel@redhat.com,
	dmitry.osipenko@collabora.com
Cc: gurchetansingh@chromium.org, olvaffe@gmail.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 simona@ffwll.ch, dri-devel@lists.freedesktop.org,
 virtualization@lists.linux.dev, linux-kernel@vger.kernel.org,
 Wahid Khan <wahidzk0091@gmail.com>, stable@vger.kernel.org
Subject: [PATCH v6 3/4] drm/atomic-helper: release the suspended state on
 shutdown
Date: Wed, 30 Dec 2026 01:12:58 +0530
Message-ID: <20261229194259.3341229-4-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229194259.3341229-1-wahidzk0091@gmail.com>
References: <20261229194259.3341229-1-wahidzk0091@gmail.com>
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
it. The state holds a reference on the drm_device. A driver whose device
fails to resume does not get that far, so unbinding it leaves the
reference in place and the drm_device is never released. virtio-gpu does
this when it cannot set up its virtqueues again.

Drop the state in drm_atomic_helper_shutdown(), which drivers call when
they are unbound.

Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support suspend and resume")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/drm_atomic_helper.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/gpu/drm/drm_atomic_helper.c b/drivers/gpu/drm/drm_atomic_helper.c
index ccfe3840d50..e0bffd56e79 100644
--- a/drivers/gpu/drm/drm_atomic_helper.c
+++ b/drivers/gpu/drm/drm_atomic_helper.c
@@ -3694,6 +3694,15 @@ void drm_atomic_helper_shutdown(struct drm_device *dev)
 			ret);
 
 	DRM_MODESET_LOCK_ALL_END(dev, ctx, ret);
+
+	/*
+	 * A device which is removed without having been resumed still has the
+	 * state saved by suspend, which holds a reference on it.
+	 */
+	if (dev->mode_config.suspend_state) {
+		drm_atomic_commit_put(dev->mode_config.suspend_state);
+		dev->mode_config.suspend_state = NULL;
+	}
 }
 EXPORT_SYMBOL(drm_atomic_helper_shutdown);
 
-- 
2.56.1

