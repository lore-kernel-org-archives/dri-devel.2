Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45DB3606A321
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 10:44:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HEyYNRw5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 827D310FD83;
	Tue, 15 Dec 2026 10:44:39 +0000 (UTC)
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com
 [209.85.221.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4DFD610F61D
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 10:43:43 +0000 (UTC)
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-48dee593f18so466468f8f.3
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 02:43:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797331422; x=1797936222; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NGA6g7B7Z1PgpAi40CRBkgGrJuO5fBzhBFX4r8Xi9C4=;
 b=HEyYNRw5OJ13OgtlTr4wZoq1jst9MabLC0BGuQ6sSZ9vhSfnMVFNobW0inPmYBL7Tg
 s8XewMWT2DwVHviM494QAMLN3mGlV8D3bCN3Ey3UuTy6m1fvCTwvtJYymnxQzxOFjebV
 YIzR5yREV3yprZJFJc3qGkjm7M84IRsKl50ltR04WtFwzn5V1G26MEOz3rN4O2hnbJln
 WNOyOmENUwTeTXIQb/V4G2ZvbxQZv0fpBiHbydGykU0PGow2p+P/vwBMNC9J2eRpJPW4
 B/wcBa8d+B9RV/P5npYBUYGJMKPW54izwj9vFXKzPi3uapjds5cPu7ekVnqqtvHhwdaq
 j2Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797331422; x=1797936222;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=NGA6g7B7Z1PgpAi40CRBkgGrJuO5fBzhBFX4r8Xi9C4=;
 b=v/ECEEyeCuNDCqQa1Z01+ngqqEucAQxtGSzvdUpjJ0XOubqzm/UQCqqdsLqIAJ0I52
 fxoetNz8SYetfFDrt9CRb7r2eJW7RUwkWNUiLaNoVdXbNu7EHx0uaQuBKW8KqJs+48i2
 EPAYHI7ZJ57osmgXBRO1S/w805G11oWwZactimjFH6RCRKhamzsWiaHDNActV/lxZIxw
 RupOzd0nGALC8Y5pn3QVyr8Sslk17k0Cl73RokS9uqHjjuE39u7nSSNS6P2SAsDv6DTB
 9fgGQZ9wwkVV1QLn3iqsKnnsSWL/cE6P+8nyJJ0BmyZbLX4dH4oJFfEl8UIOhDBsqMms
 szSQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGdymoG746QW9azR2zlOIr+0/I40NTm8tXFKHe4rS8A93za1TbLPuMX5EV9TAG/bTaWf/WpbtJqC/Q=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFEq9GV9E+iEXR4FE9GGksQoJaMGVnUDGOpoMCjGm4RxHCXOhQV
 xRF6ZFHTHaPoGJsweI3R6+rwGseDF9MbpLJQkHn3bBy/nPnmhrXTQRuR
X-Gm-Gg: AZFdTZfIl0TvicHomRPr3cK4DCgBqbBndjeMZEYGAHjT5vkw4oRP3BRfE92LYPkNPGw
 lllaAwTDLAHk8z3BfnZEaIOZQhM2b1rw32hxjf38y3lQanzrmspiwBDYP/Y9jpYnxvVZT+M87I1
 Lzf6zpiO4y8L0QxgulKC4n8UC6FZuQdOozq8oAxZXr/D3jPhb9KKueqfjwPGD1dQHSkj85VQHDV
 sBVX8mtxPCg+iW/L9eEZe8d4+/zL67htANDgGBIheyL33lKVvBmLbBXM052oO56i/iaq2OzqqU8
 6uesWzSJXT1dK508liFzqwDSmn1wQ9nQ8Zdeq8eKsrJiy++yQ6ATt29BPYZlKRu1Q1kv+X/dXYt
 SiuGcSbzUl8GrkfKrp0HVBCbaaiP8Rpk76nsF76lmsQ3B8ezF5hqgQF0KKBHKg6UzZDJz96FDBF
 DUxrfBIJLJ1HSkKB2uZtSbRKaTjExCP+bleC0ozfMI0cvzyxZXfsXJg3P7c2GsSF15weTp8CIbr
 9WipXd6iK7KsRzVBTjJfr8Xe2nsxHllXjs5GctAFlOhrFr7ON2v2HTbSeAna7MUsVBYxIwBrRlw
 jhJCOJtWz67kfQESlPEgrm/3EJ/dJQ4hDMCaDL/2Dh/anh8KYRaJC0eQuaRuzyddTWTYiDfX4s8
 =
X-Received: by 2002:a05:6000:1868:b0:4dd:46df:f17d with SMTP id
 ffacd0b85a97d-4e558ccac15mr15416673f8f.40.1797331421499; 
 Tue, 15 Dec 2026 02:43:41 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 02:43:40 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, ogabbay@kernel.org,
 joro@8bytes.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 Midgy BALON <midgy971@gmail.com>, Jiaxing Hu <gahing@gahingwoo.com>
Subject: [PATCH 10/15] accel: rocket: Do not kick the RK3568 NPU clock to 1
 GHz at probe
Date: Tue, 15 Dec 2026 11:43:27 +0100
Message-Id: <20261215104332.1959585-11-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Midgy BALON <midgy971@gmail.com>

The RK3568 support started the NPU by asking SCMI for 600 MHz and then
1 GHz at probe. Drop that callback and leave the rate to the device
tree (assigned-clocks), and later to devfreq with an OPP table, as on
the other SoCs.

- 1 GHz is above what the vendor runs this NPU at: its rk356x OPP
  table has the 1 GHz entry disabled, and in TF-A every rate from
  600 MHz up comes from the NPU PVTPLL ring, whose length is trimmed
  per chip from OTP. Requesting it unconditionally, at whatever
  voltage vdd_npu happens to be at, is not safe.
- It is not needed to reach the NPU: with the PC_DATA_AMOUNT fix the
  NPU runs jobs correctly at the 200 MHz assigned in the device tree,
  with the power domain doing the power-up and NoC de-idle.
- In this tree the rate set at probe does not last anyway: the core
  goes back to its boot rate at every runtime suspend.

This removes the noc_init hook from rocket_soc_data again, as RK3568
was its only user.

Originally-by: Jiaxing Hu <gahing@gahingwoo.com>
Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.c |  9 ---------
 drivers/accel/rocket/rocket_core.h |  2 --
 drivers/accel/rocket/rocket_drv.c  | 23 -----------------------
 3 files changed, 34 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/rocket_core.c
index c8cbb96e0..f542c43e0 100644
--- a/drivers/accel/rocket/rocket_core.c
+++ b/drivers/accel/rocket/rocket_core.c
@@ -93,15 +93,6 @@ int rocket_core_init(struct rocket_core *core)
 		return err;
 	}
 
-	if (core->soc_data->noc_init) {
-		err = core->soc_data->noc_init(core);
-		if (err) {
-			pm_runtime_put_sync(dev);
-			rocket_core_fini(core);
-			return err;
-		}
-	}
-
 	version = rocket_pc_readl(core, VERSION);
 	version += rocket_pc_readl(core, VERSION_NUM) & 0xffff;
 
diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index f3062ae0a..d154ac271 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -18,13 +18,11 @@ struct rocket_core;
  * struct rocket_soc_data - per-SoC configuration data
  * @num_cores: Number of NPU cores in this SoC.
  * @dma_bits: Physical address width reachable by the NPU's AXI master.
- * @noc_init: Optional callback to bring up the NPU before it is reachable.
  *            Used on RK3568 to start the PVTPLL compute clock via SCMI.
  */
 struct rocket_soc_data {
 	unsigned int num_cores;
 	unsigned int dma_bits;
-	int (*noc_init)(struct rocket_core *core);
 	/*
 	 * PC_DATA_AMOUNT counts the command stream in units of this many
 	 * 64-bit register commands: 2 on RK3588/RK3576, 1 on RK3568.
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index 9f567082c..250f4225e 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -253,32 +253,9 @@ static void rocket_remove(struct platform_device *pdev)
 	}
 }
 
-/*
- * The NPU compute clock is a PVTPLL managed by TF-A via SCMI; spin it up
- * with a real rate change (an intermediate rate defeats the clock
- * framework's unchanged-rate shortcut).  Powering on and de-idling the NPU
- * NoC are handled by the power domain (genpd) before the NPU is accessed.
- */
-static int rk3568_noc_init(struct rocket_core *core)
-{
-	struct clk *npu_clk;
-
-	npu_clk = of_clk_get_by_name(core->dev->of_node, "npu");
-	if (IS_ERR(npu_clk))
-		return dev_err_probe(core->dev, PTR_ERR(npu_clk),
-				     "failed to get the NPU SCMI clock\n");
-
-	clk_set_rate(npu_clk, 600000000UL);
-	clk_set_rate(npu_clk, 1000000000UL);
-	clk_put(npu_clk);
-
-	return 0;
-}
-
 static const struct rocket_soc_data rk3568_soc_data = {
 	.num_cores = 1,
 	.dma_bits = 32,
-	.noc_init = rk3568_noc_init,
 	.pc_data_amount_scale = 1,
 };
 
-- 
2.39.5

