Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17BB9606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 05:31:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm3 header.b=Ky7Eoof3;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=KkW7ZHHF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7D61010E2D7;
	Tue, 22 Dec 2026 05:31:05 +0000 (UTC)
Received: from fhigh-a8-smtp.messagingengine.com
 (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 133CF10E2D7
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 05:30:55 +0000 (UTC)
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
 by mailfhigh.phl.internal (Postfix) with ESMTP id 6D7201400239
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 00:30:54 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
 by phl-compute-06.internal (MEProxy); Tue, 22 Dec 2026 00:30:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gahingwoo.com;
 h=cc:cc:content-transfer-encoding:content-type:date:date:from
 :from:in-reply-to:in-reply-to:message-id:mime-version:references
 :reply-to:subject:subject:to:to; s=fm3; t=1797917454; x=
 1798003854; bh=Lw27Vlm3aWUDw8VL5hxqRj41F4tRxsEI7c/T0gpSkIE=; b=K
 y7Eoof3Zbg3Rr3wdA9cAEpKb3YiUQswi8J0kq3Km7uSXIMNEAcdPjWuZvHq5n2va
 VsBSWynEo4QlfKSEeJ61+TUf7C2dnQheA04KcV2fFnpEW+spi9EKwLx9Z0+uXukK
 XqZaMhql9/h5stKXhZ4uVa8vtUG/AJulGBURNOi17xBh6upYkjgQftrAmgLDBzoa
 w152Xl7ucsEfq9sOgPGOcLDdAAW0mxzFNkLOAsoFkfFdMz7HXQ6rU7z38eOp47hq
 pgwSU3SQF505RV4P386+Yxnxdc7lH+KRQOm9aFaKRjSjgRh2jxgD5yIqaGEmZCE2
 AHaChJjVFYWh/Bqf5yTSA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:date:date:feedback-id:feedback-id:from:from
 :in-reply-to:in-reply-to:message-id:mime-version:references
 :reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
 :x-me-sender:x-sasl-enc; s=fm1; t=1797917454; x=1798003854; bh=L
 w27Vlm3aWUDw8VL5hxqRj41F4tRxsEI7c/T0gpSkIE=; b=KkW7ZHHFOKsSzm6Ki
 qM65PlzTZtdHtvqNw7/+qceZHd/M7hneNb+ZQTLTWJ7n0qMHIyKZLwdBM8Rbv/wB
 wHTNCiv2i2gEd8BjgaXNazdQYiE+kqy3SPmOXYZGVfvKqPgWDpCKasdtnlj6SHoU
 pkLJk6+KAaX1QMMCQ5SoIGlQ9YRsmen/H25z3Xh2BNaQz1UVTC5qjSpvpI0rvE1b
 frWXvGzRsZy/BskliEh+wdpaIhjakEL0+3QmsVEeESDpid8JjQF/IJchRbWPSWAm
 4Pen/n7GCy8HiZqECG8lKgoC1z/WwrR7pU5S0dpGIYQ0Ukiih4SexChbdtaBarVd
 dHnvg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=gahingwoo.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797917454; d=gahingwoo.com;
 mf=PGdhaGluZ0BnYWhpbmd3b28uY29tPg==;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+;
 s=fm3:rsa-sha256:Gzj3A59JoJbLpTfNA5G+tAjaefMyO24MTz65BabtDMJQeZ1
 LSMcqyACoFa+Wed40RVf+OXr6x9f3BeRe3rqPZ795luRXS7hHxrvgkdLZRnOh0O+
 ion9PIsJphUAaLGAep3p7tV8XRo0Mb+lb5h8Dx+WkGoMYECr7bu69t3irKtI8KNH
 bQ5Gp0WJ6NtnwkCFJOQ0BDtLlT+qMY7dYhRqb0zF6I5PGSS26YDG54g/3jMvG5x8
 WSb/GBlLS7SQgw9gb+ig+h9U345hxXxf8EoLYO31VMwQ2QuHOF26HDdZ84obtXiB
 cq9hiO4gGnZ6T840e7BCv2uZi22CgLSagwFvMew==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=11;
 hn=cc,content-transfer-encoding,date,feedback-id,from,
 in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:gtB3ANnBqgnhXyyNViyOtRljVuBT5v8kes+ZJ9fR7Qs=:65a/3qaGudeBLtYRUqdc1Bb7ydrPuHoQJOsv5Eh+vEw=;
X-ME-Sender: <xms:Dgsqa5RMeF_u5lJTSp1-zXATVS34hKfWkWuoCRFt1IO7pt-4eMYqYQ>
 <xme:Dgsqa9J65kmwoYfPa0na7gb-3F2vI_GEbMg0lQEvK4cwsLS6wOpaJp7u98H-ij4bU
 iJ9OdVqgePlsvcwGhxBVqmEeXKXx2mzCAHNXpQMFeMEnqkVVoTMCJNf>
X-ME-Received: <xmr:Dgsqa6Z47HrVy9ReUGfwHQmEuEzX2w1KmORtTWbhY6LriwyGk4a6cFDo31DqGShpd-Eik8CQrQtDnnO56z1wcNxp-LJ_h1wOFP6EuVzx7Q>
X-ME-Proxy-Cause: dmFkZTEJRVVb0XZvEkVBi2LWgQ+2xDVIahvC8JEiFm6m8IpCC7ihvVJI5tr/pWcMnnCVH+
 luUCYZvCLBQdDvtNVzjryWg9RXiIXyFUQwyzJeOxhODs9JxnrOlxE8L03FlrX4b9l7The7
 nb3EOHfVbyvz3rcO1plDTnmVehRQjU5pqufnTxtOLp7u1kMB1syC9IuZdIzkwlAtbVNIr4
 gkHSoxlhLgOPzQoaP6/rGBpFxw52IavEb93K+ur+X/jvuuwObbe2yFdj/YKg7P61iLIvbW
 8u5jTfX5MqL17rfoyBZonpLNLs8sWOan6ZN15hc7YGflClJjUmWNl3SXACqK4dNjEKZwEI
 0IKiWWOxxAedFuSG6RuleRYdXtF1Qooow8XxTFfSbb+U1QwgUnGjyCdvOzSmpJqrtotymN
 vMcn/4h/VDDD7oBnVvvGw+CGwOfYh0O5n63hyblVmOPtCwcgmjBcJYlTME3LUein35t6p1
 V5MZG2YXl1z6A1LhPsn3gOlLT/Tknb1V8dgR+S/4pwRIrLTE27fUmOz+heRfP+yo2oV+Q2
 vXzG+V24x0r2MhpXynjxxscNBCkVZv/JJTzf/GkQtDYYcKL5RlthfpcGGM5uLOOKHjMDDJ
 IFEkR9Mz/8g3l4nc0299I+Dxz4ZjtF+8bwGf90HPf7+mnsCscq+2VwMAZhSw
X-ME-Proxy: <xmx:Dgsqa7A9vEXmujhSXjls_um7yHlvo0HgpKNoJc6K75otWZXub2dyaQ>
 <xmx:Dgsqa8X1Ch4alOuoJdzpUnSWbQRCOc-e2PY4aS46WAY0uhAC2Lagjw>
 <xmx:Dgsqa01vPd3vOLb1JTzEoreHxzZSC4whoFbFX3xVWotWfc51gGOIOw>
 <xmx:Dgsqa9VJC9DUUtfc4FwnxwzOWlzt-t87cf6Y3DFk5O6W0GoSh-zXLA>
 <xmx:Dgsqa-9x6Ra5ne7WV71j2sCGfv9ivNWfF-5-fl8YMzORBgTvcuL4nwtk>
Feedback-ID: i7a5e4b5f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 00:30:45 -0500 (EST)
From: Jiaxing Hu <gahing@gahingwoo.com>
To: tomeu@tomeuvizoso.net, heiko@sntech.de, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, joro@8bytes.org, will@kernel.org,
 robin.murphy@arm.com, p.zabel@pengutronix.de, ogabbay@kernel.org,
 zhangqing@rock-chips.com
Cc: ddrake@baylibre.com, royalnet026@gmail.com, sidong.yang@furiosa.ai,
 ulf.hansson@oss.qualcomm.com, abel.vesa@oss.qualcomm.com,
 sebastian.reichel@collabora.com, chaoyi.chen@rock-chips.com,
 shawn.lin@rock-chips.com, finley.xiao@rock-chips.com,
 diederik@cknow-tech.com, alchark@flipper.net, leonard@lausen.nl,
 vlwwwwww@gmail.com, jeff.hugo@oss.qualcomm.com,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 iommu@lists.linux.dev, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH v19 3/7] accel/rocket: take the core clocks and resets from
 the devicetree
Date: Tue, 22 Dec 2026 18:29:42 +1300
Message-ID: <e2bba709ff5b38aed366c801d37a7cb2b517fd53.1797916149.git.gahing@gahingwoo.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797916149.git.gahing@gahingwoo.com>
References: <cover.1797916149.git.gahing@gahingwoo.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RK3576 NPU core has six clocks and one reset, the RK3588 core four
clocks and two resets. Take all clocks and resets the core node lists
instead of naming and counting them per SoC; the binding defines them
and dtbs_check enforces it. The driver only uses them all together.

On the RK3588 the resets are now deasserted in devicetree order, srst_a
then srst_h; before it was the reverse.

Suggested-by: Daniel Drake <ddrake@baylibre.com>
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Reviewed-by: Daniel Drake <ddrake@baylibre.com>
Tested-by: Sidong Yang <sidong.yang@furiosa.ai> # RK3588, ROCK 5B+
---
 drivers/accel/rocket/rocket_core.c | 25 ++++++++++---------------
 drivers/accel/rocket/rocket_core.h | 13 +++----------
 drivers/accel/rocket/rocket_drv.c  |  4 ++--
 3 files changed, 15 insertions(+), 27 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/rocket_core.c
index c1458423cb69..4a7b1fcd7627 100644
--- a/drivers/accel/rocket/rocket_core.c
+++ b/drivers/accel/rocket/rocket_core.c
@@ -21,20 +21,15 @@ int rocket_core_init(struct rocket_core *core)
 	u32 version;
 	int err = 0;
 
-	core->resets[0].id = "srst_a";
-	core->resets[1].id = "srst_h";
-	err = devm_reset_control_bulk_get_exclusive(&pdev->dev, ARRAY_SIZE(core->resets),
-						    core->resets);
-	if (err)
-		return dev_err_probe(dev, err, "failed to get resets for core %d\n", core->index);
+	core->resets = devm_reset_control_array_get_exclusive(dev);
+	if (IS_ERR(core->resets))
+		return dev_err_probe(dev, PTR_ERR(core->resets),
+				     "failed to get resets for core %d\n", core->index);
 
-	core->clks[ROCKET_CLK_ACLK].id = "aclk";
-	core->clks[ROCKET_CLK_HCLK].id = "hclk";
-	core->clks[ROCKET_CLK_NPU].id = "npu";
-	core->clks[ROCKET_CLK_PCLK].id = "pclk";
-	err = devm_clk_bulk_get(dev, ARRAY_SIZE(core->clks), core->clks);
-	if (err)
-		return dev_err_probe(dev, err, "failed to get clocks for core %d\n", core->index);
+	core->num_clks = devm_clk_bulk_get_all(dev, &core->clks);
+	if (core->num_clks < 0)
+		return dev_err_probe(dev, core->num_clks,
+				     "failed to get clocks for core %d\n", core->index);
 
 	core->pc_iomem = devm_platform_ioremap_resource_byname(pdev, "pc");
 	if (IS_ERR(core->pc_iomem))
@@ -106,9 +101,9 @@ void rocket_core_fini(struct rocket_core *core)
 
 void rocket_core_reset(struct rocket_core *core)
 {
-	reset_control_bulk_assert(ARRAY_SIZE(core->resets), core->resets);
+	reset_control_assert(core->resets);
 
 	udelay(10);
 
-	reset_control_bulk_deassert(ARRAY_SIZE(core->resets), core->resets);
+	reset_control_deassert(core->resets);
 }
diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index 0b7e82ae7ef2..c25a33427b16 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -27,14 +27,6 @@
 #define rocket_core_writel(core, reg, value) \
 	writel(value, (core)->core_iomem + (REG_CORE_##reg) - REG_CORE_S_STATUS)
 
-enum rocket_clk {
-	ROCKET_CLK_ACLK,
-	ROCKET_CLK_HCLK,
-	ROCKET_CLK_NPU,
-	ROCKET_CLK_PCLK,
-	ROCKET_CLK_MAX,
-};
-
 struct rocket_core {
 	struct device *dev;
 	struct rocket_device *rdev;
@@ -48,8 +40,9 @@ struct rocket_core {
 	void __iomem *pc_iomem;
 	void __iomem *cna_iomem;
 	void __iomem *core_iomem;
-	struct clk_bulk_data clks[ROCKET_CLK_MAX];
-	struct reset_control_bulk_data resets[2];
+	struct clk_bulk_data *clks;
+	int num_clks;
+	struct reset_control *resets;
 
 	struct iommu_group *iommu_group;
 
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index e62a20edeca7..b72f4fbd8e29 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -269,7 +269,7 @@ static int rocket_device_runtime_resume(struct device *dev)
 	if (core < 0)
 		return -ENODEV;
 
-	err = clk_bulk_prepare_enable(ARRAY_SIZE(rdev->cores[core].clks), rdev->cores[core].clks);
+	err = clk_bulk_prepare_enable(rdev->cores[core].num_clks, rdev->cores[core].clks);
 	if (err) {
 		dev_err(dev, "failed to enable (%d) clocks for core %d\n", err, core);
 		return err;
@@ -289,7 +289,7 @@ static int rocket_device_runtime_suspend(struct device *dev)
 	if (!rocket_job_is_idle(&rdev->cores[core]))
 		return -EBUSY;
 
-	clk_bulk_disable_unprepare(ARRAY_SIZE(rdev->cores[core].clks), rdev->cores[core].clks);
+	clk_bulk_disable_unprepare(rdev->cores[core].num_clks, rdev->cores[core].clks);
 
 	return 0;
 }
-- 
2.43.0

