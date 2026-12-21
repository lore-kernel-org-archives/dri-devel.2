Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93DE4606A33B
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 15:58:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hIne0+ID
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F2C5E10E33C;
	Mon, 21 Dec 2026 15:58:06 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9F3A210E33C
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 15:58:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797868679;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=pSSZ9kaWztoZJ2pNHm4o0mlJm5woJHTgFDY/3tnHlZ4=;
 b=hIne0+ID3Q3j+QMP3Wp8t2gmSKcOyZ+4vS2985FEV9jKjgPosMZricAFbG0AMJl8rEnKIP
 CvTBbuPLBPtvpEOcYp+T/6VlBlPamLsJcBTICqNEMneH1eJnQcxz0WTBKI5rtcEeCqGlq6
 nbhZ21qqvgkBI1XcnYMkRhJi95XMZO0=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-613-JlvprXhnMGStT0BUqiSIJg-1; Mon, 21 Dec 2026 15:57:57 +0000
X-MC-Unique: JlvprXhnMGStT0BUqiSIJg-1
X-Mimecast-MFC-AGG-ID: JlvprXhnMGStT0BUqiSIJg_1797868676
Received: by mail-wm1-f72.google.com with SMTP id
 5b1f17b1804b1-4bba5f21b85so2081165e9.1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 07:57:57 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797868676; x=1798473476;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pSSZ9kaWztoZJ2pNHm4o0mlJm5woJHTgFDY/3tnHlZ4=;
 b=HIC+fGCNdtDa2EXP84mO7GZIdASC1xPAm0At9D/Jy6o2DO5PCB/Y8nwdJ1VtjKJE6m
 MvenrV/L3ZtsWp1RzdwUrWYHUxjFqkahlD0vijNhkeN3ZrkG8MRgiGo6uMcUbK77Q9ND
 CMBx8106HNQVmxB1OCcEc3dotg3GuF54BgDgKYZMRbrLbzatCsvmJ79AR9V071kk72Ll
 yOtM7YjxMf+tQ8VJuyzDBRIR4EaRh2AhGyiAg4YM1vZKKOuT87tEowLd76nwOIPFxml9
 noX+zpvAlRz6PCmC4KmljythZabscGnduQOXo8TckoTEgHgZTdID36Sf9+UQafoNmHHp
 QhgA==
X-Forwarded-Encrypted: i=1;
 AL+hErE94CZrjvmoSIFzaYTMw7VOS5oxg5IzL0bWZhYFCYkRlva1HKQ38pMjwx2lXj2vUyZAHse4+araHvQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGVAXJf5ORLUNx/l027p4mSyUnG3oBn66sH4SkOFL0/HjaSzeso
 6pZxDUDflqU0PNeHeQAVa2zXa3vQ5VJW8tx8Jb6ajaW0unJxNmjposeCLRZJ78Pc86AxYWpI23L
 jKdDIz61UuxAmCl/bpc+4FqbFYS2B/vPAr5b66o0vqZiWm85IPwPMVNRaKOm91BGJCtjaWg==
X-Gm-Gg: AZFdTZc2dnEqmEoFMFJWx+vDeKcrqZ1UFfiAGB/aoEEiJmTCYyNgKMtA3RSeykOZL+8
 lAbdBQKOZOSK0qkh2GSfF2EWeIQKEGbI0CmF+GjgLmYdOkDds8HNaCMiztDWzPneI74PhqADnpQ
 EvJU7IN0CLJd4prSLkgW3nQ5wRQzc4eDKBdsswCakG+8iIrP7iOIROb99r+mYraikfqrZJIhOld
 5AXaD9tr60VzSBOIBC/IPKdBy6gi/OujqY0x0sUqDAGF01ykf940UCT2H19IgbkmJv9fvbHvo4C
 TEz7du7d2hWPDn1C6XvsHrsfP6ZggOg5NTdgJuqulSadpb9WPQKykagaFLQTChFzWJ/2SbatPgL
 L4uh6wGM8Oxu7BxlOo/nHyQCvTV5Gi+b1wdehS7zTV+2JcOupYbD16f6Xr+aOor1ZjNSKu72Jgd
 XKpHYH1ySq
X-Received: by 2002:a05:600c:34c8:b0:4bd:ca48:ad9c with SMTP id
 5b1f17b1804b1-4bdcce21ac9mr9627235e9.1.1797868676277; 
 Mon, 21 Dec 2026 07:57:56 -0800 (PST)
X-Received: by 2002:a05:600c:34c8:b0:4bd:ca48:ad9c with SMTP id
 5b1f17b1804b1-4bdcce21ac9mr9626635e9.1.1797868675762; 
 Mon, 21 Dec 2026 07:57:55 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef09175d53sm19030132f8f.56.2026.12.21.07.57.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 07:57:55 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: linux-kernel@vger.kernel.org
Cc: Albert Esteve <aesteve@redhat.com>,
 Javier Martinez Canillas <javierm@redhat.com>,
 David Airlie <airlied@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org
Subject: [PATCH v2] drm/ssd130x: Use DRM_SIMPLE_MODE() macro to set the
 drm_display_mode
Date: Mon, 21 Dec 2026 16:57:47 +0100
Message-ID: <20261221155752.2331589-1-javierm@redhat.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: e_3OlhKbSsFUz4VOZok2iJMD1wifu5A4lbXN3DarYS8_1797868676
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver is basically open coding exactly what the macro already does,
so just use that instead. No functional changes.

Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
---

Changes in v2:
- Drop helper function and just use a compound literal assignment (Albert).

 drivers/gpu/drm/solomon/ssd130x.c | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/solomon/ssd130x.c b/drivers/gpu/drm/solomon/ssd130x.c
index a6dbefb37b2c..25f5bf795bca 100644
--- a/drivers/gpu/drm/solomon/ssd130x.c
+++ b/drivers/gpu/drm/solomon/ssd130x.c
@@ -2135,18 +2135,9 @@ static int ssd130x_init_modeset(struct ssd130x_device *ssd130x)
 		return ret;
 	}
 
-	mode->type = DRM_MODE_TYPE_DRIVER;
-	mode->clock = 1;
-	mode->hdisplay = ssd130x->width;
-	mode->htotal = ssd130x->width;
-	mode->hsync_start = ssd130x->width;
-	mode->hsync_end = ssd130x->width;
-	mode->vdisplay = ssd130x->height;
-	mode->vtotal = ssd130x->height;
-	mode->vsync_start = ssd130x->height;
-	mode->vsync_end = ssd130x->height;
-	mode->width_mm = 27;
-	mode->height_mm = 27;
+	ssd130x->mode = (struct drm_display_mode) {
+		DRM_SIMPLE_MODE(ssd130x->width, ssd130x->height, 27, 27),
+	};
 
 	max_width = max_t(unsigned long, mode->hdisplay, DRM_SHADOW_PLANE_MAX_WIDTH);
 	max_height = max_t(unsigned long, mode->vdisplay, DRM_SHADOW_PLANE_MAX_HEIGHT);
-- 
2.56.1

base-commit: a6ac56fcde885c92659d3d5061b3eecb5d284af8
branch: ssd130x-improvements
