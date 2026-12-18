Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FC2C606A6A0
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:08:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hmdorfHD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KkNUQYp9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E12CB1137FF;
	Fri, 18 Dec 2026 23:08:03 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3E87F10F2B4
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:07:51 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIJQPlE1238269
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:07:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 v1Z1nPRjjSKr00BhsmQO43PEuzTgxCmwwilDy2jE9Gw=; b=hmdorfHDuahlzm/X
 2ZVng2U0MyflRriD4WDIMS5pnb2UGUjlfmkExMLeV/4hYPchixjg8nV7gVOazU4v
 QQcYUxgieWPjy7ZE4DL2hbbmYBQvoO3Btjqaay8PnzUzP3kauuJFetVwA0i76UOY
 nrJ/Syzkl5pD+N3iFt+F/NHWll+Jo4VlzDBBcKltPhgmsBbfBZke6Lfz/PWsugty
 RCsHaGs2PT3fyuL8xhmH8QKLR6Ll/98qMcI9ZiFAiLDnLQUKIuanRk/vEX4HWaFp
 YL3TE/P98TZL3kpJfD+dr4K4+yZO+Jk/6HVamzpckBzgLSReHTnad1nlY6wQalB6
 jPF9XQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn50e2630-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:07:50 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-544019b1831so43479881cf.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:07:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797635269; x=1798240069;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=v1Z1nPRjjSKr00BhsmQO43PEuzTgxCmwwilDy2jE9Gw=;
 b=KkNUQYp9Z7wp47rEOcVr3K9UBwFlWTzlecVEUS8Cpb9P0zaVLVZz1+wlMfJ5SDH92O
 fb+F6h6yZDDebi2t1ySCFhStbwXaP4EhoYOEfWdnJF2b7CYHIWqgcW0T6aFQ2ExuHQcH
 8WC9SL3q0d+x3iEOV0lAcaGsygPhUljjz/mBOAhUgKPLwMdqdCfshfN2RgxyBAqTwpgX
 noGhSXelcwIIPsVl3CQS5fBmxkuCwn+RM8mxgysCgf8xPYJZaht/LzLjaKlswsllOYcL
 VFwdlh2YPF7qPjtNnyWWuk3TLxSP66OvQ9llO3QTiJ7qUd/A4aSjGSGpWs/HhYdchluo
 ec7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797635269; x=1798240069;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=v1Z1nPRjjSKr00BhsmQO43PEuzTgxCmwwilDy2jE9Gw=;
 b=sarnfJdbnJ26xidDByzsADEL+UTEVUY58ds67cl/0yGq3MRvjO0upIFFPmI1hGEMIM
 0cLudOws11KiMf5g3MBHfNlugs9FFSL/upC2tDJecBphye7hO7VWBC5K3bYdYr7gx5E6
 4FjpxxjxSss4x22/3wGfocFLRO8uRixnby9jaGNQCuqhbxxhnCMHL7kRnAi6ebtarbIs
 9aweBHyqaFzv68qcmmWFO7BTU7qtFWCi8bQxjKFY8oX596jhUK7gIbAL7NvruQVbeE99
 5TgZn+ViPiz8toO6WzGgYHQwFwvKEDJgxiZLywJovmqooGoii0TAnjUTZnO65Y9jmy49
 EXkQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHkXi4eYrZOpRxU+4GUFcHdpCGPuQb0gO8UJckUEIQSoFgPBNuQngUGQFnMFB9T7jXXLbbaISubyEo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uExnOjMrZwstImEZFP+BmSQEt/1s0ebmB3IgLzg8+VGzn3Ltgwz
 ij0rKY0DzoRVMUZizCmkN6fMbkvgVp70GqevQdUi7ZQDrrjvEKEhIEt4qq58vHkFKQp0WEvZaGa
 rHKRjMQp+LjW0lvk51q+7hdOz6fKrVxPu8jh1TSCRmx6yKWXkoKNR1gZpZQOEZw2Z7hth55Y=
X-Gm-Gg: AZFdTZehBjval3Xm6gZZLZ46maIrHSULy4cEtLM7hcNs9JnYAWoF8NcFL8gycsndVQY
 j8MAVmaAF8+l/0NUrHFzXxXwPsB0Oe/H6ObwUPDoubcOelVQVg5LzfARkk3dO2g3TnQj4VxAbaU
 p+AQTLmnwm8jOyblPC+xnABdNjRTHXkFh1ESYNK/l05MPv/1rUbc7hCl7ziuXMKtE1mQc2LFPpx
 UMZCBUFfYbo4m28dfGy8DP1l4OeJRNKNLv+YpDJR7iKLAEFR+b5dPfOvV/GfKs9cmyOiSA42aFz
 zxKk5TFTx2k1CB8xoxY3Nza+uKXdbPDA1DNEI1Qr/vTiYnmuV4ewFJKTdT2wSyAyYTaO9+lUd06
 5IH7sf3yASxfpVklptHp9TZDrgIQjPSwaojBaN6kbcNBh0gCBGmNH3ZPsqhJyEE8U0txEmacNyT
 aG0W93SAC5CH43kOr1uprlyyIkDNmRB6r5VgDFqsVsgDjQ0XFDEyE13JiOB7hczPbpkqmg6hBH
X-Received: by 2002:ac8:46d2:0:b0:560:3093:d7b with SMTP id
 d75a77b69052e-5606a51ad33mr745331cf.42.1797635269215; 
 Fri, 18 Dec 2026 15:07:49 -0800 (PST)
X-Received: by 2002:ac8:46d2:0:b0:560:3093:d7b with SMTP id
 d75a77b69052e-5606a51ad33mr744261cf.42.1797635268496; 
 Fri, 18 Dec 2026 15:07:48 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 15:07:45 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:25 +0200
Subject: [PATCH v16 41/70] pmdomain: qcom: add the SDM630 GFX CPR4 driver
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-cpr3-gfx-v16-41-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6794;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=QisbfguSU9okE8ptZpCvRjV4D0szoIqQRWMZNcADVto=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bqHpOHp96td9qeuGPzy71/ngTJ/E5wvXhv6yY5ndXn+
 yQ3rxfP62Q0ZmFg5GKQFVNk8SlomRqzKTnsw46p9TCDWJlApjBwcQrARBrOsP8zfpDpblJ8/bXO
 oaj+izs/SnXF+cYlql2ewDF7xptco9Nv9itObqn9G7vCw9G5669Kq9otlVhll8mRuae6V9g5/42
 pqa4PYwjhl7Q10zUQ+Jz/ZnkeT2X/8l07xaUKD3g2dqwq+Wg3b6N1SnOw3vX3gQW3OeZ+NHxaZf
 84iPVP2MWJjhrLS4QOTDJu8nrb8uNoG0NMnWxPTcN5Htf4rS8Sk5Y3v1aUrjTr6zJZmriGU7NyS
 WZ+h9WJFK4JvcGeSp69bWZeNhNWhKdVb3UJPTW3PUbs0CXT5/Iey15/VLKxsqhk8nw/e4/vN82V
 os01/O9X/9h1/+/ZqaX/xVfMtDd2n1izycB61s4znKovAQ==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=DbaCOftW c=1 sm=1 tr=0 ts=6b25bcc6 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=Mujjh0LLWPmugvqZsaEA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: w9LN9NdSsTBDVdZsfjP_0zhGHTTd5fbF
X-Proofpoint-ORIG-GUID: w9LN9NdSsTBDVdZsfjP_0zhGHTTd5fbF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX6q3nWin2enTo
 il1g7Ty+iYgRNN2QwraydBvUkMksyVwweYl6/SDv/hGDbjxdiQBpIFBh92thiZ0yI2mhgBXoqeO
 xVbt2RZzvEjb6p+37MZKhkWL5OQVDUvnAar69FRa0WSLZaSwTXGjOyGRyO+JEE5DS7YYToYUHSa
 EiiMjpH3RST+FL7VA3DnEDEZbtM3FCenhyd4FgKdT0n3S9MEMjM6agL3cqXW+k8WRI2nI6lKPHk
 5Ti0j7XAjMiDsnO6ZdV98WlTxU31KT787chjs3X9aNLoukj489HPvhAexWGkGKYK3rq7g7unfZE
 zFghyODz+0fH98st+W8UhQniP6Cra3794uJrsN9Rw33M96cWGC9aUpMrudZZ+fiKa1+z0UGwV4o
 f7usdVsqIWp7G6avAW+7OSMMT5TPi2A/SAm1QpVVwwvK4+u8NhEzA7oC32KNqe5OIvawbO0Febb
 I1lAGlIKMwvg4zKPGng==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX94otz7vKqmWb
 GlEHmTFul+SiEsIgszV5BaNJComIVgY8ZdFxWOlSa1s3a/l55hw8xLD03bBMb5NaDuXqu9QlDgd
 keWD7t7gXWexQelH/k5xgd0T8gjQcyc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 phishscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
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

On SDM630 and SDM660 the GPU has no separate rail. It runs from
VDD_CX, and at the lowest GPU levels its memories need the low-voltage
accelerator setting. The vendor kernel switches this setting from the
GFX CPR driver around each voltage change. With the GPU voting CX
directly, nothing switches it.

Add a driver for the GFX CPR4 controller: a power domain whose parent
is CX. Its performance levels require CX levels through the OPP table,
and on the way it switches the selector bit in the TCSR. genpd raises
the parent before calling the child when the level goes up, and lowers
it after the child when the level goes down, which is the order the
setting needs. A dropped vote leaves the setting alone, since nothing
runs from the rail then. The controller itself is not touched, because
the vendor kernel runs it open loop while the GPU runs from the head
switch.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/Kconfig    |  16 +++++
 drivers/pmdomain/qcom/Makefile   |   1 +
 drivers/pmdomain/qcom/cpr4-gfx.c | 136 +++++++++++++++++++++++++++++++++++++++
 3 files changed, 153 insertions(+)

diff --git a/drivers/pmdomain/qcom/Kconfig b/drivers/pmdomain/qcom/Kconfig
index a2b6d8ba24d5..da1669f05725 100644
--- a/drivers/pmdomain/qcom/Kconfig
+++ b/drivers/pmdomain/qcom/Kconfig
@@ -39,6 +39,22 @@ config QCOM_CPR3_GFX
 	  in step with it, and lowers it further in closed loop when the
 	  controller clocks and interrupt are described.
 
+config QCOM_CPR4_GFX
+	tristate "Qualcomm Core Power Reduction v4 (GFX) driver"
+	depends on ARCH_QCOM || COMPILE_TEST
+	depends on HAS_IOMEM
+	default SDM_GPUCC_660
+	select MFD_SYSCON
+	select PM_GENERIC_DOMAINS
+	select PM_GENERIC_DOMAINS_OF
+	select PM_OPP
+	help
+	  Say Y here to enable support for the CPR4 driver for the GPU power
+	  rail on SDM630/SDM660-family SoCs. There the GPU runs from VDD_CX
+	  and the GFX memories need a different accelerator setting at low
+	  and high voltage levels; the driver votes the level on VDD_CX and
+	  switches the setting around the voltage change.
+
 config QCOM_CPRH
 	tristate "Qualcomm Core Power Reduction Hardened (CPRh) support"
 	depends on (ARCH_QCOM || COMPILE_TEST) && HAS_IOMEM
diff --git a/drivers/pmdomain/qcom/Makefile b/drivers/pmdomain/qcom/Makefile
index 91a5576b1fde..7b0f5d38da09 100644
--- a/drivers/pmdomain/qcom/Makefile
+++ b/drivers/pmdomain/qcom/Makefile
@@ -3,5 +3,6 @@ obj-$(CONFIG_QCOM_CPR_COMMON)	+= cpr-common.o
 obj-$(CONFIG_QCOM_CPR)		+= cpr.o
 obj-$(CONFIG_QCOM_CPR3_GFX)	+= cpr3-gfx.o
 obj-$(CONFIG_QCOM_CPRH)		+= cprh.o
+obj-$(CONFIG_QCOM_CPR4_GFX)	+= cpr4-gfx.o
 obj-$(CONFIG_QCOM_RPMPD)	+= rpmpd.o
 obj-$(CONFIG_QCOM_RPMHPD)	+= rpmhpd.o
diff --git a/drivers/pmdomain/qcom/cpr4-gfx.c b/drivers/pmdomain/qcom/cpr4-gfx.c
new file mode 100644
index 000000000000..b88c6538c683
--- /dev/null
+++ b/drivers/pmdomain/qcom/cpr4-gfx.c
@@ -0,0 +1,136 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include <linux/mfd/syscon.h>
+#include <linux/mod_devicetable.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+#include <linux/pm_domain.h>
+#include <linux/pm_runtime.h>
+#include <linux/regmap.h>
+
+#define GFX_MEM_ACC_SEL_LOW_VOLTAGE	BIT(0)
+
+/**
+ * struct gfx_mem_acc_desc - SoC specific memory accelerator settings
+ * @reg:         offset of the selector in the TCSR
+ * @low_voltage: per performance state, starting from 1: whether the GFX
+ *               memories need the low voltage setting
+ * @num_levels:  number of entries in @low_voltage
+ */
+struct gfx_mem_acc_desc {
+	unsigned int reg;
+	const bool *low_voltage;
+	unsigned int num_levels;
+};
+
+struct gfx_mem_acc {
+	struct generic_pm_domain pd;
+	struct regmap *tcsr;
+	const struct gfx_mem_acc_desc *desc;
+};
+
+static int gfx_mem_acc_set_performance_state(struct generic_pm_domain *pd,
+					     unsigned int state)
+{
+	struct gfx_mem_acc *acc = container_of(pd, struct gfx_mem_acc, pd);
+
+	/* Nothing runs from the rail without a vote, keep the last setting */
+	if (!state)
+		return 0;
+
+	if (state > acc->desc->num_levels)
+		return -EINVAL;
+
+	return regmap_assign_bits(acc->tcsr, acc->desc->reg,
+				  GFX_MEM_ACC_SEL_LOW_VOLTAGE,
+				  acc->desc->low_voltage[state - 1]);
+}
+
+static int gfx_mem_acc_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct gfx_mem_acc *acc;
+	int ret;
+
+	/* The rail is the parent domain, the levels are voted on it */
+	if (!dev->pm_domain)
+		return dev_err_probe(dev, -ENODEV, "no parent power domain\n");
+
+	acc = devm_kzalloc(dev, sizeof(*acc), GFP_KERNEL);
+	if (!acc)
+		return -ENOMEM;
+
+	acc->desc = of_device_get_match_data(dev);
+	if (!acc->desc)
+		return -EINVAL;
+
+	acc->tcsr = syscon_regmap_lookup_by_phandle(dev->of_node, "acc-syscon");
+	if (IS_ERR(acc->tcsr))
+		return dev_err_probe(dev, PTR_ERR(acc->tcsr),
+				     "failed to get the TCSR regmap\n");
+
+	ret = devm_pm_runtime_enable(dev);
+	if (ret)
+		return ret;
+
+	acc->pd.name = dev_name(dev);
+	acc->pd.set_performance_state = gfx_mem_acc_set_performance_state;
+
+	ret = pm_genpd_init(&acc->pd, NULL, true);
+	if (ret)
+		return ret;
+
+	ret = pm_genpd_add_subdomain(pd_to_genpd(dev->pm_domain), &acc->pd);
+	if (ret)
+		goto err_remove_genpd;
+
+	ret = of_genpd_add_provider_simple(dev->of_node, &acc->pd);
+	if (ret)
+		goto err_remove_subdomain;
+
+	return 0;
+
+err_remove_subdomain:
+	pm_genpd_remove_subdomain(pd_to_genpd(dev->pm_domain), &acc->pd);
+err_remove_genpd:
+	pm_genpd_remove(&acc->pd);
+
+	return ret;
+}
+
+static const bool sdm630_gfx_mem_acc_low_voltage[] = {
+	true, true, true, false, false, false, false,
+};
+
+static const struct gfx_mem_acc_desc sdm630_gfx_mem_acc = {
+	.reg = 0xf004,
+	.low_voltage = sdm630_gfx_mem_acc_low_voltage,
+	.num_levels = ARRAY_SIZE(sdm630_gfx_mem_acc_low_voltage),
+};
+
+static const struct of_device_id gfx_mem_acc_match[] = {
+	{ .compatible = "qcom,sdm630-cpr4-gfx", .data = &sdm630_gfx_mem_acc },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, gfx_mem_acc_match);
+
+static struct platform_driver gfx_mem_acc_driver = {
+	.probe = gfx_mem_acc_probe,
+	.driver = {
+		.name = "qcom-cpr4-gfx",
+		.of_match_table = gfx_mem_acc_match,
+		.suppress_bind_attrs = true,
+	},
+};
+
+static int __init gfx_mem_acc_init(void)
+{
+	return platform_driver_register(&gfx_mem_acc_driver);
+}
+module_init(gfx_mem_acc_init);
+
+MODULE_DESCRIPTION("SDM630/SDM660 GFX Core Power Reduction (CPR4) driver");
+MODULE_LICENSE("GPL");

-- 
2.47.3

