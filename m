Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02176606A335
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 20:52:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z8E6c2DL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 59B6810F8B9;
	Tue, 29 Dec 2026 20:51:54 +0000 (UTC)
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com
 [74.125.82.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 64ED710F8ED
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 20:51:33 +0000 (UTC)
Received: by mail-dy1-f179.google.com with SMTP id
 5a478bee46e88-38adaf3b69aso7057678eec.0
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 12:51:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798577493; x=1799182293; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+yU0Pc/qXaUXRBBNyYaoqPh3kaKkcxvyFVFVN3FT0Ec=;
 b=Z8E6c2DL622tysCluMnzd5qltQJ+6r6VKt0e19knz4c4+bo/QLe/0IVDZZzNV78yyU
 db8LbX8Nn/OOBS5Y1Up+Wt8Lc3Qx27XpBC1i83hnk96EM17YdSptb9p5DxbF7lEzYzLw
 5SOCKvKqM+Igw8ONAQ/XRVWS+U0d59HMZQMoX9ef4xD5RqIthuXWFGuuCO3zhIkQnna8
 WyyxMVbHfmd/tibWnxeLU8S+ZkmazVvFdI3PmNkhmq68Tj/5P9oXeAdB5LtRUZ008F0k
 tQCbQMsdKvPAVUw4hmQxsuIk5ve884nwr4jJqsPz42QuJyRZQCjnvVzLNSknEz+UgmzJ
 20FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798577493; x=1799182293;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+yU0Pc/qXaUXRBBNyYaoqPh3kaKkcxvyFVFVN3FT0Ec=;
 b=MQSGoYNSSoh+oWnr0BspvLctE0ijlKkrrsjw6WQToqGQtJrMuOY7ZRqBGzA5PkRK7Q
 2AOH90E2O26X50pEU8N+I1uxudC9sisBxcUHeIn22AsT4HWYNPVYgiZhJhDEDzxWyjQb
 KMtqIqgQ6g44X+HUAAtg6XEFIEGusqDrpe2HZ0OgbJh7I8At+BE2Xu4NRvuiunIZPGw5
 T3YBYl/lM1cKYeoI08eGTZJsiSTgjKRKwRHss4YrkcmptYXM+aTDJfK1qhCbTQNndxY3
 W3O4Az5uW/qKwqTV0wPZgdFrx22RbofWaO5+5dN7jOI2Eeor8bLvBW8vUYcUCf1p7Vsb
 HfXQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEsmsJQZfC+e2z5NSIyqMhMF3c2ESOnxqgY6yYdM/fjnSl5kUZ5g8TZH+RfFCQVljy5yVRzTO0yFKk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE6XlUv6Z6GpuZQzQmXo8AwqkI0IhXsyj9kbEbCAJdan4ipDbY3
 up57c0C2siBxMlcckxwaDZeinttuGu4avrvzVAQxab68md7e0U4tOPEQ
X-Gm-Gg: AZFdTZcIexbC48mzSucJr5/pLv1IYqzerHY7VoDdunEXkcRx2Gh1ZtspSETrjiXW7eZ
 eLFZwPGwe1CqIy9hY4LaXv7ddhh0z5nB/F2p88zE3krGI7/iIRFZZT2JHI6vgqG+p7XBFaztdpf
 vs8n1yx/rjngo2uiKHI7DfqbalxIDqNXlvWMUSNlicHXNRvUh+WDWiUUeEEjDAHEw4l6srxuOKV
 X+I1nOXgWg2wkMLxneAGwSl7uWE6LR0/x2nO7mbap2zfhrQRfAhYyMNgfCUr0xjkT5n8Be2eVlV
 Aqdvy8h7qNPAMtN9EfV7L6kx56xj/A3Q47GwMm24vTZwUe+O4ayEdiglUOOh4giYLhl4cLlhtHl
 HxVy84ahEckYN/bLiMJfm++F1TuLaB/NdGTQrIqkWjpEIJ0sTx4evTpuj5sYuhx8o9h4oFYhLqf
 ZXRg5loTKfGRqtXb4eOUIHB2z3VfF5+6iq23LtiAmvhghB8nDuL0dkB9XJLUN3gG5VAjZ9C9XYR
 afAduAgpTqcjUceBrFn9Q0WyJjYm8oeCLlgu40cKFlXET6uM0aQ3Q5gtVUzjmMf5rYznw5Pi0+V
 QiwgZ7w0p36rpwqcYv0OBcjxw39lV+W9qfqeKsD/jI5u3VGauxInbU5n0CCNk/WcT4gM8g5flE4
 9HfTPUqK9CGJ5
X-Received: by 2002:a05:7300:2d07:b0:38d:1577:6877 with SMTP id
 5a478bee46e88-38d15778dfamr28570734eec.12.1798577492501; 
 Tue, 29 Dec 2026 12:51:32 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d3eff0d06sm33117185eec.17.2026.12.29.12.51.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 12:51:32 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: airlied@redhat.com,
	kraxel@redhat.com,
	dmitry.osipenko@collabora.com
Cc: gurchetansingh@chromium.org, olvaffe@gmail.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 simona@ffwll.ch, dri-devel@lists.freedesktop.org,
 virtualization@lists.linux.dev, linux-kernel@vger.kernel.org,
 Wahid Khan <wahidzk0091@gmail.com>, stable@vger.kernel.org
Subject: [PATCH v7 3/4] drm: release the suspended state when the device is
 unregistered
Date: Wed, 30 Dec 2026 02:21:05 +0530
Message-ID: <20261229205106.3376485-4-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229205106.3376485-1-wahidzk0091@gmail.com>
References: <20261229205106.3376485-1-wahidzk0091@gmail.com>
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
resume, or which is removed while suspended, does not get that far, so the
reference stays and the drm_device is never released. virtio-gpu does this
when it cannot set up its virtqueues again.

Drop the state in drm_modeset_unregister_all(). Both drm_dev_unregister()
and drm_dev_unplug() get there, so this also covers drivers which do not
call drm_atomic_helper_shutdown() when they are removed.

Fixes: 4e076c73e4f6 ("drm/atomic: Fix potential use-after-free in nonblocking commits")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/drm_mode_config.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/gpu/drm/drm_mode_config.c b/drivers/gpu/drm/drm_mode_config.c
index 0d814424c69..c7680061ffd 100644
--- a/drivers/gpu/drm/drm_mode_config.c
+++ b/drivers/gpu/drm/drm_mode_config.c
@@ -76,6 +76,15 @@ void drm_modeset_unregister_all(struct drm_device *dev)
 	drm_encoder_unregister_all(dev);
 	drm_crtc_unregister_all(dev);
 	drm_plane_unregister_all(dev);
+
+	/*
+	 * A device which goes away while suspended is not resumed, and the
+	 * saved state holds a reference on it.
+	 */
+	if (dev->mode_config.suspend_state) {
+		drm_atomic_commit_put(dev->mode_config.suspend_state);
+		dev->mode_config.suspend_state = NULL;
+	}
 }
 
 /**
-- 
2.56.1

