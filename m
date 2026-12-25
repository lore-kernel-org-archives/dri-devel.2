Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1287E606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 23:25:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n2k2ralw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 730BF10E883;
	Fri, 25 Dec 2026 23:25:36 +0000 (UTC)
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com
 [209.85.221.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9A79010E87C
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 23:25:25 +0000 (UTC)
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4efee1d20d1so1846811f8f.2
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 15:25:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798241124; x=1798845924; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=b92KVHXVcNAHplMKAYBhZEeZ9XyaDiN0jqrwSlEeXr0=;
 b=n2k2ralwdHhSpbgY55Ab0aUXuR2zEUfBf2NoqmQKouKoa4HuuC05nMbP/DtuPKOYHF
 o7FZ0RVX6lrU/1ZVcnMTD663jOdYwsAMPohw9uEdHaAOpssOopV4Ejb525gppLW04lnG
 gjb5CElo2w6i0Qx8XnZPHZ0OyHPGRMABFkYUlG901PBQZfN5kTBxU/zVoU3iC7HLd9D4
 BlvlFVoaZr7dvIVKItQG9ww77GspJh+p8IgZFnuiMokMIObCm9sNgBQiP06esdFCrHXI
 4FXkkUaUKq21I+zgGaOKZGLtVevYVPDy20iXWuhZ99eiEe4/tqqthwIC/Xs3dyJd3RyU
 MIFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798241124; x=1798845924;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=b92KVHXVcNAHplMKAYBhZEeZ9XyaDiN0jqrwSlEeXr0=;
 b=oJSorCHKXz3+DFtme4CEoGXGv9+8jMt5dSxhRDt2obl1kcuGXAIpxOfOlyJ4j9VG5I
 Csy+69l7Tj3MxRtU6EtbxMp907PcitvUbRUMjk39VzQ0tDg9KlOuut/lCLrBbRNF79GB
 AW2zfP5kJ85+snRisbLPKRC05P930lzWe7iD77pOdI4CjPKW/GEEV+W42I4dCNrapI24
 1oehWS6V3Lk89H+pvbb/bnMod8rIxUlDAnaHMDBRl0oxpyFDAqMBBANV7HrSv1gngPty
 0L2qP4pBFw/l+1YxikX0jbyDNZv62RSB27fSIQJ1wU7opj034Xt/ragZu5vRxu95nuEb
 lGWQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEVHaSNkoARBnKIqCpkwuqLurTYMS1BM34H3+J3CcLWi9Nix8PXyP9FoAPcn4K3wDkPj2FacojZZII=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFB323iUduOpQVmWSViqW9DFqXKUfMJ9kS0EW1YhWiIXKcQVghs
 xnOVX3aolmXsYapPQreyzV4X/9FHGq3IiQb/UvdKw80q0QOByBPfkik=
X-Gm-Gg: AZFdTZdgUVwPkTC+b8RxK3RJU1MjBFj2qf/PdM4rKcns/Sw8YA8R5HysPZnEv2p+3Dk
 HGawUoz5D9D14tYzKf8Z6SCdlakYqYO5IJmLeL8W8OihIT5Dv6fRsXohFSvT0HRmLQ/UVyO8PEf
 j75r/AKbwbAsoqJ6bqOVySXPsjBH90bXvscMwfafKIFCjLX2a0Auy3Cyr2OEWJ9NEyNd+qFNO2d
 i+/FPmwxA8zWtGuo0cb99hM+JU+XreXfrF9p6v7aStgnZRAO+kjfIvF5SYMJwWzzkdiwb5oA1HJ
 iOoN8UIZMJGR1nRyTncb9O8GyT3680Fm1hJPQqFQmhlyMZL6sHIOFwiCw+IwJJtPzKoKer3b9oR
 e0+cC6VMyCTIG3GR/MGuQ6gtVuMhh17U0Tn002FAHwhJRbOUxKuqwnD1jAFmgBQ7nSwEBywGupa
 /Zmo0YZggTiGl4NbWuH4UGtUns/GXIDtMkR9WdoS6omeLQbIAfBWHWyH5CUSUUE9IyoKR3ULsST
 VzCsMapCypgTzPNZqkJ2R/mQDI170koWWLc4dPBUTveJfv+NOk4RkccC4+uV1I0BUvxQ8NO4OWM
 o0uBTxC2aTH9ah1aat3ul2hksiSwsU4S8DBlgVqJL9Cl//bn6Po8GXyIJF6FoRiyT8mpZX1aqKH
 lSuZoGOyI9uES4+z0Jg==
X-Received: by 2002:a5d:5f46:0:b0:4ef:9d48:116b with SMTP id
 ffacd0b85a97d-4f00dbfa426mr22209005f8f.51.1798241123946; 
 Fri, 25 Dec 2026 15:25:23 -0800 (PST)
Received: from gm-5411 ([193.207.99.255]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1413a3713sm19192816f8f.11.2026.12.25.15.25.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 15:25:23 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jessica.zhang@oss.qualcomm.com>,
 Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
 Stephen Boyd <swboyd@chromium.org>,
 Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v4 5/5] drm/msm/dp: synchronize HPD IRQ before runtime PM put
 in hpd_disable
Date: Sat, 26 Dec 2026 00:24:45 +0100
Message-ID: <20261225232445.23102-6-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225232445.23102-1-gianfranco.mariotti94@gmail.com>
References: <20261225232445.23102-1-gianfranco.mariotti94@gmail.com>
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

msm_dp_bridge_hpd_disable() drops its runtime PM reference via
pm_runtime_put_sync() while msm_dp_display_irq_thread() may still be
running. This can deadlock in two ways:

1. If the IRQ thread is inside msm_dp_bridge_hpd_notify() when
   msm_dp_bridge_hpd_disable() drops its reference, the IRQ thread's own
   pm_runtime_put_sync() becomes the last reference and runs
   msm_dp_pm_runtime_suspend() on the IRQ thread itself, hanging in
   disable_irq(dp->irq).
2. If msm_dp_bridge_hpd_disable() triggers msm_dp_pm_runtime_suspend()
   first, disable_irq(dp->irq) waits for the IRQ thread while the IRQ
   thread blocks in pm_runtime_resume_and_get().

Mask HPD interrupts (reading back REG_DP_DP_HPD_INT_MASK to flush the
posted write) and call synchronize_irq(dp->irq) in
msm_dp_bridge_hpd_disable() before disabling the HPD block and calling
pm_runtime_put_sync().

Fixes: 5043357e75ba ("drm/msm/dp: rework HPD handling")
Suggested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_aux.c     | 2 ++
 drivers/gpu/drm/msm/dp/dp_display.c | 1 +
 2 files changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_aux.c b/drivers/gpu/drm/msm/dp/dp_aux.c
index 2c0bc719a221..0fde8bbef381 100644
--- a/drivers/gpu/drm/msm/dp/dp_aux.c
+++ b/drivers/gpu/drm/msm/dp/dp_aux.c
@@ -650,6 +650,8 @@ void msm_dp_aux_hpd_intr_disable(struct drm_dp_aux *msm_dp_aux)
 	reg &= ~DP_DP_HPD_INT_MASK;
 	msm_dp_write_aux(aux, REG_DP_DP_HPD_INT_MASK,
 		     reg & DP_DP_HPD_INT_MASK);
+	/* Flush posted write before callers synchronize_irq() */
+	msm_dp_read_aux(aux, REG_DP_DP_HPD_INT_MASK);
 }
 
 u32 msm_dp_aux_get_hpd_intr_status(struct drm_dp_aux *msm_dp_aux)
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 84f65656adee..f0b8170bf17b 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -1751,6 +1751,7 @@ void msm_dp_bridge_hpd_disable(struct drm_bridge *bridge)
 	struct msm_dp_display_private *dp = container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_display);
 
 	msm_dp_aux_hpd_intr_disable(dp->aux);
+	synchronize_irq(dp->irq);
 	msm_dp_aux_hpd_disable(dp->aux);
 
 	pm_runtime_put_sync(&msm_dp_display->pdev->dev);
-- 
2.50.1

