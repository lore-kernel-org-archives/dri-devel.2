Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC101606A69F
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:06:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=clPDG0DL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dxF5IPAY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EC27810F27F;
	Fri, 18 Dec 2026 23:06:24 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 07F8F10EB76
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:05:58 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIJQgeg332115
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:05:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 eKkdj+3ewvjnPZnBAEVvRhWB/Vgvym3Uwyf5q7frQN0=; b=clPDG0DL18yOJOk1
 Anrr7FK/w6u9I9G0WXa8oHi24zS3Hb58zDgLjodkjBPjEoHweGI+tnnBSS5RD2fo
 MENv7LheaHSv46CFbTWl4GrqsaaAHmROYb8aT3Z8FeDtmtKVY6TDFw4L+iTve1VR
 lLPLJfXlwEyAVhz9RM8SwCRwjYn9yD47V7uwrhU32p7jj7HdCzozc6Lixx+MHpaY
 F4QIMHne/ZRmut4rI52Tb4E/PovFuZ+d1i6+Mi+IATFQMv4St67yZWYx2e8jW0uq
 buiO4pfaUu+bxG87syeutka/ohGltN0RMsGJEwrRSNraOCjoz+xi+gVmO/0kP5fL
 rQhpPA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com
 [209.85.217.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbbrgq-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:05:57 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id
 ada2fe7eead31-7dd81fdcbc9so787885137.3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:05:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797635157; x=1798239957;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eKkdj+3ewvjnPZnBAEVvRhWB/Vgvym3Uwyf5q7frQN0=;
 b=dxF5IPAYPURQ8HKtDhEaFVwIOzwOy4c2T/qttNdccvXR9uWJ2omFzZf+/tRsfQ3Ffn
 +jsrWsN2vOdmcsdS2JK2Uq1FsExXbQASdfq0GEn+Me5BKH5MdCA7mfMwTby+ZSnza/+w
 Lup3tbBP36/J4DxAepJ/4cxZ3Wqd2aSqN+mO1ZE+U/Cnair0+RxiM1w37vveSeX5TJf3
 RIe7bDV/HuBpxJ5QRfXxZNpoUgjp9l5b5L94CTDTDXluO3oEuz4glfWN0r5SeaQITCLK
 BYCiUX67DjYUxE9RSuCnkzkfwJj7bugzqfnXDPfNNHjM50IDNwhaasqvF7RNDBjnCoof
 CNRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797635157; x=1798239957;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=eKkdj+3ewvjnPZnBAEVvRhWB/Vgvym3Uwyf5q7frQN0=;
 b=DYGmTEHwv0f83QeyCDZmNImCL6f/h0q4+SxIyMAGPbq5EUQADJUWn470sthmyKHFsE
 otI8CVtg79W0hTKCUFkZdwFDnftOZJ8tL734sonZnu53Ei6zWgr4T5TJ7SjulUdWZQyA
 vGByODe9EaCIl/nIxLrPLts9ad7n34eQBCb8VD88fvmHGgB2oiTvUu4CSuxtIGIdmflv
 Eqln4a3tsV9jPuun1Gm2pJekWb8+yZEDD/AYvXO0PQApxPyEwG7rULSLJfbtL4rs5BcM
 aoKUvwK7Hu6bG0hN55Zz74gPQN+faWHZkxZFFXxjAUtWCltSgfwHvZ2LcbN6KX7Vnow1
 2ELw==
X-Forwarded-Encrypted: i=1;
 AL+hErGuSTITjduyq3xDR+30YIJYPqcAZCcO5H+ZC6GXrZkCU0RA5uWK/rWBWqVTjImFGn5MlJ+Wzy3mHMs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEVqE7tBgCketxGXv02VzBtVXZ5gWehQVsmkcb21jnCl7WHUZ3s
 g0pZla0O1OUf1Rfm3z9Y0ivSFTgH0KAHzpn0pAJdkYOiXnFAmdu+RJTkh1ukajQI+BwEVqR0+bN
 60gQu7vXOb5qc49Xgw1Dm1sGjAV5yFUp8lO9opZr2Ji0PQDklyZNhMr7xl5Z1NsqzQ63imxU=
X-Gm-Gg: AZFdTZcPjEbHEH46zsRKjoH+YgKcaI6J3wxFyHUrFZciAsNIED3WbpOELp8iZj+zmuY
 oJqaQpic2FXhrwE6QX1pVYzDbvOHVltzHCBXTlTlI8EGnRmOfyE7weoacgea6kH0Nz4bqCu2YYO
 NKeeLVt1+aSXoxDVnvqRl7/o5RjuTaEZYewMzwMvtP24y8M7ptkHXhNBaATMULx8cHO2/k+swre
 aVhdsgIcW6pj3fEocZRdPdnL4bUfvIiYbnfoKNw+HJen82U7MnfzWVUYQG5iDUC1DUdhYtUV7m0
 BYrI/IZTltJfSWtmXv6eZ2CYev0J5cw5eJhwlyMcGaoIP+06YdjMlslOIA0Sukw8Y0DZdu1XEPn
 lc9GITubyg2o6T/LkT0TFhnXKaZegKmkBx3AnPok9muBcEve5e+rEApITbBhLvKHRtEDC6OsLNJ
 30iUoMXJR3otcpjQIFkNIAY4AgwMHZPFSJsvoOEyXTvT30GvocoCo7k3R1w+GX8ib+Y9/MqGDu
X-Received: by 2002:a05:6102:688e:b0:7db:1828:d61d with SMTP id
 ada2fe7eead31-7dd9088b50bmr65270137.8.1797635156814; 
 Fri, 18 Dec 2026 15:05:56 -0800 (PST)
X-Received: by 2002:a05:6102:688e:b0:7db:1828:d61d with SMTP id
 ada2fe7eead31-7dd9088b50bmr65220137.8.1797635156313; 
 Fri, 18 Dec 2026 15:05:56 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.05.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 15:05:54 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:48 +0200
Subject: [PATCH v16 04/70] drm/msm/a5xx: map the A508, A509 and A512 speed
 bin fuses
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-cpr3-gfx-v16-4-1c47a84870e3@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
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
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Oleksij Rempel <o.rempel@pengutronix.de>,
 Jon Hunter <jonathanh@nvidia.com>,
 Romain Gantois <romain.gantois@bootlin.com>,
 Robert Marko <robimarko@gmail.com>, Bjorn Andersson <andersson@kernel.org>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
 Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
 Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org,
 Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4950;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=bC/qaTtzzQqDGN5kgv7v3k9FThyzt6SRc/gUoqhgVjc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwfXbw+Z4nZCI+wyaXjYLp4Npv9r5+cWf106
 9GTsnlTasiJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8HwAKCRCLPIo+Aiko
 1Qe8B/9zWAaBilOhiszeWoh6iF8yCU+xqGkmM4OxBnoHVi/lSu4NbpnpWP8s5QztEnzko7DtnIf
 D6E2wIlrE6lCPOF7xkhyi0w7BqcbOWvgV9jp0uICXgOXR1WmL6UplTd67iN8z7+TGb9IIdYJZBk
 /HK5VmGxgq9C0n2H76qRjQT2nPV+BLLtQrEFUMrwhQ3sb8IVr7QpLNE10RFV9blBXHKlFKk6YAL
 kdg3fNf8FwdAowhT9+1itJbFySo4wFBsdId0zpU8x3YYp1JBKrgn8vHyjpUItnIiTqXAfl7yTgi
 J84hppwuqEZs+O+xZf8wsfuDFdbxW+OMGqS3d2refSMpEBL8
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: 5_n7O2FB8J0bZNaCEVLUIpcPzzZ6JamO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX2R6DiXfW6sWt
 aPuz+dp89qviLFq7lSxqPPFDIbJDCNJC7laygjlk9Ya4e+5jbjnPrPpcNgTdTG5jNM2ZGoIq9Ec
 bNw/PXKLPS/PcMKPlSeELUF/flpg+B4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXyuXObI0K6Uer
 SfSFBWWfhijdKVVct1cgvdCq7k28CuWeV16OJ7eaTijBvGhgi7+jh14VhHGifGn5lYFQJirpk0d
 NTo8lqTDjWa7hQQxelG1pYalg2ji8W7JD3ki5AMP40/zUJPlOhCFTs451ZmCmnXt/+tdIjg+AW6
 zp7VlneXJdpbhf5wRLMwoEbCP42OCsH+ycSpSt6+xPr4tc31seVNYtS7+0rclRplZO+GCKOY+sv
 kT0YuHEIkhtt59qaZJE/+vzElZBy6VGNFzKrxSkH9ZtwBPv8tz5h/iKb74foqCiK7fI02xA6hXI
 wdwn/wtijoIBIZ+cKp6H1VEyJLfASFjLDZhJ7ZU6ne+zdNMNMEWGs8I7GepYswDlqoPiGiCPu7t
 Ru/NRwu98JDa2KxNBuL327SdA6hMwtspf6HNmm86npWhpj5BXVC25UvBWpNfwuCWiYGVd0Xu2Ev
 GgTCa4agTlTNxlgsyUQ==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25bc55 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=U5uHxgJEBKFnPN0ct0wA:9 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-ORIG-GUID: 5_n7O2FB8J0bZNaCEVLUIpcPzzZ6JamO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180092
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

