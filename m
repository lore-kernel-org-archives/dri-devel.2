Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A0D3606A688
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 18:27:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=e0b3VE66
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CFA9F10E7F6;
	Tue,  8 Dec 2026 18:27:07 +0000 (UTC)
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com
 [209.85.128.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1314410E7F6
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 18:27:01 +0000 (UTC)
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4b79502c27aso357705e9.1
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 10:27:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796754419; x=1797359219;
 darn=lists.freedesktop.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=gQuHZ8TedwloQGWOlRgeKSHIyFS1SQXBqBMPwXl0UeA=;
 b=e0b3VE66eg59aR15JdIGYHlrSNvdOQKcEz5uCyb1QMktYG4Z/4mxJ8aqvmsEn7XGSa
 /j1HOhzyPjZr6Sc6PXwoCN7KXJFkuSFpxGjKXX7BSuVc7Iumw3KXegtv8eAWZ9L5ypm0
 vvQSToBIw1y73VBgooz8cTSXwNGOkFHHnBRhbLDQANPcn8g44vonrm36T1mTqnJ2t9MB
 GkB9dj21R177bBGJkV4P9WYbbYS1vuBaI/mtm8pBPecWGCA59H/igg1AsR6omKu5tB+z
 d2jlfwmbGVuobv5xN6UA/sST224h8k4mip42wAEIaQOAUtjGNKryfKdfsi3Ccw8+aqva
 styQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796754419; x=1797359219;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=gQuHZ8TedwloQGWOlRgeKSHIyFS1SQXBqBMPwXl0UeA=;
 b=K+c6VrGouKZAD+297yPLuSkEOmng5UBzWAQjOQKUj7q9rqwPxW1VF3zrPejNV2IIgi
 kj0e4xNbFSsNApDjYParh+ikDe5md1xhwzgTct+G+Ta3vS9kJcIAkOZl6o641EBH+SwS
 nJ7Jk4eN5U41lTM68X1pJMRxvvfiyDxVyFzdeY0WMoytjOsWfXqJH4Uy7eVTy8RCTGnm
 RCFFs6AxwNvhQuXhkjf7WYitlQc13ymHM39t9l8s1Qs9CmbTG3Yl/HMhcanbT9op5Agn
 R31TyQ8GyXQ6/zxDNvXV1CKP92wq235zaeIaKQkdSVV27BZ444/w+L7A3oQTeyAE3uHD
 be4w==
X-Forwarded-Encrypted: i=1;
 AL+hErEDV2P6oe7oo8JeVjfwVMQ//NqvD5rl2rz+5jaCbWiJLtdaMKLifMZ63Dt+iiP7Uq3IQo6R9cxw+2k=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/R91UhLKor/413Q5GAmUluc7+onh/9C9fZUo7AeNz/+jvkXXx8
 74z7FQ5oc+XXwP8r5sRk6cbazUYjCRr1rcNitRilqwDyq99SkTJVV5MYQV+lvMaIMcI=
X-Gm-Gg: AZFdTZcjcQOXkLdXyA+NTR+tFAyfxpKag2TgCKswL38j4jQcIZuplX9ABWg613Db4qb
 tiwedDfcwC5OT+EVfd5SY/XAHN5OJq2/aFMcdgwzqEi+PwnWHsZyU4qdBEoN7Cf2gCB2exupEkv
 VMxcSboq4WxVJLoLKzuvftUIQt6+gyKIsepppe471uUqTLPQFIurT2URdsNNe34bsRHm5Y+eXom
 GFoR/Pe4P8/msrDOI2SGVXunQqtJo8l0KNA+yTmpYaoZ0bCZH1BGbe6q26qcTvKzgyivVMgVNFM
 +FdL3eGM4herDHPrFEu9RDdVA+wwekq22hhkIW/gCjA+rz2xvyur72E9WroTnQ4P3dMsk0J4djE
 v3DFdvgENMcMHwegAGBSA0jQVzeKwiTdnGMAg+7g72t3LdLCMs5chxvaTh3G8xmNdDMsmj6tJ4C
 nmfJC3wVYoJo6nZhOlKXI8mrPzPIC3ZowZq82HDKX2vTmijt4D9bL3XgT+vSfLrNw6ohA70T5Ta
 Z4LR7ozxPcz0A6A7IuhdoXHZ2yG0fox2t0X0lpToGx0DEAqG8u/XV8AjRhTdVnxa0cVGRFZd0DC
 2sqzTA7ebQ/oKews8EvpQN22FkHpnV6zIA1XjBnYagw4qNB6
X-Received: by 2002:a05:600c:5486:b0:4ac:86c9:b09c with SMTP id
 5b1f17b1804b1-4bc0ed1114bmr4225545e9.13.1796754419502; 
 Tue, 08 Dec 2026 10:26:59 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc0ed61f92sm2665725e9.0.2026.12.08.10.26.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 10:26:58 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Tue, 08 Dec 2026 19:26:48 +0100
Subject: [PATCH v2] drm/etnaviv: hold the core in reset while runtime suspended
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-etnaviv-rpm-reset-v2-1-fb986c0c611a@baylibre.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22NQQ6CMBBFr0K6toYOBcSV9zAsaB1kjBQyrY2Ec
 HcBXbp8yfvvz8IjE3pxTmbBGMnT4FaAQyJs17g7SrqtLCCFQqWQSQyuiRQlj71k9BikhrwyYHN
 VWi3W3cjY0ntvXusv+5d5oA1baDM68mHgaT+NavN+/Sz9049KKtnqvCzUSRcZVBfTTE8yjEc79
 KJeluUDIiQnhscAAAA=
X-Change-ID: 20261023-etnaviv-rpm-reset-4259b2c517c4
To: Lucas Stach <l.stach@pengutronix.de>, 
 Russell King <linux+etnaviv@armlinux.org.uk>, 
 Christian Gmeiner <christian.gmeiner@gmail.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Simon Lenain <simon.lenain@thalesgroup.com>, 
 LECOINTRE Philippe <philippe.lecointre@thalesgroup.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, etnaviv@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2879; i=jbrunet@baylibre.com; 
 h=from:subject:message-id;
 bh=VrWyQNfuyj0qq7UczgWaTNqWnhL8nQNaItDbTExUaVg=; 
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNkS3h+zk65mr87kbnD9vGT2ki2Nes23Y9JE0vhvP3C4u
 3ylxqMzHaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZhIcSAjw5I9Wz0WmfQU3+Lj
 /XGLb/p9aZmA0G2Bnxsdo7uPXnrXK8zwT39u/0N/Zs1ux28PBNo9jyumK25ZMd9G51z7b/MGzf3
 n+AE=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The reset is asserted at probe and released once, in etnaviv_gpu_init(),
and is never asserted again. Runtime suspend only stops the clocks, and the
power domain may then cut power to the core. On the next runtime resume,
the domain powers the core up again while the reset is still deasserted.

On the Amlogic A311D NPU, the power domain lifts isolation on a core that
is out of reset, which locks up the SoC on the first runtime resume after
a runtime suspend. Toggling the reset again solves the problem.

From an existing comment in the driver, the reset must be deasserted with
the clock running, so handle it together with the clocks. This way the
reset is properly handled whether or not CONFIG_PM is enabled.

Fixes: 6bde14ba5f7e ("drm/etnaviv: add optional reset support")
Tested-by: Kevin Hilman <khilman@baylibre.com>
Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
This was found while running the MobileNetV1 demo with Teflon on the
Khadas VIM3 (Amlogic A311D).
---
Changes in v2:
- Drop the _rst rename of the clock helpers and keep
  etnaviv_gpu_reset_deassert() as suggested by Christian
- rebased on drm-misc-next
- Link to v1: https://patch.msgid.link/20261030-etnaviv-rpm-reset-v1-1-f45761846329@baylibre.com
---
 drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
index 2744a2b6e74e..9faf52889922 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
@@ -842,12 +842,6 @@ int etnaviv_gpu_init(struct etnaviv_gpu *gpu)
 		goto pm_put;
 	}
 
-	ret = etnaviv_gpu_reset_deassert(gpu);
-	if (ret) {
-		dev_err(gpu->dev, "GPU reset deassert failed\n");
-		goto fail;
-	}
-
 	etnaviv_hw_identify(gpu);
 
 	if (gpu->identity.model == 0) {
@@ -1669,8 +1663,14 @@ static int etnaviv_gpu_clk_enable(struct etnaviv_gpu *gpu)
 	if (ret)
 		goto disable_clk_core;
 
+	ret = etnaviv_gpu_reset_deassert(gpu);
+	if (ret)
+		goto disable_clk_shader;
+
 	return 0;
 
+disable_clk_shader:
+	clk_disable_unprepare(gpu->clk_shader);
 disable_clk_core:
 	clk_disable_unprepare(gpu->clk_core);
 disable_clk_bus:
@@ -1683,6 +1683,9 @@ static int etnaviv_gpu_clk_enable(struct etnaviv_gpu *gpu)
 
 static int etnaviv_gpu_clk_disable(struct etnaviv_gpu *gpu)
 {
+	/* The core may lose power: keep it in reset until it is clocked again */
+	reset_control_assert(gpu->rst);
+
 	clk_disable_unprepare(gpu->clk_shader);
 	clk_disable_unprepare(gpu->clk_core);
 	clk_disable_unprepare(gpu->clk_bus);

---
base-commit: 1fc19b0580073a577dd996939b57365958ce7354
base-tree: https://gitlab.freedesktop.org/drm/misc/kernel.git drm-misc-next
change-id: 20261023-etnaviv-rpm-reset-4259b2c517c4

Best regards,
--  
Jerome

