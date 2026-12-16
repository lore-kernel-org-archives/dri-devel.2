Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F288606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:34:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wCI1DqqB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5DC0711255A;
	Wed, 16 Dec 2026 08:34:43 +0000 (UTC)
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com
 [74.125.82.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C1344112448
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 02:21:40 +0000 (UTC)
Received: by mail-dy1-f170.google.com with SMTP id
 5a478bee46e88-3869f03af6aso1769567eec.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 18:21:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797387700; x=1797992500; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=JxizwOtwsM568+SNjXdN0s/7bu7TaoWiRDkxuTb5BJ8=;
 b=wCI1DqqB9FUuYrpRTaDTz7WN333mS3g/E+Zi5ss3vuWfmF+yTGhQ/TjgzAwNeTmJOa
 v0Oi72KAkEhMzf3es3qMjwuyPCyBJk0LXnWt2ZDKHqs7jrKgPOz/U0nTzx46mifqWme1
 Q87Im3Ejffdad0RMYHaLjoeaynlhVHtIPH+sJzABGL1iXKtf4uxoo2w4mkXzGSQqVzVD
 ZV0D3Itr8WUczo/n/QWvAorr0sKAdCqPt+kOJJZQWdLhVwfwtYw4rhQ6CHUj+uFuwgnh
 cmMe4ClBQMGCTA6nXUYZS62JSJq7kb9eAqqvcN8ZfhNqcr3FEAw+S/uSdaUnW3+Hem4V
 2UjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797387700; x=1797992500;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JxizwOtwsM568+SNjXdN0s/7bu7TaoWiRDkxuTb5BJ8=;
 b=1p2dT5bKKL7qZj8DDgBxjq8L3qEqhCqdyuMHZ0hj8OEADHJO+h+8/oKPTAD2YUe1N8
 BEVpNF+wTSAQrrzyH+LX8wJlqeGxqGRXDC6AQMtWR8/zkB1U3QKBUBuof+QKddt97ul1
 UKQH+rTla5tcKW/W0Gi6hsB46lyCFmMbbPDGQ5sPOpfTHeErmrsvkBgMyMKYwaLjCaG4
 sC1JiQOxPJm5CPj+zpYXEg31KApMl/NHYQaQbxCcjH27AZLUzauk7b0WSEd5HzDyC1Sg
 G14dgnHPMhCS6Pxxm/gj1JIQ28NyW9rk8QAHv7BrE8Xdl4z9Uu7Oyd7MUy5JxWBIpKWR
 +0Xw==
X-Forwarded-Encrypted: i=1;
 AL+hErFwlQWzMFz5DRtQ8NAUfwG/vDsgIGIljgj7+wGV6qcXPD77X1KXWb0E8U07pv5dUgUC0d5KLy0L6as=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEVODYbl9Ljhh6VzUoy/ZlVpVsoRQ+vurNWcHSM6NiNuObSTQv/
 kTpDds+zM7LEdHqjmFKmImfRBYJcER4b0FHEFwOGCZRBmOm3yZWUSaak
X-Gm-Gg: AZFdTZcc/D+9phnlGvgSp8taRwCFrmXTUZf+12+cbQY2OF+QnhqqpN6Z53Q7We3zIuk
 IWIy8EJTh0/M2r55qqr4DC3YOxkIp3bPXaLPnZsHxDH2DS4fmxcTeuTun/RBCj2a9F/uIFZcNMb
 FDf8y2tOS/Nwvla21FYJZIjAp4GmQAYOuTd3A5AkHdM7k1+WTdqRTEy0AA/OZpSE/IulF4dyu9c
 +yTci+KYE2+fawhi4MZPYlvlSOriuRcUelJ6SMiI0b8crNnOrra2aoaaqdPaWRX8hMQEbDp5nfh
 ul3t/U4zZ90bPmufjcF7z8jcgC1FTLbvelt2ppaRh7TbA6aY5P0RMPcluIWOnqXWIXW4TXFGQmK
 eeggbSOzBMetNhJtbB4YljzuflGEwaQZiKHmM6opm43O2/GEn3cUa9za6kRjr/iGqM58f1dVwjS
 rvgc++1FXCfAib0eJSHBBVowc4MDIStui1nQNhhTM7MjlcXuRwJ7HjtgJJeImOVFcxx39WJA3Xk
 W8j8wB6qWKingVJF9ITWkQfCkXKE1HF38GGci4ne4ybpEJHqSM/k8Tq/hpktNMFSKGk2yeGjI2y
 IsO+XoMKJfiLBG4LcLPok7HvhAr/5GoR0mwTIA2PR+Xp1dKv5eqxTS1D+qftOZQ5wXZRfbjG1n/
 KLswzYFAkRBydR/Jjh9IC
X-Received: by 2002:a05:7301:fc18:b0:38a:2582:f241 with SMTP id
 5a478bee46e88-38a57889f5emr508349eec.8.1797387699331; 
 Tue, 15 Dec 2026 18:21:39 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a41a9308esm8207911eec.28.2026.12.15.18.21.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 18:21:38 -0800 (PST)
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
Subject: [PATCH v2] drm/panthor: Let devfreq report the OPP frequency
Date: Wed, 16 Dec 2026 02:21:25 +0000
Message-ID: <20261216022125.2109695-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 08:34:36 +0000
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

(237 times in one desktop boot).

Drop get_cur_freq() again. Without it, devfreq reports previous_freq,
the OPP frequency it last set, in sysfs cur_freq and its statistics.
panthor_devfreq_get_freq() now reads the core clock itself, so fdinfo's
drm-curfreq keeps showing the rate the GPU runs at, also when something
other than panthor changes it, which is what the commit above was for.

Fixes: 3dd4844ba04b ("drm/panthor: call into devfreq for current frequency")
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---

v2:
- Drop get_cur_freq() and let devfreq report its previous_freq, instead
  of caching the OPP frequency in panthor (Sashiko's review of v1:
  devfreq already keeps it). No new field; 23 lines out, one in.
  https://lore.kernel.org/all/sashiko-outbox-270099@kernel.org/
- Subject was "Report the OPP frequency to devfreq".
- v1: https://lore.kernel.org/all/20261215065505.2002257-1-weihong.guan@gmail.com/

Based on drm-misc-next 49f94d85d7, where it is build-tested only. On
7.4-rc6, which is what ran on hardware, panthor_devfreq_get_freq() has
no devfreq-disabled branch, so there it keeps returning 0 without
devfreq and reads the clock otherwise; the rest is the same.

Tested on an RK3588 laptop (YourLand CodeBook), 7.4-rc6 plus its board
patches and this one, simple_ondemand and the userspace governor:

  "Couldn't update frequency transition information"  0
      (boot, glmark2, idle, pinning; 237 in one desktop boot without)
  sysfs cur_freq under glmark2               1000000000
  fdinfo drm-curfreq under glmark2           850000000 Hz
  trans_stat                                 8 transitions across load
                                             and idle (runtime suspend
                                             and resume between)
  each of the 8 OPPs pinned                  cur_freq = the OPP

Not run: the devfreq_disabled path; there is no devfreq device then, and
drm-curfreq reads the clock as before.

Left alone on purpose: get_dev_status() still gives the clock rate to
the governor and to devfreq_cooling, whose power lookups want an exact
OPP (get_perf_idx(), get_voltage()); with the power allocator they miss
at the six OPPs above. That is the same before and after this patch and
would be a follow-up. The 900 MHz and 1 GHz OPPs running at 850 MHz is
a separate clock question; drm-curfreq keeps showing it.

Build-tested: drm-misc-next on x86_64 (COMPILE_TEST, panthor =m, W=1,
no warnings); arm64 on 7.4-rc6.

Claude Code (Claude Opus 5.5) helped me find the bug, wrote the code
change (the removal Sashiko suggested) and drafted the text, and ran the
tests with me; I checked the code against the devfreq core and the
measurements on the board.

 drivers/gpu/drm/panthor/panthor_devfreq.c | 24 +----------------------
 1 file changed, 1 insertion(+), 23 deletions(-)

diff --git a/drivers/gpu/drm/panthor/panthor_devfreq.c b/drivers/gpu/drm/panthor/panthor_devfreq.c
index 8b215e24b0..9a8e399ee3 100644
--- a/drivers/gpu/drm/panthor/panthor_devfreq.c
+++ b/drivers/gpu/drm/panthor/panthor_devfreq.c
@@ -114,21 +114,11 @@ static int panthor_devfreq_get_dev_status(struct device *dev,
 	return 0;
 }
 
-static int panthor_devfreq_get_cur_freq(struct device *dev, unsigned long *freq)
-{
-	struct panthor_device *ptdev = dev_get_drvdata(dev);
-
-	*freq = clk_get_rate(ptdev->clks.core);
-
-	return 0;
-}
-
 static struct devfreq_dev_profile panthor_devfreq_profile = {
 	.timer = DEVFREQ_TIMER_DELAYED,
 	.polling_ms = 50, /* ~3 frames */
 	.target = panthor_devfreq_target,
 	.get_dev_status = panthor_devfreq_get_dev_status,
-	.get_cur_freq = panthor_devfreq_get_cur_freq,
 };
 
 int panthor_devfreq_init(struct panthor_device *ptdev)
@@ -323,17 +313,5 @@ void panthor_devfreq_record_idle(struct panthor_device *ptdev)
 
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
+	return clk_get_rate(ptdev->clks.core);
 }
-- 
2.47.3

