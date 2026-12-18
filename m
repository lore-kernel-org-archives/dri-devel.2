Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8E82606A331
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:14:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=njF/Iqvy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 94C6A113B47;
	Fri, 18 Dec 2026 23:14:01 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CDF24113ADC;
 Fri, 18 Dec 2026 23:12:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C7D76411AD;
 Fri, 18 Dec 2026 23:12:54 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797635574;
 b=3Vp/+FgpLMk18IeFfN76/Uqj1IHWtpJ9q67QgFkY9GrRdBFYuDDd/2YOImiD8hHD7pvr
 rt2SuvQQkZEVSTOU0L3Mdc1THQEiglxZBJJ+GQxcgB7eSYp39INcMiHjIMCLQw4NEY6iV
 tHGLz7EpBbJuQedb+uXdqc2G4LPcFQH06LcMVwKv0fjAvWKtNR/sLvf9OgM6rnIzuT0cW
 DVSNAMyuDmgzY2DS9kElWzHFUJZzzLwAIRw6YBNynIm1Q8MEZ9ZwFxo0LGsyV0mX1Ksl7
 xMbUgMsYBV0VRvSDbc9E5jFVN0IH+PqUisNefI5VTIpFnThxTbiK2+YLT5CgudAVvoQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797635574;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=GVESLK5kfXF10dl2TFMwZ5ZE3qyYk9qeDhwZcwfPqE0=;
 b=DKKkX1O4P9jeeCUBhdRxO30m7gkhi4daEN9kwOpccEReEVOLfTimUPOqflG0jE/5qgiE
 ZvOZiJinll6cMbBBpYWaj0YQRiyxVEVniH5gmCuGhLrGL4TRebKQ3qsFjeCjaqiCb2Bey
 1ZNnBXN7vBitkstNvFMU13KVjddA9Dx48vqXAsY5daYappuUP7UCvjDXtSapnchckc3KD
 4wNCuO8kJw/9aWUUTGJW+aCwdYsUhK9pRZ1OeVgyAkFeXeHyxGLz1mE9QDAGTFtNtxCYv
 v095RcWEAhjQmGipXFUVGAMEkj+AQ+YHmr/5g4uHpWcuKkq6b2GRcZmoUGVMQVRx9fw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id BA2311F011C9;
 Fri, 18 Dec 2026 23:12:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797635574;
 bh=GVESLK5kfXF10dl2TFMwZ5ZE3qyYk9qeDhwZcwfPqE0=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=njF/Iqvy/WPZppKgk2SYSiB8eCC73T8+REfHb53DgdvY1p+8SP2WR6Rg/a+rBDe28
 EoXqbERedMpgyGYQyL3607N5k8ixCyMIPPsLYlnu8/RXAouZsL3PBJ+z2y1LJ+Ffzb
 qeOlDHFs2nzkG0GbS158UajJf72jfXd3BLoJqH9kz5xW1W5z3XTamme8KzZ/cvgQ2h
 /SdW1WfI68pgrNj6JmfDXiJBjzrAsEHtBSTK3VgXxlldBv4BbzZaMXHxzBIt/j+gF6
 Nj1SHoBqj22nHCx9qjNZYDGinI4/G7bL+NYYyLdBTVDDCnxldx9QCwt79KVtSeR+0P
 CJSaKvbA48hgQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 4F84D555F9;
 Fri, 18 Dec 2026 23:12:26 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay
 <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 19 Dec 2026 01:12:18 +0200
Subject: [PATCH v16 52/70] cpufreq: qcom-nvmem: attach the MSM8996 CPUs to
 their CPR domain
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-cpr3-gfx-v16-52-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jordan Crouse <jordan@cosmicpenguin.net>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>, Oleksij Rempel <o.rempel@pengutronix.de>, 
 Jon Hunter <jonathanh@nvidia.com>, 
 Romain Gantois <romain.gantois@bootlin.com>, 
 Robert Marko <robimarko@gmail.com>, Bjorn Andersson <andersson@kernel.org>, 
 Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Ulf Hansson <ulfh@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, 
 Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>, 
 Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org, mfd@lists.linux.dev, 
 linux-clk@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3167;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=rFAWTRBZ/q9tiIg/Mc4cgjMoJg3eTZ4rfRQPAqWJvbY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJb2/JJQvcc4ISNpFOx6KTa/YEXq9X8LUYR8w8
 ymqauetDgCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW9vwAKCRCLPIo+Aiko
 1Ye4CACYutO1h0oZ4JZFGsV6KrlAmtaScjpCFQwgGw+qj9zL59X3i6Zw1T30ekMrpyay1QUdh92
 TcAW/0NGvYf+IK1WXuRAASKRiCLUKyX1PynNe+FR7dKPVsE1nqOqypewBGfXuoXmmTP0YMuVQ+x
 Tq0kWJUMpK7DxoKmH7cGUZyX1EHJwVEEpleBuqzqx4Q/Z/17IG8M2qnswp60sy0iO6QFtRiEHVW
 pFtP+leq6DvXe+wV3i73b/x+4+r9bLuKGh1bjjvDH7+tRB8Y4ooF2VH3wmRUKzBXUHz7Fq1zw/g
 Sv8WX6Lb1qFJBbALtO75yFD5a/KF1Zfa50J10yarPU2PSlDJ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Content-Transfer-Encoding: 7bit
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
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The MSM8996 CPUs have to vote the CPR level of their frequency, but the
driver never attaches them to their CPR domain, so the levels required
by their OPPs are not voted.

Attach the "cpr" power domain on MSM8996 and APQ8096, as on QCS404.
Existing device trees don't describe it, and attaching it by name would
fail there and take cpufreq down with it, so skip the attach when the
CPU nodes don't name their power domains.

With the CPU operating points requiring the CPR levels, setting up the
OPP table defers until the CPR driver has probed; don't log that as an
error.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/cpufreq/qcom-cpufreq-nvmem.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/drivers/cpufreq/qcom-cpufreq-nvmem.c b/drivers/cpufreq/qcom-cpufreq-nvmem.c
index 3f933a434526..809fb2565017 100644
--- a/drivers/cpufreq/qcom-cpufreq-nvmem.c
+++ b/drivers/cpufreq/qcom-cpufreq-nvmem.c
@@ -55,6 +55,7 @@ struct qcom_cpufreq_match_data {
 			   struct qcom_cpufreq_drv *drv);
 	const char **pd_names;
 	unsigned int num_pd_names;
+	bool pd_optional;
 };
 
 struct qcom_cpufreq_drv_cpu {
@@ -446,6 +447,13 @@ static const struct qcom_cpufreq_match_data match_data_kryo = {
 	.get_version = qcom_cpufreq_kryo_name_version,
 };
 
+static const struct qcom_cpufreq_match_data match_data_msm8996 = {
+	.get_version = qcom_cpufreq_kryo_name_version,
+	.pd_names = (const char *[]) { "cpr" },
+	.num_pd_names = 1,
+	.pd_optional = true,
+};
+
 static const struct qcom_cpufreq_match_data match_data_krait = {
 	.get_version = qcom_cpufreq_krait_name_version,
 };
@@ -556,13 +564,15 @@ static int qcom_cpufreq_probe(struct platform_device *pdev)
 		if (config.supported_hw) {
 			drv->cpus[cpu].opp_token = dev_pm_opp_set_config(cpu_dev, &config);
 			if (drv->cpus[cpu].opp_token < 0) {
-				ret = drv->cpus[cpu].opp_token;
-				dev_err(cpu_dev, "Failed to set OPP config\n");
+				ret = dev_err_probe(cpu_dev, drv->cpus[cpu].opp_token,
+						    "Failed to set OPP config\n");
 				goto free_opp;
 			}
 		}
 
-		if (drv->data->pd_names) {
+		if (drv->data->pd_names &&
+		    (!drv->data->pd_optional ||
+		     of_property_present(cpu_dev->of_node, "power-domain-names"))) {
 			struct dev_pm_domain_attach_data attach_data = {
 				.pd_names = drv->data->pd_names,
 				.num_pd_names = drv->data->num_pd_names,
@@ -631,9 +641,9 @@ static struct platform_driver qcom_cpufreq_driver = {
 };
 
 static const struct of_device_id qcom_cpufreq_match_list[] __initconst __maybe_unused = {
-	{ .compatible = "qcom,apq8096", .data = &match_data_kryo },
+	{ .compatible = "qcom,apq8096", .data = &match_data_msm8996 },
 	{ .compatible = "qcom,msm8909", .data = &match_data_msm8909 },
-	{ .compatible = "qcom,msm8996", .data = &match_data_kryo },
+	{ .compatible = "qcom,msm8996", .data = &match_data_msm8996 },
 	{ .compatible = "qcom,qcs404", .data = &match_data_qcs404 },
 	{ .compatible = "qcom,ipq5210", .data = &match_data_kryo },
 	{ .compatible = "qcom,ipq5332", .data = &match_data_kryo },

-- 
2.47.3


