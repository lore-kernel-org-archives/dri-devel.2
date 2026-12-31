Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C07C5606A683
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 20:31:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JHV3eDJK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3725710E7C3;
	Thu, 31 Dec 2026 20:31:21 +0000 (UTC)
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CE7F010E7C3
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 20:31:14 +0000 (UTC)
Received: by mail-dl1-f41.google.com with SMTP id
 a92af1059eb24-1b5d60183f9so6340615c88.1
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 12:31:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798749074; x=1799353874; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=/hXhXwVYAiJb/Nvy1K9gGgdK42kXIQtb+tmvvU8rJSI=;
 b=JHV3eDJKQ8SIgzUhX2ZXhHPBUm0qcG7jzxHOROnXIGW5a4tHdonbMEU+iQcwRtMSHs
 dYaMG1kiW7qFJiyzj8IJvns49dqGwZX4UI3fkehnPb6mEhNFjQ0eu8CNPWQf8ZhwM8hP
 QOqTXGM7Uw1cQZtzccT8SB/USXVUrzAnriH6JdfKRg2Gcz7ofWFjbXsuDYq/umAYYFqj
 +W44G6iDnv9hxU8E0ewJoOOHgnMiLJeJpp7Dj9OmvX5cbP8kWeCPsKwfj2T7TiwpUghn
 1BnjdvCYgFrElN6963MWq/q1iM8WbazxJGeftRM+zykH55j5FaGfDXbQvDG3mNy20jga
 8zMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798749074; x=1799353874;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/hXhXwVYAiJb/Nvy1K9gGgdK42kXIQtb+tmvvU8rJSI=;
 b=Lhr4SZzs7kZ9poE6KSU3AeSHM8Lcp30nO4BS96Ah5GaZ2Jzk2WLZ7eo8LCLjckock7
 W0RbbG2WFAquKjErtzjtPNvhi42MvqlKqT4RFzo3lv9vihX7EmAq3VfbSxzBp0Zf/2x+
 yHGMBo7w7Ph95pTU7woo1DaKwpk66/8o5DrUYgJpS+S6TLZUhOwndy+IOrMEfle7QzUb
 wo2s8g7UbcZA0xYiC8297Ki2ZA25APv2dLiO15NSSjAoUphzVv7l6emUoRISBmAAW1VT
 7o06N8lmdAjsvVU/cbKHOPyhbP4jyCAGjW3SkM0s68/BavU9IoNeYpIpFWUo+YTLB9U8
 Rphw==
X-Forwarded-Encrypted: i=1;
 AL+hErEihj+Bh3fzeuXwaJFHBJND7Em9Xiq23vEu1Rs7H7zA5htfpDIQEnZA7RScD1N1IkyqncAJW8iZcWc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHvTw5OrF3j0wsAolkhZTiP4MtFC2IZUeg/rt4r7KHjt7JJOVGS
 xDAI6Hl/VsG8VGGh2a2qjkDzIPGhWUy2ZuZzK5BifP3c4Zvl3lhtcbyT
X-Gm-Gg: AZFdTZfNqqEeFT4Dci7eBx70QRIUA2KinVmJHHdybvzNidLlP0H+BYf2NwahzIPTNRA
 HxiD8S0quOganjfnOGAsdP3Vq6sWD944jevf49l2+a++OkUqU9p6zrVuUgKFvg0pO0YlQMCJS8b
 EDBpoxCY9aaAkQhn7WGXMW0zFVgqM2SyJE8tw6ffS0O6iTZvj4iXOF9v2JytVoRt7YIEdGJ0vYu
 OhLWdSyBvjQH9x5mb0lp4tubnQD1XirMHkGpBLbPSaCYR384hB93EX2mBYSlcte6wa5G0kHQ0sz
 XJMM1Xntn8bHaBt1u7Wkyq45gPhVy2TFOMpabc6IixnlPdD7GMBjSr63lEKxOQacVJUtk9dVKK6
 tA17aoTjEtY45Fmhrr2gguiGG1OdlFby6rjHoNFrHu1Dg32nai05ldyc/BuTDXpxGxWWXdo9J+2
 NOQwEAVWDjinB55HhSyt7tKPgRL0vF2kglbJJtykBM7QwPQQkVzCS1+IGp1i45rMb1W3isI9Rk8
 8XsuLLnNCp8P/C2HdIqSj9pg+wuw7tbgdiQwukNkq2GRiYYzCyCkfTPhm7YNOmGkP5m9rOI9oIL
 JqB9cQgbRyqO8nWcY6/U7d4DWrvqbSluXGU=
X-Received: by 2002:a05:701a:cbe2:10b0:144:fdf0:9d91 with SMTP id
 a92af1059eb24-1c9b8c27c9bmr28893673c88.24.1798749073977; 
 Thu, 31 Dec 2026 12:31:13 -0800 (PST)
Received: from dell ([82.117.226.23]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c160d18635sm106770349c88.15.2026.12.31.12.31.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 12:31:13 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Inki Dae <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>,
 Kyungmin Park <kyungmin.park@samsung.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>
Cc: Alim Akhtar <alim.akhtar@samsung.com>, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org,
 stable@vger.kernel.org
Subject: [PATCH] drm/exynos: hdmi: free the IRQ before cancelling hotplug_work
Date: Fri,  1 Jan 2027 04:31:07 +0800
Message-ID: <20261231203107.3228185-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

hdmi_remove() cancels hotplug_work but leaves the devm HPD IRQ
registered until devres teardown.  The IRQ handler can requeue
hotplug_work after the cancellation, so the delayed work runs after the
hdmi_context has been freed.

Free the IRQ before cancelling hotplug_work.

Fixes: 724fd140d568 ("drm/exynos: Debounce HDMI hotplug interrupts")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/gpu/drm/exynos/exynos_hdmi.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/exynos/exynos_hdmi.c b/drivers/gpu/drm/exynos/exynos_hdmi.c
index 4cf92f2..70a4f2e 100644
--- a/drivers/gpu/drm/exynos/exynos_hdmi.c
+++ b/drivers/gpu/drm/exynos/exynos_hdmi.c
@@ -2091,6 +2091,8 @@ static void hdmi_remove(struct platform_device *pdev)
 {
 	struct hdmi_context *hdata = platform_get_drvdata(pdev);
 
+	if (hdata->irq > 0)
+		devm_free_irq(&pdev->dev, hdata->irq, hdata);
 	cancel_delayed_work_sync(&hdata->hotplug_work);
 
 	component_del(&pdev->dev, &hdmi_component_ops);
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

