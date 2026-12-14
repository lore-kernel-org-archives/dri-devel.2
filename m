Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA362606A327
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 06:46:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm2 header.b=DAG+ICnq;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=NfWvmf+s
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1AE1710EBA8;
	Mon, 14 Dec 2026 06:46:38 +0000 (UTC)
Received: from fhigh-b4-smtp.messagingengine.com
 (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2B96910E548
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 06:46:27 +0000 (UTC)
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
 by mailfhigh.stl.internal (Postfix) with ESMTP id B44557A009D
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 01:46:26 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
 by phl-compute-02.internal (MEProxy); Mon, 14 Dec 2026 01:46:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gahingwoo.com;
 h=cc:cc:content-transfer-encoding:content-type:date:date:from
 :from:in-reply-to:in-reply-to:message-id:mime-version:references
 :reply-to:subject:subject:to:to; s=fm2; t=1797230785; x=
 1797317185; bh=024bFK4F3xLzh/RkaTDn0UFVp2LvnmJpcq0f8NX+lUo=; b=D
 AG+ICnqUokoL9cwVMdnWLdpXKMkG9uiiFWAYEXtsxS3ctaEygSvhcrLp5dWtkKiR
 5EFscd/YxixO4UF4qA31PuW2nE9i5FPnvd5Go9DsmM+U5HHpKWtwruLlJlq/3UqR
 ZCIeo5S4Ch0tFEqcoMR9MKK46lroE1mChAhgxC/onsejoPwibNqvXZ+iIzO9HeiZ
 s8oVr1Q/oHF4clx8KCRdi5rVf6HWfuHU/4PdLrZ0vdBT9iKSNtjGC7wdieMm2Olb
 T3/467HR99PkoHFoTp/sT1m+QD4WQ2mkMbwqF85pj4GZ2IRHt+TusS8SP0FQPOUf
 G1Cr3TPq/JX9l5WxmVh8w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:date:date:feedback-id:feedback-id:from:from
 :in-reply-to:in-reply-to:message-id:mime-version:references
 :reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
 :x-me-sender:x-sasl-enc; s=fm1; t=1797230785; x=1797317185; bh=0
 24bFK4F3xLzh/RkaTDn0UFVp2LvnmJpcq0f8NX+lUo=; b=NfWvmf+shN7fYIeft
 zdjb6c2snyyWHnEDKbLyEigCMcyyi007brtACdLMB/cbYhtu/jszS8p3+Ag09Sro
 x8YLTycXLCF6CAoki4F0vG8yu2uV+XGDdhWJDzc87OZ1LoaYWysfPt+Kt+wtpMIy
 ty0585nYfZhZJOihY7h7BG4x1lTj8Ck2oM1cY8StkyzRrZ5+jPfRKjbyWG2G1b0y
 4IWYcsMLJX+WmxVD0pYfG9cujEzC50j8fAz/zbOsWiJMlO6WLQsVhGtIcLp/8R3+
 1vl8TFAdI+h4HEqfSOpeFu5q/rqIDv1Z8gEminKJNsKcljCwzx747R2flz+uDoLK
 /jTgQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=gahingwoo.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797230785; d=gahingwoo.com;
 mf=PGdhaGluZ0BnYWhpbmd3b28uY29tPg==;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+;
 s=fm2:rsa-sha256:nNuvQZxN30LB4DTTOpNQUhH/Rsxp6GhTgig5PZ0zYp81/7C
 PJGFy5JdJPqsE/IrlnbHo6wBJ0ouZsUBIlPu0YqDVMGawAAXPNplVmIsHU//Zejs
 U+D6+s/51rXpF0CfJs4L+upujJDAqF+to0t0ZI/xeFzeBk3lX08ToeV99VVaviWP
 jKKWc70+SqCSb4MKnLVRSv40Huyoimaiea89+kT5WQNdxguwx63n9wiOr0no1mOL
 Z2KuUHCTA19uP7cVcwjKuWSST/HgkJj+xgToy7fbXLwVFWTsyZ+/n+fZ7A4UnfbB
 KEkcFO4AZIe2o9385LXwLxxQtm5pNjRBhj2lsdg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=11;
 hn=cc,content-transfer-encoding,date,feedback-id,from,
 in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:RU5QLzkZl41eklfoVqd34pB8r0YHNmYA+cuZa1cv8Eo=:ADhNv+3hVhXfxNS7ZqV3stGSsCqwFXC2GHJswljq2Y4=;
X-ME-Sender: <xms:wZAfa_FcIppYhesAoMzjikrbB_dui8aGoq97jWXpNCJHno0IDQ29kw>
 <xme:wZAfa2U2N6Hg2zpgKayUeyWk6Hd6xBCXxWKbGT_NbLa_m2Avp2yQYKW7JnpJb4NKY
 lqLilTedUsI5wWdcS1jALsWs38Y04CmKZyWMMxphDCKcn1ShkoQ-o4e>
X-ME-Received: <xmr:wZAfa3x1uyL9yfCS4N7vB3LqqUV9saQ069o26x_6Bf6TqANLfQVuHVEq58GAk7JV996w5tAtQ3iwH6_Ci9nGe3efNkeEzQDYUFlIasDjoA>
X-ME-Proxy-Cause: dmFkZTFV6Peve8AF4UtBbf6vSMY+YUYJuAbTa5jWLhShVbiaz3u9rQzitBf17Qtw1SEuyN
 cRdEYKzeycyus34h5ck5b6tGCyVZALt8deur6TjGwmHgpWEAhfTs9UztH00kM9HT/7xdxz
 ugfB4+6i18pC1q/Qe64NpjQpmKPb6bTP1eGMVs6Gz0k4QYg77TdyU4SMCZBZVuwBdfWr1z
 F4u/CFVoRCnzM14YScu9+rvHiG0/sT+lnJsDknzCo6qJ3TOUENNFKVnpGCdtp7iQqBs49Z
 qX1faXSzXu2kuDmnf9lVmygk1ZKs5j+/VA8+e3oab3hNPEb27EqVW/Um9p0JFWKIm4CTVE
 WhXlGnA3xRT9WV9I0hdYF2lZVhvvzW6BS0V/Kiwh1CI6xBWDVRrFuuz3qKElPOMf6sDSKf
 JxCzEZJJ8e70FvjSfz6cJ1Ba67zpFlVPds8KVrRq5zMa8x4VQfp4Ndvr8doOXDxWV81xDP
 +gAzdA3Vxvv1PozmMxb8kRAMauw8RxlGfyZoLjjE2GqSE7+Xuyw6Z8WvGD6E+llxcqWirc
 ic+uQ0Pph2CKmpSr5JkhTrmtCga/bdyNHV1EKvJ9BKK0navWKOmUlwckuXRTxbrPF3nPFR
 lS3q4RKO/O4rOvZxCG4zPUiC5HxPfr1iWaZ1twTfxoiob+Us5m+9OxefA4+A
X-ME-Proxy: <xmx:wZAfa7RrZuy6ilwUuUbAnRHfZ1T7SXq1Ci8d69tUdn2n2BqJQ803BA>
 <xmx:wZAfazjkEpEPxs3ZzeKwoDYO1t9NIG6PHeUkEDVCJfMjp8dmt-YUEQ>
 <xmx:wZAfaylcaeS4CTgHwviWBTYA_gLKUK0U_TkN2MMYTNkTac7lz3Kbkg>
 <xmx:wZAfa2vokvRcE73ohrotzbZygdRu1AgORxnG3VZMc3dpNeLspKYccg>
 <xmx:wZAfay8xoxHPBhiWdKdcnwarOFui_SLz1uZk5XD11sIt37ALFgT1DZuD>
Feedback-ID: i7a5e4b5f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 01:46:23 -0500 (EST)
From: Jiaxing Hu <gahing@gahingwoo.com>
To: Midgy BALON <midgy971@gmail.com>
Cc: Chaoyi Chen <chaoyi.chen@rock-chips.com>,
 linux-rockchip@lists.infradead.org, Tomeu Vizoso <tomeu@tomeuvizoso.net>,
 Simon Xue <xxm@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>,
 dri-devel@lists.freedesktop.org
Subject: [RFC PATCH 2/2] accel: rocket: Do not kick the RK3568 NPU clock to 1
 GHz at probe
Date: Mon, 14 Dec 2026 19:45:54 +1300
Message-ID: <20261214064554.3678160-2-gahing@gahingwoo.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214064554.3678160-1-gahing@gahingwoo.com>
References: <20261214064506.reply-rk356x-amount@gahingwoo.com>
 <20261214064554.3678160-1-gahing@gahingwoo.com>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RK3568 support starts the NPU by asking SCMI for 600 MHz and then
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

Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
---
 drivers/accel/rocket/rocket_core.c |  9 ---------
 drivers/accel/rocket/rocket_core.h |  7 -------
 drivers/accel/rocket/rocket_drv.c  | 25 -------------------------
 3 files changed, 41 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/rocket_core.c
index a50a8023d..ac2156565 100644
--- a/drivers/accel/rocket/rocket_core.c
+++ b/drivers/accel/rocket/rocket_core.c
@@ -118,15 +118,6 @@ int rocket_core_init(struct rocket_core *core)
 		return err;
 	}
 
-	if (core->soc->noc_init) {
-		err = core->soc->noc_init(core);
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
index fd29043bf..c56f448c0 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -28,8 +28,6 @@
 #define rocket_core_writel(core, reg, value) \
 	writel(value, (core)->core_iomem + (REG_CORE_##reg) - REG_CORE_S_STATUS)
 
-struct rocket_core;
-
 /* Per-SoC differences, selected by the of_device_id match data. */
 struct rocket_soc_data {
 	unsigned int num_clks;		/* clk_bulk count: 4 base, 6 with CBUF */
@@ -42,11 +40,6 @@ struct rocket_soc_data {
 	 * 64-bit register commands: 2 on RK3588/RK3576, 1 on RK3568.
 	 */
 	unsigned int pc_data_amount_scale;
-	/*
-	 * Optional callback to bring up the NPU before it is reachable.
-	 * Used on RK3568 to start the PVTPLL compute clock via SCMI.
-	 */
-	int (*noc_init)(struct rocket_core *core);
 };
 
 struct rocket_core {
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index 49f991160..98871720e 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -10,7 +10,6 @@
 #include <linux/err.h>
 #include <linux/iommu.h>
 #include <linux/of.h>
-#include <linux/of_clk.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 
@@ -305,29 +304,6 @@ static void rocket_remove(struct platform_device *pdev)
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
-	if (clk_set_rate(npu_clk, 600000000UL) ||
-	    clk_set_rate(npu_clk, 1000000000UL))
-		dev_warn(core->dev, "failed to set the NPU compute clock rate\n");
-	clk_put(npu_clk);
-
-	return 0;
-}
-
 static const struct rocket_soc_data rk3568_soc_data = {
 	.num_clks = 4,
 	.num_resets = 2,
@@ -335,7 +311,6 @@ static const struct rocket_soc_data rk3568_soc_data = {
 	.task_con_16bit = false,
 	.dma_bits = 32,
 	.pc_data_amount_scale = 1,
-	.noc_init = rk3568_noc_init,
 };
 
 static const struct rocket_soc_data rk3588_soc_data = {
-- 
2.43.0

