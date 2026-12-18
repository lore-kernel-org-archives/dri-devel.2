Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAEF56077021
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:13:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mz2tqBFN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D4FCC113AF7;
	Fri, 18 Dec 2026 23:12:57 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BBA98113ADC;
 Fri, 18 Dec 2026 23:12:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A9B3446017;
 Fri, 18 Dec 2026 23:12:35 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797635555;
 b=U8sGt716OPYPeRYadoYOi82Rsruub8EJHQfnA3Rr40Fic/IERPmndLxpWYn0A2LEaCd+
 +gHXvSZvU2g2gYgCPlokG5RlIMFK26qw4M+FJ9Bmy9KhPLdX40YFZqPdpR2ALEpsE9Hwc
 DXd/yjTcHWfSGKDFXMdEejAh+5kNqDzbUZEeRylw+jHW++rfTxP4wRf+xzHcHiTtZNHAb
 aV13TReaVgHxD+k8XAL9wN7lZ4yxWOPgTBN2QRteNXmtb/TK0itHQVtkK3wiWvLeWSeDG
 g9nVoQIc+NyYIcE52HEdmUI2SLaN8ewfEQell424XEZOQ12m/eUNQzeMgB4NewrjVVw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797635555;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=Eg4x5hlh+IpOHnf2lqXyneF/PB18vRFtkQLgnNwpqo8=;
 b=miX3wRvJlGfIpi20NQ4LcgOxqYxee/yAok8hEXAFuyQ8exrfLeyeH4zzKH3vLNrPjUmK
 3Fw8maemMxQUxlTlVj5Cbcmcp7BpeM3nalw/qoDKHG8usqZTT90g0rkUAn5bTr2vD1kMd
 ql9xTs+f3VTFlD+jHq9a+p6qlwqz4ovE/1mFeLiVbGaZqgGk1wPMAL8YtANTt/uRwY4aY
 nXmjfMtK53ijJxPbQ9ieKnXhwm9PKgDSvzDFetw4ufDZcDSSJsQ75p5c+Pnskq8ENpzy5
 XPrx1CZDJIkKP5GD5DSSOA805SZq30ZQ/7tZcTL/kh2vAa47HTeK8h5slAsWYMnflaA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id DBA8D1F0154C;
 Fri, 18 Dec 2026 23:12:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797635555;
 bh=Eg4x5hlh+IpOHnf2lqXyneF/PB18vRFtkQLgnNwpqo8=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=Mz2tqBFNWLvWQ8Sk4EifgIjj5Vm+rwvpX+kssG73/PPpCYWAe/3uT2ucuygVvshhF
 Txcd8a06EV6ko9tVYJ2+c97iErdfrY7Km1q+tiO9+U0OJ4bkTCNEVkRVdbPrRaMoZ0
 Oyw7/Ru3sX53cy1gX+HDvMHUYe9RFAeujZxCQPJM/nInpsW9APExaBoXRuUoqA0+e0
 u79B5fY0fTIJ/UUAxaFkRG4NfbbJe5OyShQx3p6Dcg+nxleYDFg+Vk0EGGBa5F/6FT
 8NFcW9T8HWutE3DQUNPQiNkl3/ZQG2dE4b2LTWjwWNlo79VJeBKoiEDMcyK3r+kGyp
 KHfRTnS78ryhA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 2868E55583;
 Fri, 18 Dec 2026 23:12:19 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay
 <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 19 Dec 2026 01:11:47 +0200
Subject: [PATCH v16 21/70] pmdomain: qcom: cpr: Use u64 for frequency
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-cpr3-gfx-v16-21-34de6f321794@oss.qualcomm.com>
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
 linux-clk@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Konrad Dybcio <konradybcio@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5665;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=lI7Ezjd/xqcY4BWl0rYBZw4XjemxwsNy8UyHjHXd+Tg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJb2uCtM8XI1mt+fZ3gS1XR76e17brNMCeCf0X
 Q84zof+gBuJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW9rgAKCRCLPIo+Aiko
 1cefB/9qbz28wc1BZtNb8thj6iNJpAHTZlHfXTihx5tCVXM9A4Wg2jiwJS4S1IMI+VtubvXlL+/
 YCu/aAkn9tPvzJkt96++lL1eFbP4r2Xa7BdnbjFVK+2wg1Zq6dfhnyEHqk2NIfXzHmJIBv5/d/P
 aLnpGrQLqJG/e/s4wAjJtpScKt8zmutRtdc0zd/2Kha9ujtIa9YZLzBc+APM7S4T/WThlUwSPZa
 /ozg/cZ4KAOYxj2vjuAdme9aIrnZxx0mk0ooLCrFYAV0zwZT/KIWuQCKEGcG5DIDtPhDICJ43Y6
 G1me0UnRGwKTpWDeDPO/YUsX67yWm1DtTzoauAzNGPuSOjDx
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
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

From: Konrad Dybcio <konrad.dybcio@linaro.org>

32 bits is not enough for over-4GHz frequencies. Move all variables
that operate on Hz to u64 to avoid overflows.

Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
[db: use div64_u64() in cpr_calculate_scaling()]
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr-common.c | 18 +++++++++---------
 drivers/pmdomain/qcom/cpr-common.h |  9 ++++-----
 drivers/pmdomain/qcom/cpr.c        |  8 ++++----
 3 files changed, 17 insertions(+), 18 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/cpr-common.c
index f388263bfb55..50c27d5e14d0 100644
--- a/drivers/pmdomain/qcom/cpr-common.c
+++ b/drivers/pmdomain/qcom/cpr-common.c
@@ -218,8 +218,8 @@ unsigned int cpr_get_fuse_corner(struct dev_pm_opp *opp)
 }
 EXPORT_SYMBOL_GPL(cpr_get_fuse_corner);
 
-unsigned long cpr_get_opp_hz_for_req(struct dev_pm_opp *ref,
-				     struct device *cpu_dev)
+u64 cpr_get_opp_hz_for_req(struct dev_pm_opp *ref,
+			   struct device *cpu_dev)
 {
 	struct device_node *ref_np __free(device_node) = NULL;
 	struct device_node *desc_np __free(device_node) =
@@ -240,7 +240,7 @@ unsigned long cpr_get_opp_hz_for_req(struct dev_pm_opp *ref,
 			u64 rate = 0;
 
 			of_property_read_u64(child_np, "opp-hz", &rate);
-			return (unsigned long) rate;
+			return rate;
 		}
 	}
 
@@ -254,7 +254,7 @@ int cpr_calculate_scaling(struct device *dev,
 			  const struct corner *corner)
 {
 	u32 quot_diff = 0;
-	unsigned long freq_diff;
+	u64 freq_diff;
 	int scaling;
 	const struct fuse_corner *fuse, *prev_fuse;
 	int ret;
@@ -274,8 +274,8 @@ int cpr_calculate_scaling(struct device *dev,
 	}
 
 	freq_diff = fuse->max_freq - prev_fuse->max_freq;
-	freq_diff /= 1000000; /* Convert to MHz */
-	scaling = 1000 * quot_diff / freq_diff;
+	freq_diff = div_u64(freq_diff, 1000000); /* Convert to MHz */
+	scaling = div64_u64(1000ULL * quot_diff, freq_diff);
 	return min(scaling, fdata->max_quot_scale);
 }
 EXPORT_SYMBOL_GPL(cpr_calculate_scaling);
@@ -283,7 +283,7 @@ EXPORT_SYMBOL_GPL(cpr_calculate_scaling);
 int cpr_interpolate(const struct corner *corner, int step_volt,
 		    const struct fuse_corner_data *fdata)
 {
-	unsigned long f_high, f_low, f_diff;
+	u64 f_high, f_low, f_diff;
 	int uV_high, uV_low, uV;
 	u64 temp, temp_limit;
 	const struct fuse_corner *fuse, *prev_fuse;
@@ -305,14 +305,14 @@ int cpr_interpolate(const struct corner *corner, int step_volt,
 	if (f_high <= f_low || uV_high <= uV_low || f_high <= corner->freq)
 		return corner->uV;
 
-	temp = (u64)f_diff * (uV_high - uV_low);
+	temp = f_diff * (uV_high - uV_low);
 	temp = div64_ul(temp, f_high - f_low);
 
 	/*
 	 * max_volt_scale has units of uV/MHz while freq values
 	 * have units of Hz.  Divide by 1000000 to convert to.
 	 */
-	temp_limit = (u64)f_diff * fdata->max_volt_scale;
+	temp_limit = f_diff * fdata->max_volt_scale;
 	do_div(temp_limit, 1000000);
 
 	uV = uV_high - min(temp, temp_limit);
diff --git a/drivers/pmdomain/qcom/cpr-common.h b/drivers/pmdomain/qcom/cpr-common.h
index f3a297860c2c..e52509e99694 100644
--- a/drivers/pmdomain/qcom/cpr-common.h
+++ b/drivers/pmdomain/qcom/cpr-common.h
@@ -42,7 +42,7 @@ struct fuse_corner {
 	int step_quot;
 	const struct reg_sequence *accs;
 	int num_accs;
-	unsigned long max_freq;
+	u64 max_freq;
 	u8 ring_osc_idx;
 };
 
@@ -54,13 +54,13 @@ struct corner {
 	int quot_adjust;
 	u32 save_ctl;
 	u32 save_irq;
-	unsigned long freq;
+	u64 freq;
 	struct fuse_corner *fuse_corner;
 };
 
 struct corner_data {
 	unsigned int fuse_corner;
-	unsigned long freq;
+	u64 freq;
 };
 
 struct acc_desc {
@@ -92,8 +92,7 @@ int cpr_populate_fuse_common(struct device *dev,
 struct corner *cpr_find_initial_corner(struct device *dev, struct clk *cpu_clk,
 				       struct corner *corners, int num_corners);
 u32 cpr_get_fuse_corner(struct dev_pm_opp *opp);
-unsigned long cpr_get_opp_hz_for_req(struct dev_pm_opp *ref,
-				     struct device *cpu_dev);
+u64 cpr_get_opp_hz_for_req(struct dev_pm_opp *ref, struct device *cpu_dev);
 int cpr_calculate_scaling(struct device *dev,
 			  const char *quot_offset,
 			  const struct fuse_corner_data *fdata,
diff --git a/drivers/pmdomain/qcom/cpr.c b/drivers/pmdomain/qcom/cpr.c
index 5a679bb16f1c..dae9476efc00 100644
--- a/drivers/pmdomain/qcom/cpr.c
+++ b/drivers/pmdomain/qcom/cpr.c
@@ -812,8 +812,8 @@ static int cpr_corner_init(struct cpr_drv *drv)
 	struct corner_data *cdata;
 	const struct fuse_corner_data *fdata;
 	bool apply_scaling;
-	unsigned long freq_diff, freq_diff_mhz;
-	unsigned long freq;
+	unsigned long freq_diff_mhz;
+	u64 freq, freq_diff;
 	int step_volt = regulator_get_linear_step(drv->vdd_apc);
 	struct dev_pm_opp *opp;
 
@@ -851,7 +851,7 @@ static int cpr_corner_init(struct cpr_drv *drv)
 		cdata[level - 1].freq = freq;
 
 		fuse = &drv->fuse_corners[fnum];
-		dev_dbg(drv->dev, "freq: %lu level: %u fuse level: %u\n",
+		dev_dbg(drv->dev, "freq: %llu level: %u fuse level: %u\n",
 			freq, dev_pm_opp_get_level(opp) - 1, fnum);
 		if (freq > fuse->max_freq)
 			fuse->max_freq = freq;
@@ -925,7 +925,7 @@ static int cpr_corner_init(struct cpr_drv *drv)
 
 		if (apply_scaling) {
 			freq_diff = fuse->max_freq - corner->freq;
-			freq_diff_mhz = freq_diff / 1000000;
+			freq_diff_mhz = (u32)div_u64(freq_diff, 1000000);
 			corner->quot_adjust = scaling * freq_diff_mhz / 1000;
 
 			corner->uV = cpr_interpolate(corner, step_volt, fdata);

-- 
2.47.3


