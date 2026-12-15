Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ED5B606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 08:04:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TYQwWhUv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 67CFF10E08A;
	Tue, 15 Dec 2026 08:04:34 +0000 (UTC)
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com
 [74.125.82.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C074210E335
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 06:55:22 +0000 (UTC)
Received: by mail-dy1-f180.google.com with SMTP id
 5a478bee46e88-386bd881d39so825748eec.1
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 22:55:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797317722; x=1797922522; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ytHPZGPORksCcK3hlnIIEeED1r4Nd2K0AsOxexOaLBA=;
 b=TYQwWhUv+wnv15ou/+aSdZu4HfuMGmXdiqmu/9AiTRxzt8+HRU2X4ryjkKZV5TX9XS
 zCj82Z0NZmk0i7av4C3qaSDAhEBQm38K5XvQ30L19JdrXc5W+wywFRsvLPonmMV+ySRZ
 L2anDz/Oe6SeGYMHa21Bflb9Mi3bk0tb+wOYvOwsrxgtQuDBXhMUUlBPEyCbQMrswHSs
 LSYif9/JuHDQUK7wHynSYmu/iVpP0/C6JXh0XpwQlXHq8NlxPq0LGQ6zUJCKHM0pgm16
 1xzS9Mjtw0h/sPhhJlR70+YsfwZt7H1CkfUPmM0sUfu0wY5BYP2BA9UXp9fftkTdM0Of
 hu6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797317722; x=1797922522;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ytHPZGPORksCcK3hlnIIEeED1r4Nd2K0AsOxexOaLBA=;
 b=py+fQ5lIWhLMrjSWgpJM4eVpZqqs2HEgMGIQqnOivXws+8Kb6nzxxmJaT5YrDVThVE
 H/pJDEYJXL3/tQyjLROLuCPWIl4ZkP0V9kBMU9ktaHiP+7s8Rfw5/TlP1/rwK3GTmD6m
 XiSgqnL149wY8BKDKTpNdmuhI30Qkn54MtB9yPDW75uhUUQaNqmC+nKc6Bxg/wllrxBO
 RqOvE7EUJ71QmNqKza09i9acQPkEa/V2ujQykFqzpdfDHCUiAT25ASAzpCCVi7OHY0In
 zKgU/nptiCt5bwFdegxaG1ImeMWruAMtgDu3BbaWnbuYOA5SjxGuzv3yPvrwErvfg2HV
 HNSA==
X-Forwarded-Encrypted: i=1;
 AL+hErFxZAeg1uKTjljUDRlyr7IujMvK4SIfmltX8AxcYwM0ROeelEN1G55MbnLD7ug9ODqAvmqHn+9ZGqg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEzURnyUgbz+CyYnmMkpVAaOxhC4jFWH79D4kEcgD2qt+/eluvq
 CkLmgxv+xDdDfBnLmvk0h05AXFV+Ywb80Ce1H8+VfSiuxrmqLl9ltHAr
X-Gm-Gg: AZFdTZcGCJTbTDOeNUiCL2pCOnrXEW+iiPlltaK4QEvji5/WDu7679seuG2h+OSfuR2
 iUfelt4tAq5o77Bk5/94z0EYasmEVmXnIvASF4lP7Wo/LrkklQ6xmX/MXIHmAJy2ProM4C9ACtr
 HURdX/2eZpPCDgL94VSWdMNnYnEGr6vfvHN3eQeiGJPngakyrVha1fYQQ5JJLUorDl5V3noCpC0
 Ok1CqjE2NjWIonJ9Dbl9rO/ueZOiRHBRcBTIzeGqbgaIGCmjzhr65gvsejZ2ZTs5HdfVlnND6CY
 GFH0GgrEdy9SAli1z0NfeVVxHfMcDMMZpgca21Deb33VpuKFNAHKJ+70EsLz518PfkucVwKuNDx
 Cr4QYb2EW5x2cUD9b3vWtLspCqTDdCcDzlMvQeyGoUlG6l9ZxhgXzCwM0LAqNAvLrx0dpfZpm9K
 4dsLJfzEr5AM3QqcNsiI4MtuzUePssqDIq7MTou9b4teHrqR80gDpJjVZ5LZyAm/T7lH2HMukce
 LLJvF/briqpR98EL90wGns6VJjf96CvQIpX+RZTOVXuVW5//7ikBiWT0nRODsFI1FDcCLsioOXe
 9HyVuLdyLLe5Lme9b2pnIC1lVsIGVkJEJAz9SgBEhdY1pi/LPRlPlGB7AtV2/dPHoAY1gFVHw3Y
 M
X-Received: by 2002:a05:7300:8cac:b0:386:b3e6:e741 with SMTP id
 5a478bee46e88-389fc95355emr10441249eec.26.1797317721785; 
 Mon, 14 Dec 2026 22:55:21 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419c9fa2sm2875888eec.9.2026.12.14.22.55.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 22:55:21 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Boris Brezillon <boris.brezillon@collabora.com>,
 Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>
Cc: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
 Karunika Choo <karunika.choo@arm.com>, Akash Goel <akash.goel@arm.com>,
 Lukas Zapolskas <lukas.zapolskas@arm.com>,
 Chris Diamand <chris.diamand@arm.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Weihong Guan <weihong.guan@gmail.com>
Subject: [PATCH] drm/panthor: Report the OPP frequency to devfreq
Date: Tue, 15 Dec 2026 06:55:05 +0000
Message-ID: <20261215065505.2002257-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 15 Dec 2026 08:04:33 +0000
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

Since commit 3dd4844ba04b ("drm/panthor: call into devfreq for current
frequency"), panthor_devfreq_get_cur_freq() reports clk_get_rate() to
devfreq. Before it, panthor had no get_cur_freq() and devfreq kept the
OPP frequency it had set. The clock does not always run at the OPP's
exact rate: on RK3588 six of the eight GPU OPPs miss it (400, 600, 700,
800, 900 and 1000 MHz run at 396, 594, 594, 786.43, 850 and 850 MHz).

Each time the GPU is runtime-resumed, devfreq_monitor_resume() takes
that rate as previous_freq. The next devfreq_update_status() can't find
it in the frequency table, so the transition and the time spent since
are lost from trans_stat, and the log fills with

  devfreq fb000000.gpu: Couldn't update frequency transition information.

(237 times in one boot of a desktop).

Report the OPP frequency last set to devfreq again, as rk3399_dmc and
exynos5422-dmc do. fdinfo's drm-curfreq, which the commit above moved to
the clock, keeps reading it through panthor_devfreq_get_freq(), so it
still shows the real rate, also where something other than panthor sets
it.

Fixes: 3dd4844ba04b ("drm/panthor: call into devfreq for current frequency")
Assisted-by: Claude:claude-opus-5.5
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---

Notes:
    Based on drm-misc-next. The bug is in mainline since v6.19; on 7.4-rc6
    only the last hunk differs (no "drm/panthor: Skip devfreq when
    explicitly disabled" there), and that form is what ran on hardware.
    
    Tested on an RK3588 laptop (YourLand CodeBook), 7.4-rc6,
    simple_ondemand: panthor.ko with and without this patch, swapped in one
    boot, six vkmark runs with idle gaps so the GPU runtime-suspends
    between them:
    
      "Couldn't update frequency transition information"   4 -> 0
      sysfs cur_freq at the top OPP          850000000 -> 1000000000
      fdinfo drm-curfreq                     850 MHz in both
    
    On a desktop with it, 0 warnings in 713 transitions (237 in one boot
    without). Not run: the devfreq_disabled path; there is no devfreq
    device then, and drm-curfreq reads the clock as before.
    
    Left alone on purpose: get_dev_status() still gives the governor the
    clock rate. The 900 MHz and 1 GHz OPPs running at 850 MHz is a separate
    clock question; drm-curfreq keeps showing it.
    
    Build-tested: drm-misc-next on x86_64 (COMPILE_TEST, panthor =m, W=1);
    arm64 on 7.4-rc6.

 drivers/gpu/drm/panthor/panthor_devfreq.c | 33 +++++++++++++----------
 1 file changed, 19 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/panthor/panthor_devfreq.c b/drivers/gpu/drm/panthor/panthor_devfreq.c
index 8b215e24b0..6c4e493de9 100644
--- a/drivers/gpu/drm/panthor/panthor_devfreq.c
+++ b/drivers/gpu/drm/panthor/panthor_devfreq.c
@@ -36,6 +36,16 @@ struct panthor_devfreq {
 	/** @last_busy_state: True if the GPU was busy last time we updated the state. */
 	bool last_busy_state;
 
+	/**
+	 * @current_frequency: The OPP frequency last set.
+	 *
+	 * The clock may not run at the OPP's exact rate (396 MHz for 400 MHz
+	 * on RK3588), and devfreq expects get_cur_freq() to return a frequency
+	 * from its table. Written under devfreq's lock, read from sysfs
+	 * without it.
+	 */
+	unsigned long current_frequency;
+
 	/**
 	 * @lock: Lock used to protect busy_time, idle_time, time_last_update and
 	 * last_busy_state.
@@ -73,6 +83,11 @@ static int panthor_devfreq_target(struct device *dev, unsigned long *freq,
 	dev_pm_opp_put(opp);
 
 	err = dev_pm_opp_set_rate(dev, *freq);
+	if (!err) {
+		struct panthor_device *ptdev = dev_get_drvdata(dev);
+
+		WRITE_ONCE(ptdev->devfreq->current_frequency, *freq);
+	}
 
 	return err;
 }
@@ -118,7 +133,7 @@ static int panthor_devfreq_get_cur_freq(struct device *dev, unsigned long *freq)
 {
 	struct panthor_device *ptdev = dev_get_drvdata(dev);
 
-	*freq = clk_get_rate(ptdev->clks.core);
+	*freq = READ_ONCE(ptdev->devfreq->current_frequency);
 
 	return 0;
 }
@@ -223,6 +238,7 @@ int panthor_devfreq_init(struct panthor_device *ptdev)
 		return PTR_ERR(opp);
 
 	panthor_devfreq_profile.initial_freq = cur_freq;
+	pdevfreq->current_frequency = cur_freq;
 
 	/*
 	 * Set the recommend OPP this will enable and configure the regulator
@@ -323,17 +339,6 @@ void panthor_devfreq_record_idle(struct panthor_device *ptdev)
 
 unsigned long panthor_devfreq_get_freq(struct panthor_device *ptdev)
 {
-	struct panthor_devfreq *pdevfreq = ptdev->devfreq;
-	unsigned long freq = 0;
-	int ret;
-
-	if (!pdevfreq->devfreq)
-		ret = panthor_devfreq_get_cur_freq(ptdev->base.dev, &freq);
-	else
-		ret = pdevfreq->devfreq->profile->get_cur_freq(ptdev->base.dev, &freq);
-
-	if (ret)
-		return 0;
-
-	return freq;
+	/* fdinfo's drm-curfreq: the clock's real rate, unlike get_cur_freq() */
+	return clk_get_rate(ptdev->clks.core);
 }
-- 
2.47.3

