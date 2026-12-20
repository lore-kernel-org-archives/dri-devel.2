Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55038606A339
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 22:13:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pFporIR0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A511710ED31;
	Sun, 20 Dec 2026 22:13:31 +0000 (UTC)
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com
 [209.85.221.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7605310ED1B
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 22:13:23 +0000 (UTC)
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4ef905a6745so500832f8f.0
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 14:13:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797804802; x=1798409602; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QUtEpuZcbfiSXgO2ljOoMnojraYaDG2BxSDSD0bTC1A=;
 b=pFporIR0IZtubYo7IwzmKano0oeBa+6fMJn/GyKjOQYxUXggwFPb8waArp49xLgnsH
 78Bpt9kLHHA7GngfvbLu25l5CJ9aDIWxDs9eSWN6CF4zEoomzmOumwPlZC1+iUCbBlQP
 t7uqjgxoN0mrfwMe1+2BklzyFT71+DC1/GBtFrafP1hpzpKCp6wMSgtVhErXwAaKoH7v
 pEuMDcOtxq7JF2OxKmpGP/A7zTPxaAxglpGlRly2m0bKuZiBO0sUq4nSPA0AhnOCYK4a
 VjvJGS/pvJ4xPfXvfn5Nkat0bx8jyFMvqwK22I5g+jwV8h6IW+Q6oA5SGKwXdI4YPhYL
 unYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797804802; x=1798409602;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QUtEpuZcbfiSXgO2ljOoMnojraYaDG2BxSDSD0bTC1A=;
 b=CMEx59L6ZQm1Ia7kE0BatNXzmcwCOk7YTrsClovW4A093Y2MLCklzIQc1e6OhG7Sb0
 Sppc4OjiNHSonZpXMPs/JE4VwenA/wbD2nyM3hwXhhiZbIPNcPeN9DRO161wBH2XSktR
 kcorn9KnzmC8WpiTRx8L9+WHO1am5lihYkezzI00VmjxCbDCXq9+ALVVWZTT/qJjdxSg
 WZaL+zSzw6dTdDhKzj1A6hF9b5A4MM2+xHzwIAusNEZiymveMCcV6hlRKJretHJAbsLI
 DXJxdXWL/V90QEnZtsXUNN+tLNb3EZRDzc1BNhKOtHSOP26kRTF3Q2xxsHkrFEPnoKKn
 zD5w==
X-Forwarded-Encrypted: i=1;
 AL+hErGHaBYDCxT9tqSunry8ajaoES7APe970Yvme3Iss/y52tt+uClMcvsfk9kGJCJEffe46L1Yrn1X0P0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFhlzExWryDFfnYpDblLjcBMrydkfralmQK/2HTkGaE94n0rLFA
 mU4R0X++XLXJpN1Kt46SeF6V+NYApZXTyDxBx7eE4PMSozmoGKzK6V/Y
X-Gm-Gg: AZFdTZeKgQY3BK62vrDN3jDweuQhYcx03d4u1SWksVjKFCdhd8tjbNRhNt5y6/V4Iey
 0JotWjvJhU3DKtNCSkyLnExSN45mh8VzpdWU7scboUlI9DD5pI00Afu4Q+tK9KRTciCiZuUYbiE
 Ln08fLiNkD7LzIDfEgDUmVgLUHcWZ1Pkj90yVXb93HnMhUKfiKaeZlr7tS/Qt7Jmx0oPURM89jO
 zHN2qulV8/qWcbiEOISpEV5VAxkY6ZgrPHfBQBZ3HDFYe9KAGVFfctfu7DzlNX/C8y4+mPu9slS
 38L9i/WRzlIvidCJ68LqLqkWgfGH+hTfi51jRldNp2rOHGY/HEJ6CQ58ONsIb+9atzNMtfPAJSn
 yrtYR2tYemnpgDibVguoy3JDl3hp/G09PJDPe8KWvZJaNHli/YtuYiGMT+nVJFkpNU1nS90bR6R
 B7rJzEw2p5ettxhdb4hMn1i4SIM4KR+GeLXLtkNd8u3/PE+TBnsZ4VqnAi925S/ut5X5SHux0uU
 tXO3G905dts0z5c0/+p6d8y243VXugbGJtG7oJc0foYmk5ASWs28BfQVubhwYgmZdSrv2kPS+zH
 WZ49QCe6rouPW59QFintgQckAhOtawMTNaWXPGEqpqy4lLCIDjakBhhERy6jIWQD+DNEs4cIEZi
 jhVUETdDjVrEssPSPcdsgy2YbwCUcMHrHJOpfF8OR/m4JRwgq4fHOvJsC68aCTR6aMK3rYLje
X-Received: by 2002:a05:6000:2410:b0:4ec:a2b6:3615 with SMTP id
 ffacd0b85a97d-4eee2a44ae9mr7783999f8f.54.1797804801561; 
 Sun, 20 Dec 2026 14:13:21 -0800 (PST)
Received: from localhost.localdomain (80-108-121-211.cable.dynamic.surfer.at.
 [80.108.121.211]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef02241455sm13305442f8f.23.2026.12.20.14.13.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 14:13:20 -0800 (PST)
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Sun, 20 Dec 2026 23:13:12 +0100
Subject: [PATCH v3 2/9] drm/etnaviv: Stop the IRQ handler and the sync
 point worker for hang recovery
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-etnaviv-gpu-freq-trace-v3-2-87db5bb351af@igalia.com>
References: <20261220-etnaviv-gpu-freq-trace-v3-0-87db5bb351af@igalia.com>
In-Reply-To: <20261220-etnaviv-gpu-freq-trace-v3-0-87db5bb351af@igalia.com>
To: Lucas Stach <l.stach@pengutronix.de>, 
 Russell King <linux+etnaviv@armlinux.org.uk>, 
 Christian Gmeiner <christian.gmeiner@gmail.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: kernel-dev@igalia.com, etnaviv@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, 
 Christian Gmeiner <cgmeiner@igalia.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Christian Gmeiner <cgmeiner@igalia.com>

Hang recovery frees all events, but the IRQ handler or a queued sync
point worker can free the same events. The worker also restarts the FE
of the reset GPU. Disable the IRQ and flush the worker first.

Fixes: a8c21a5451d8 ("drm/etnaviv: add initial etnaviv DRM driver")
Fixes: 357713ce9bc8 ("drm/etnaviv: add 'sync point' support")
Cc: stable@vger.kernel.org
---
 drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
index 5ddc8175dcd5..af0db49d351e 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
@@ -1516,6 +1516,10 @@ void etnaviv_gpu_recover_hang(struct etnaviv_gem_submit *submit)
 	if (pm_runtime_get_sync(gpu->dev) < 0)
 		goto pm_put;
 
+	/* the IRQ handler and a sync point free events, finish them first */
+	disable_irq(gpu->irq);
+	flush_work(&gpu->sync_point_work);
+
 	mutex_lock(&gpu->lock);
 
 	etnaviv_hw_reset(gpu);
@@ -1529,6 +1533,7 @@ void etnaviv_gpu_recover_hang(struct etnaviv_gem_submit *submit)
 	etnaviv_gpu_hw_init(gpu);
 
 	mutex_unlock(&gpu->lock);
+	enable_irq(gpu->irq);
 	pm_runtime_mark_last_busy(gpu->dev);
 pm_put:
 	pm_runtime_put_autosuspend(gpu->dev);

-- 
2.56.1

