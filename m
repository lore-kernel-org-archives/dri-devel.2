Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16894606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:20:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SDGenSCi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 57DF010EA61;
	Sun, 27 Dec 2026 17:19:58 +0000 (UTC)
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com
 [209.85.128.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 622A810E3F2
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 16:41:12 +0000 (UTC)
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4a1fbd52ab6so25210435e9.0
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 08:41:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798216871; x=1798821671; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UD+OXEyrexOAkpKb9h20PQfSoR5lHFEBfYpCo4VTWLg=;
 b=SDGenSCiT/A+AleoPbno7oqtK292CHGN35LTnusiPMtTfDPb6Jlb5YosR8Ps+1jfCC
 GeJUr8DFBAkHk4WTb/mnQMr/RPZOqxnPTaUa4KXHhLy4Li8XFrA1dhFlk0PFHONkZnoB
 atrsMdXI+prPEIXN4I2lMjpP3WRi3xKnC34rK2174MJr423GQeFbzh4G10z16tTQUzTp
 2fxnRgc8/0dOB7qjAwKGt/BDN4noosGBYi3DjFqv0NvprLAj9Jxa3xOwrLQp1UPCmT51
 D0NZwvad4fBwyY+f1gHzYW5plwoKfrNhQ61BtK/KRiEQ7FQiObjLpa21Udrhgv0JlKsW
 /Qqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798216871; x=1798821671;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=UD+OXEyrexOAkpKb9h20PQfSoR5lHFEBfYpCo4VTWLg=;
 b=wCl2y0auatnTFkn2si52yZ3z5wgmq3Jlb/EUpf9ugtZV+HmqJsrLjFfucugXh6xLqJ
 dUJWdC6kGWQIp6QM0Y6Wxu0by5FCxNmtIodec8lZcRw4o2N2wnTMEFdpu+e3uakVUHWg
 tu1DkB3mlMGQZCh+MBeIQXrvnb3qyOPhANrqFfYMsipE/MYHreSMXGwpPuA0PU6NwUCg
 PHdbW7l5r90D2WRU9j+nMl/zN1eDDgnFSthvz6DAp85M0KlVV+SQkuV8ApBoH/E6YvWb
 TpkfrnK8v6j48Jqm1TU9AIf5uTi5BNuQP3ELPjTHRDHbOflWJx7PvyVOPC9TG3xRjWQ0
 yBKg==
X-Gm-Message-State: AB4q+uG0vbGFCAFqcIB5X8+TzPxFN0Q2V0Uuq6Pe+8ZuNZKYmYrrR4SE
 Zp/jUYMp9M01xIBqI+f/9AbzbFpiev1xCtYiIrfQmPz5o1okHzaTHKpLFOXyqA==
X-Gm-Gg: AZFdTZdnoaCn7a9iYldg+BPxmEqiGQ9hpHqmJa24KkSN/CGImQKZeFqbqD3nNCrhYFF
 DgFrBx0rUmijiVSjC3+NVczunQo9QGqGDDH2FLVfq7EY12iEowSbdgtFNYh4/IL6ZxGej/IDnL6
 QG5d2uzH7InW3PBX5QG/0E35EAsOJNatVS6EP3VC6SKU15qFLYkMWIHmvGU+btxhj8g8RyTKjmZ
 T1H7LjIllc25jqFyA9k1fwMPSM1/z6bKO/HFppfZyoFUK7XqorTQIQyr54XKzsUI/8PHGCMNZi8
 lIgRG0WoLW1InyWzvq7Gyaj6ptXrAxABlijAv/1ZeGIimIhe0rPJHpeWR/P3Vf/i29TQHLXTsj7
 yBaZcz5w3N/2FBiRN0ZPTXuUVsYEdv5GSPX3sqwjB8TyWIoUwLIAp/q8ohAzb/VW61njafPl1pJ
 /ysNlY7PcE95IoEnHWsAPlOp0rD773Ztrh/CJpR13s5Z3rRWN6ZA5n9sGmy/OaFrtm/XjBlcu3v
 zFCozm3QEil5rA4SqZY3PlhS/8bvTcXVsJUmkAlR6MQS3mGPi+35K/XNVLe346jZqYGf/tfI0M4
 GfSIfm0Y1HpfCiB3u+1v4n6nhjRw2dV0F8ufEYanwlrEODsry0XmOScFXbc=
X-Received: by 2002:a05:600c:474a:b0:4bd:c09f:8d95 with SMTP id
 5b1f17b1804b1-4bdcf891592mr217036415e9.8.1798216870764; 
 Fri, 25 Dec 2026 08:41:10 -0800 (PST)
Received: from fedora ([2a02:587:201e:ce00:efa8:cae3:b27d:ee5])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdccbcc642sm256423005e9.0.2026.12.25.08.41.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 08:41:09 -0800 (PST)
From: George Karagounis <taterraster@gmail.com>
X-Google-Original-From: George Karagounis <mail@taterr.org>
To: dri-devel@lists.freedesktop.org, inki.dae@samsung.com,
 lyude.paul@maintainer.cc
Cc: nouveau@lists.freedesktop.org, linux-samsung-soc@vger.kernel.org,
 airlied@gmail.com, simona@ffwll.ch, mail@taterr.org
Subject: [PATCH 1/2] drm/exynos: Replace create_singlethread_workqueue with
 alloc_ordered_workqueue
Date: Fri, 25 Dec 2026 18:40:02 +0200
Message-ID: <20261225164003.53845-2-mail@taterr.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261225164003.53845-1-mail@taterr.org>
References: <20261225164003.53845-1-mail@taterr.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 27 Dec 2026 17:19:51 +0000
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

create_singlethread_workqueue() is deprecated. Replace it with

alloc_ordered_workqueue().

The g2d workqueue processes 2D command buffers submitted via

userspace ioctls. It is not part of the memory reclaim path,

so it does not require a rescuer thread. Use flags=0.

Signed-off-by: George Karagounis <mail@taterr.org>
---
 drivers/gpu/drm/exynos/exynos_drm_g2d.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_g2d.c b/drivers/gpu/drm/exynos/exynos_drm_g2d.c
index 280c1a41342a..6bbd4b4743a1 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_g2d.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_g2d.c
@@ -1464,7 +1464,7 @@ static int g2d_probe(struct platform_device *pdev)
 
 	g2d->dev = dev;
 
-	g2d->g2d_workq = create_singlethread_workqueue("g2d");
+	g2d->g2d_workq = alloc_ordered_workqueue("g2d", 0);
 	if (!g2d->g2d_workq) {
 		dev_err(dev, "failed to create workqueue\n");
 		ret = -EINVAL;
-- 
2.56.1

