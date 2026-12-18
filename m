Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2C00606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:46:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JojMihm6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 05B4D10F214;
	Fri, 18 Dec 2026 14:46:52 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A9A7E113766
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 14:46:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797605204;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=3ChD9PcM9P1yLZywljeGHUlOwhpiX1ohdOdjfWM76kc=;
 b=JojMihm6X+vtOrTIwUWe1y8gbJV/7i148BmfPKdFNkJeRc63Wk3PIzZqj7uQErW+1ukVHP
 FH/ZRAVV6BUJ/cZ2Gf6CdfltsNbYoPc836lnwl1bujbV0JhhLShx5yXga8YwwkZBqsq7ud
 cccoh8DcrM6wDOtaLED2emKWeeeAr80=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-511-52rJWpzmPQWpurfrh4nApw-1; Fri, 18 Dec 2026 14:46:43 +0000
X-MC-Unique: 52rJWpzmPQWpurfrh4nApw-1
X-Mimecast-MFC-AGG-ID: 52rJWpzmPQWpurfrh4nApw_1797605202
Received: by mail-wr1-f69.google.com with SMTP id
 ffacd0b85a97d-490c1867460so1339825f8f.2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 06:46:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797605202; x=1798210002;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3ChD9PcM9P1yLZywljeGHUlOwhpiX1ohdOdjfWM76kc=;
 b=wHZTzcPDKZSm6VIBB92HPckPE7O/7IO5YKHzbarljxx9RNM4WdN9C/32dOK4gZ6fVy
 ZUBypcKobREnrgkEcQBblFjbkxlDDLflYVsx7lk2iNGMyNZCNON3dDulIsdTTCYtBR8w
 3a6EDnnCy+3Dsa3W3LVGbA8hEcew4/KfWhTfY0vEcxKfOtU0+5x5npW4//uOxx2Xj6w/
 9hwYWPCH3Gj2igqSHO5tcBDshG9dnDfRG/JuG8MhtAWqTZtOou+2rtXWZH70f58C+2ye
 utMuuNKAsx+Sr7wzUrZv2Uom+4rWdkrVi+AY429Af1LjRRRn0gVd1/N2U9beriRCxQ+g
 mDdg==
X-Forwarded-Encrypted: i=1;
 AL+hErFikQ32E/1ASfKnl8O8R7+nBBM+NkNU7+JyQVZY2DW/4y2KRi3qVnuMKEhw5zl+e/+OFAShqrf5PqA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGYjbNxQVqyXp5HRh/0yfVKUiDveXiFK8yD6gH2Pw5hLmbKu7T3
 rlBTOO8SOW4evMGrQ6gtcE7Tej2mMx90U+MrQvEmPlV0gyEZVemmF2qnQTTzX2tEDsN38bdO5jC
 uyUlJByeb/RFMVOkOFyYZEhzzWNizmaXX/mgasQvcvMYywpi8Eu1qjAyiA0ASoe/0I4IW3g==
X-Gm-Gg: AZFdTZdYDo5+WtAolNFuW9TSjdRAuH56kcXFm/MDHSE+tzyD6UbbFgGUX9B7EiSS959
 IbyhwWz170UUkPD9f93wZejDrmp7YdKDHe9TpfG4qdkx+hsWXE/DFtWF2OGs3S7JtKdDRNghhFc
 JHpg3onflAQxnqQqXfMT5sIPFLRINLhpeayRZ1iBVbO28Vb0Kr9jBuUcWRbZnD+/dofIo56fzlH
 8gDdyZQKvbikfTN9ExyShEBMAJUprToSIauS51UCF7d8tHcoihOSll9sc37zLsMTn30O5lYnFp2
 CSgwTWQckQZirWyUDKKjvGdG03ToR81PXb3R84Hb3uH/9spU+uaKQHZl7tt+qINXaq2vWB8UVje
 +6BRXLwciOVNN/50yF39ZBVQEf1TOxQEdOtKKzjWOYjrGo8xTXxrMTrIo3g3ui9f5MuWHU3g5Zk
 GffKGGXEnR
X-Received: by 2002:a05:6000:45c1:b0:4eb:3620:453f with SMTP id
 ffacd0b85a97d-4ed71e2ea40mr2981012f8f.50.1797605201572; 
 Fri, 18 Dec 2026 06:46:41 -0800 (PST)
X-Received: by 2002:a05:6000:45c1:b0:4eb:3620:453f with SMTP id
 ffacd0b85a97d-4ed71e2ea40mr2980963f8f.50.1797605200950; 
 Fri, 18 Dec 2026 06:46:40 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5c573sm20365057f8f.22.2026.12.18.06.46.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 06:46:40 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: linux-kernel@vger.kernel.org
Cc: Albert Esteve <aesteve@redhat.com>,
 Javier Martinez Canillas <javierm@redhat.com>,
 David Airlie <airlied@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org
Subject: [PATCH] drm/ssd130x: Use DRM_SIMPLE_MODE() macro to set the
 drm_display_mode
Date: Fri, 18 Dec 2026 15:44:33 +0100
Message-ID: <20261218144632.4102237-1-javierm@redhat.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: bVNMUDFHGnKI7G3G7UNp0VQ4C6V41gUm2y0nAp6WyGo_1797605202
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

 drivers/gpu/drm/solomon/ssd130x.c | 22 ++++++++++------------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/solomon/ssd130x.c b/drivers/gpu/drm/solomon/ssd130x.c
index a6dbefb37b2c..ea800473b275 100644
--- a/drivers/gpu/drm/solomon/ssd130x.c
+++ b/drivers/gpu/drm/solomon/ssd130x.c
@@ -2112,6 +2112,15 @@ static void ssd130x_parse_properties(struct ssd130x_device *ssd130x)
 		ssd130x->dclk_frq = ssd130x->device_info->default_dclk_frq;
 }
 
+static struct drm_display_mode ssd130x_mode(u32 width, u32 height)
+{
+	struct drm_display_mode mode = {
+		DRM_SIMPLE_MODE(width, height, 27, 27),
+	};
+
+	return mode;
+}
+
 static int ssd130x_init_modeset(struct ssd130x_device *ssd130x)
 {
 	enum ssd130x_family_ids family_id = ssd130x->device_info->family_id;
@@ -2135,18 +2144,7 @@ static int ssd130x_init_modeset(struct ssd130x_device *ssd130x)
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
+	ssd130x->mode = ssd130x_mode(ssd130x->width, ssd130x->height);
 
 	max_width = max_t(unsigned long, mode->hdisplay, DRM_SHADOW_PLANE_MAX_WIDTH);
 	max_height = max_t(unsigned long, mode->vdisplay, DRM_SHADOW_PLANE_MAX_HEIGHT);
-- 
2.56.1

base-commit: a6ac56fcde885c92659d3d5061b3eecb5d284af8
branch: ssd130x-improvements
