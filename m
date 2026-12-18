Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 727A660A261A
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:12:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fJt6O3Bw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5FB7D113AD4;
	Fri, 18 Dec 2026 23:12:34 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 82DD1113AD1;
 Fri, 18 Dec 2026 23:12:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id F1BC562487;
 Fri, 18 Dec 2026 23:12:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797635541;
 b=A5RKlIzLjfDpfKzwD0SjGqLjTd/NOjByxGp2m1zbf49JpAjaCfyvZSRAXiPH4wbRNUJd
 MHbvA2NKyznyRnxh1+2nT8wpu1+PMVO6EaVU9cmR1S6HRRlbrmiGqtD8nGQPydYH64uv2
 ahV+ZqHsSyDCAsdwodGLP+bYyTV+IMITnnLJEq5pDFUvnD3dPp+mpsJify57xeSwIMkku
 RyBKVVhUSnY7PisleF1Pt/vny2dz4d3JvfjyzRYyB+HsArAKrNe3mJsHbU1vu1pzIUtoH
 UXf3NXrWN2kKfp4i9DGy2aZFOni9QDlbShf6htbH0u7kzTGfBnCRhy68NctY5PQ2ktQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797635541;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=rKMAtLjGdiY6qiKpcyzV6AX3clylyoYJiM2uMiNB1Ek=;
 b=N/kRdIgsWCyXMWL79WxT50X9TrMgX5vajjtKm2/KwSigfU+Fj/xikn3iRrEdcU3RAUEb
 6Tlsf0GQwsZgmwQRx1pTti9VYYaefUe8JMzbI7Ac48xRHSUrKOPeltM3XbraCY3rL7Yn2
 olErIDtlQ3D8ISWtyjpTM0xd1mFJNmAVTCBRhAV+fDoz8dh8WaBL/TQZgufJYy7P0lKx7
 quIbmfe3JO4FjD21jKCcjaLCIuV6E2nsWRuzDHrTPIEsy9srGuf15ZIeCsj786MqjTXZ5
 9WlCsvD+y2hgHUUkc4aF5Y4iIo5BKh5oBzRlmXD5xm3vp5roc/n6WbGTtRnMtc3yc+Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 146BA1F000DD;
 Fri, 18 Dec 2026 23:12:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797635541;
 bh=rKMAtLjGdiY6qiKpcyzV6AX3clylyoYJiM2uMiNB1Ek=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=fJt6O3BwyefNSY+seM19EdDmxfjr1jyU2VntXsCXaq1cnLKQY0nxiPJLBO3gpi38T
 yf+xUJFYVLbGKssSMI+F/WptCO3HeG1QaO9XW/d6oWuCwaSMsRgF1ymTWem1msJSI8
 DniF05NAndIZ4qlgBrPCVyJybegenAR2pak66E7OxSkBCAzq4NbO5eaTvyXABNCXcX
 WwS3fCKdoXxuSML9uYSRHJFPOromJmT2MEEkToZRtrK2MxlW2L6ldqRVpPjrTAUP8M
 pwgOfhYyTFF5igJqMrpqxRTsad8j1PuUuzcZAaivI2UwXe7nlQWDQubfFsME8h3cbz
 SabvpKLwtQt/w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 8E67D55547;
 Fri, 18 Dec 2026 23:12:14 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay
 <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 19 Dec 2026 01:11:30 +0200
Subject: [PATCH v16 04/70] drm/msm/a5xx: map the A508, A509 and A512 speed
 bin fuses
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-cpr3-gfx-v16-4-34de6f321794@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4950;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=bC/qaTtzzQqDGN5kgv7v3k9FThyzt6SRc/gUoqhgVjc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJb2lAENfXmOFgA47Co/KAJ083Px6r2Xci9WjC
 l+RnEfzGbyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW9pQAKCRCLPIo+Aiko
 1RqSB/0bwz5ESOr209Ypc7xDnVqnBMdlv3RQ3sagarR02O9ZEMaKRq+mDqLLL4I2K+VmI7P0whr
 xuwm809dhLlyaFIJxOj6mo7aNaQtS+AOzxYOyImmx2TNAc4WU7HxZZEp7C16XZYTprHz/DC0Lny
 Pm21jHsSSM+Kmr1LqGcQufpYoMQmLy7BLnII4ShklNLKIyhjCAh21iYRofpb8awzzkBwrcTLfPK
 n8Y7R2M780tyEqzWMjbqnryYZ1cb036ggvu0/GeOsw0NiKc0WoIAEIDMAqwGNR7LjQlCdXsDlCg
 D+S4vwoGrhJLrKeSHK6Z7t+pJ0OT9t4lCjKwfacNJChmtpqR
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

The A508, A509 and A512 GPU OPP tables are filtered by speed bin, but
there is no mapping from the fuse value to the bin: check_speed_bin()
uses the raw fuse value as a bit index. Most fuse values are well beyond
31; on arm64 the shift wraps and picks an unrelated bit. SDM660 fuse
135 lands on bit 7, which the SDM630-derived table enables for 775 MHz,
above the 647 MHz that bin runs, while fuses 157, 146, 122, 90 and 78
select no OPP and the GPU fails to probe.

Add the fuse to bin tables of the vendor kernel to the catalog and use
them when present, and defer the probe while the fuse cannot be read
yet. Leave bin 0 for an unknown fuse, so that such a part only gets the
OPPs every bin runs, and put fuse 0, the vendor default, in the top bin.

Pick the bin numbers so that the existing device trees stay safe. The
SDM630 775 MHz OPP is masked with 0xa2, so the A508 bins are numbered
from 1: the top bin gets it, bins 2 and 3 do not. The SDM660 and SDM636
device trees merge the same table into theirs, with the other OPPs
masked 0xff. The A509 and A512 bins running 647 MHz or faster use bits
2 to 4, outside 0xa2, and get at most 647 MHz from such a table. The
bins topping out at 585, 430 and 370 MHz use bits 8 to 10 and still get
no OPP from it, rather than frequencies they cannot run.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a5xx_catalog.c | 24 +++++++++++++++++++++
 drivers/gpu/drm/msm/adreno/a5xx_gpu.c     | 36 ++++++++++++++++++++++++++++---
 2 files changed, 57 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a5xx_catalog.c b/drivers/gpu/drm/msm/adreno/a5xx_catalog.c
index babd320f3b73..92c284317164 100644
--- a/drivers/gpu/drm/msm/adreno/a5xx_catalog.c
+++ b/drivers/gpu/drm/msm/adreno/a5xx_catalog.c
@@ -58,6 +58,12 @@ static const struct adreno_info a5xx_gpus[] = {
 		.quirks = ADRENO_QUIRK_LMLOADKILL_DISABLE,
 		.funcs = &a5xx_gpu_funcs,
 		.zapfw = "a508_zap.mdt",
+		.speedbins = ADRENO_SPEEDBINS(
+			{ 0,   1 },
+			{ 162, 1 },
+			{ 146, 2 },
+			{ 135, 3 },
+		),
 	}, {
 		.chip_ids = ADRENO_CHIP_IDS(0x05000900),
 		.family = ADRENO_5XX,
@@ -76,6 +82,15 @@ static const struct adreno_info a5xx_gpus[] = {
 		.funcs = &a5xx_gpu_funcs,
 		/* Adreno 509 uses the same ZAP as 512 */
 		.zapfw = "a512_zap.mdt",
+		.speedbins = ADRENO_SPEEDBINS(
+			{ 0,   2 },
+			{ 157, 2 },
+			{ 146, 3 },
+			{ 135, 4 },
+			{ 122, 8 },
+			{ 90,  9 },
+			{ 78,  10 },
+		),
 	}, {
 		.chip_ids = ADRENO_CHIP_IDS(0x05010000),
 		.family = ADRENO_5XX,
@@ -108,6 +123,15 @@ static const struct adreno_info a5xx_gpus[] = {
 		.quirks = ADRENO_QUIRK_LMLOADKILL_DISABLE,
 		.funcs = &a5xx_gpu_funcs,
 		.zapfw = "a512_zap.mdt",
+		.speedbins = ADRENO_SPEEDBINS(
+			{ 0,   2 },
+			{ 157, 2 },
+			{ 146, 3 },
+			{ 135, 4 },
+			{ 122, 8 },
+			{ 90,  9 },
+			{ 78,  10 },
+		),
 	}, {
 		.chip_ids = ADRENO_CHIP_IDS(
 			0x05030002,
diff --git a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
index d31d11ddd34a..db6d5a7e522b 100644
--- a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
@@ -1806,10 +1806,11 @@ static bool a5xx_progress(struct msm_gpu *gpu, struct msm_ringbuffer *ring)
 	return progress;
 }
 
-static void check_speed_bin(struct device *dev)
+static int check_speed_bin(struct device *dev, const struct adreno_info *info)
 {
 	struct nvmem_cell *cell;
-	u32 val;
+	u32 val, fuse;
+	int i, ret;
 
 	/*
 	 * If the OPP table specifies a opp-supported-hw property then we have
@@ -1820,6 +1821,29 @@ static void check_speed_bin(struct device *dev)
 	 */
 	val = 0x80;
 
+	if (info->speedbins) {
+		ret = adreno_read_speedbin(dev, &fuse);
+		if (ret == -ENOENT)
+			fuse = 0;
+		else if (ret)
+			return dev_err_probe(dev, ret, "failed to read the speed bin\n");
+
+		val = BIT(0);
+		for (i = 0; info->speedbins[i].fuse != SHRT_MAX; i++) {
+			if (info->speedbins[i].fuse == fuse) {
+				val = BIT(info->speedbins[i].speedbin);
+				break;
+			}
+		}
+
+		if (info->speedbins[i].fuse == SHRT_MAX)
+			DRM_DEV_ERROR(dev, "missing support for speed-bin: %u\n",
+				      fuse);
+
+		devm_pm_opp_set_supported_hw(dev, &val, 1);
+		return 0;
+	}
+
 	cell = nvmem_cell_get(dev, "speed_bin");
 
 	if (!IS_ERR(cell)) {
@@ -1836,6 +1860,8 @@ static void check_speed_bin(struct device *dev)
 	}
 
 	devm_pm_opp_set_supported_hw(dev, &val, 1);
+
+	return 0;
 }
 
 static struct msm_gpu *a5xx_gpu_init(struct drm_device *dev)
@@ -1861,7 +1887,11 @@ static struct msm_gpu *a5xx_gpu_init(struct drm_device *dev)
 
 	a5xx_gpu->lm_leakage = 0x4E001A;
 
-	check_speed_bin(&pdev->dev);
+	ret = check_speed_bin(&pdev->dev, config->info);
+	if (ret) {
+		kfree(a5xx_gpu);
+		return ERR_PTR(ret);
+	}
 
 	nr_rings = 4;
 

-- 
2.47.3


