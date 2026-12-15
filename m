Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60ED0606A6AA
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 10:43:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LSGm7/pz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AAA4B10E2BB;
	Tue, 15 Dec 2026 10:43:49 +0000 (UTC)
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com
 [209.85.221.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 72D4F10F645
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 10:43:37 +0000 (UTC)
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-490d59c3f0aso313931f8f.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 02:43:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797331416; x=1797936216; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2YOFBrWYYEdSIo4WqrVIyq5vRPwCFclD54Yi8MRjAM8=;
 b=LSGm7/pz0PVKT68aV+1cD/cZvNmYjbMWt8mUjCLN49s+gTlJl0ssmCbE7z+nuLkJD7
 NoGGU9fxQ2K9IQBBaQcyinHkZSCELKGIjKA/1wB90MCAiijoLzSVJGq1faoIeKtWwteQ
 L2gs0xXplh68YBj0kcRjEkECKznkGr2CzsK+zl2z7oVvK+/m8MMwK4vpTqllyNyTbTml
 bkSTPVBmMDR2ssP4T0NzTkmLjXri4kD6LP3ifGLPm7/fxwU9PfVWv5ng4VBLB+XE9fla
 ou1R1bMZCYDhnOxLPzY/RjpjEMe4z3oV+jGL9LQDwd0ZhjkXJOx9hWbf/d3F8lANC/Ut
 OXtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797331416; x=1797936216;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=2YOFBrWYYEdSIo4WqrVIyq5vRPwCFclD54Yi8MRjAM8=;
 b=WsLNCsZ4AmMCqLhRpfFobxNmveVB731u6ZgewQK6W2Rzhx1iRPLkQVq9wZEm1YlxrB
 be/g/dPTniuQhAEpXMIvS9bvajZarEnlbmhZ9bIgw2pUpbaVMUlv+u/dVCNKZ5iO7t6/
 H/jjj4O70voTBYh2ChREVxTMZ02iLnuxDv1+e+dB8fjhjxLajleJiqR54zWgIX/IRlQk
 0cF4B6VrzhpnqQWeeP/el/jcjmxGa/KqHky40iJAJd9f/iQhNk2NyWnWFOzKSjeCxiC4
 gY2ruGfAcbK5ZThPExG54MSw6Nh248ynlMyTdwDBJ5biZcGi6i6Ns3MHwM6ZnfJKelSP
 kHtQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEokKKM28EVKBAlGVXb04uA5NfTGFsDBXcQmp1QlLleaya5IuSdTRSkl2Sqf4z7Ul8JLjxV02/vG0c=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uECDDQ8Z6jTg09YZgUo+VenT3fWicblLV3PpucukmQzrEp22caQ
 dhd+bbd+76BE/nJEngnv/jy1kD2oxinSBC4lSJRP+bm02vF2dcIM28UO
X-Gm-Gg: AZFdTZf0GbMkfRDsaau/iTX2y6TMJuB7PRT6oOyw+IWY4JMQPTyThcHAy7fc8FsPubi
 vFg/qaFc7De99TxgoYlQrJ5WeTqNg2BbkOvO0sLrl907dwgyCo5txw2xZ2HJOKmn+TPszjSQ5Bz
 kVllIBCioC+vh9h1++E3iIpWGW+yP95LseltZmos8iD7gg/MwJ/QV/Dwsy9bDwYAFA3s+DIbIMY
 Za+MBalIWLiejiYYiOS+oqI/egakNzM784dLDAhrahT8cDxtrd+PbfLRS+k9AaIlok9pmb0CikJ
 ZyWqfp+otg+VZIS/8wgWxJQIrVFeUPYEXOVlLP9wFJkQGH8o23PaItdt7wI2dRBq73AKjIkN/TS
 8kjFSDGcvPexGOTfDs9IgH/XeNvr6V4F7NFuCaDooXjIhWCypn7B7PTN+B44yuQ2XYPOJVvZQ8l
 4Kgh0q9ce6HsGmJ/ffiOA2ii481ENKt9uzRMOLtReRDLVQdld+qCuC0b8z0JbrN24mr5UvkL/bJ
 DFbAltHbrKyBQNX3f4uC700EBskOtP9LzJRYmMC+SQqfvTGimhF02so7+N5kc5nIVl9j+K+la35
 m2B/5JKtV+UYZPqMo/MGj43yJk6ekdNv/mpIPsAoSzomE4auyPc9x7pkgGAgASjSG33Ew0z9c5I
 =
X-Received: by 2002:a05:6000:248a:b0:4bf:4439:a67c with SMTP id
 ffacd0b85a97d-4e92363410bmr3106204f8f.15.1797331415681; 
 Tue, 15 Dec 2026 02:43:35 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 02:43:35 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, ogabbay@kernel.org,
 joro@8bytes.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 03/15] accel: rocket: Add RK3568 SoC support
Date: Tue, 15 Dec 2026 11:43:20 +0100
Message-Id: <20261215104332.1959585-4-midgy971@gmail.com>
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

The RK3568 has a single core of the same NVDLA-derived NPU IP as the
RK3588, with a 32-bit AXI master.  Add rk3568_soc_data and its
compatible.

Unlike the RK3588, the RK3568 NPU's compute clock is a PVTPLL managed by
TF-A via SCMI; start it from an noc_init callback with a real rate change
(an intermediate rate defeats the clock framework's unchanged-rate
shortcut).  Powering on and de-idling the NPU NoC are left to the power
domain (genpd), which performs them when the IOMMU supplier is resumed,
so the driver does not poke the PMU directly.

If noc_init fails, unwind through rocket_core_fini() so the core is torn
down completely rather than leaking the runtime-PM and IOMMU state.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.c |  9 +++++++++
 drivers/accel/rocket/rocket_core.h |  3 +++
 drivers/accel/rocket/rocket_drv.c  | 30 ++++++++++++++++++++++++++++++
 3 files changed, 42 insertions(+)

diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/rocket_core.c
index bacd4456d..336354524 100644
--- a/drivers/accel/rocket/rocket_core.c
+++ b/drivers/accel/rocket/rocket_core.c
@@ -92,6 +92,15 @@ int rocket_core_init(struct rocket_core *core)
 		return err;
 	}
 
+	if (core->soc_data->noc_init) {
+		err = core->soc_data->noc_init(core);
+		if (err) {
+			pm_runtime_put_sync(dev);
+			rocket_core_fini(core);
+			return err;
+		}
+	}
+
 	version = rocket_pc_readl(core, VERSION);
 	version += rocket_pc_readl(core, VERSION_NUM) & 0xffff;
 
diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index de71749db..db5f9a8a0 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -18,10 +18,13 @@ struct rocket_core;
  * struct rocket_soc_data - per-SoC configuration data
  * @num_cores: Number of NPU cores in this SoC.
  * @dma_bits: Physical address width reachable by the NPU's AXI master.
+ * @noc_init: Optional callback to bring up the NPU before it is reachable.
+ *            Used on RK3568 to start the PVTPLL compute clock via SCMI.
  */
 struct rocket_soc_data {
 	unsigned int num_cores;
 	unsigned int dma_bits;
+	int (*noc_init)(struct rocket_core *core);
 };
 
 #define rocket_pc_readl(core, reg) \
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index 62ca2b209..cb1e16bc9 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -10,6 +10,7 @@
 #include <linux/err.h>
 #include <linux/iommu.h>
 #include <linux/of.h>
+#include <linux/of_clk.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 
@@ -252,12 +253,41 @@ static void rocket_remove(struct platform_device *pdev)
 	}
 }
 
+/*
+ * The NPU compute clock is a PVTPLL managed by TF-A via SCMI; spin it up
+ * with a real rate change (an intermediate rate defeats the clock
+ * framework's unchanged-rate shortcut).  Powering on and de-idling the NPU
+ * NoC are handled by the power domain (genpd) before the NPU is accessed.
+ */
+static int rk3568_noc_init(struct rocket_core *core)
+{
+	struct clk *npu_clk;
+
+	npu_clk = of_clk_get_by_name(core->dev->of_node, "npu");
+	if (IS_ERR(npu_clk))
+		return dev_err_probe(core->dev, PTR_ERR(npu_clk),
+				     "failed to get the NPU SCMI clock\n");
+
+	clk_set_rate(npu_clk, 600000000UL);
+	clk_set_rate(npu_clk, 1000000000UL);
+	clk_put(npu_clk);
+
+	return 0;
+}
+
+static const struct rocket_soc_data rk3568_soc_data = {
+	.num_cores = 1,
+	.dma_bits = 32,
+	.noc_init = rk3568_noc_init,
+};
+
 static const struct rocket_soc_data rk3588_soc_data = {
 	.num_cores = 3,
 	.dma_bits = 40,
 };
 
 static const struct of_device_id dt_match[] = {
+	{ .compatible = "rockchip,rk3568-rknn-core", .data = &rk3568_soc_data },
 	{ .compatible = "rockchip,rk3588-rknn-core", .data = &rk3588_soc_data },
 	{}
 };
-- 
2.39.5

