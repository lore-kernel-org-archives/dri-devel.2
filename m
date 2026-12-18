Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7425F606A334
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:06:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f5j8F7Uj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WZZzTPNz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C7DC210F282;
	Fri, 18 Dec 2026 23:06:29 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8D44C10F27C
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:06:17 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIJQgel332115
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:06:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 X7cVdbZSCGHQwZSJKglRddon8GxRD6C5OdkcKy9URIk=; b=f5j8F7Uj9mM6nOWl
 ZRupgE3Ru2xwA5yIEGYsKUBexe9xOrQbnd7NkvPcPuazdt6Rri7OkBAfjL5wy5qW
 B4PkckEN05v9ApUC2zyINoE3qHAn5XADKzrad43meDruqsfIk+MS6Ys++1zp4dnL
 XUknOi6Yb/dCxTLAbrti8h7wc6O3wszcK20jQ/XlVAF+VjGPR2fsj7wXw8DCyxzl
 tJwPm0Ir9RePhpr6qxfenfShqAO0BZ4UPhJi7pnRMajovAjqLCjec7Gl/0NT5P0M
 FyD4++EG3VQdM1JOh4y2ce7vY+v3Hkz6OG7AWqf03epWIsJIHaXPgtTPT1jFvX8C
 owkh6g==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com
 [209.85.217.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbbrjc-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:06:16 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id
 ada2fe7eead31-7db1419baffso1718925137.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:06:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797635176; x=1798239976;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=X7cVdbZSCGHQwZSJKglRddon8GxRD6C5OdkcKy9URIk=;
 b=WZZzTPNzvir8iRWOEqz/mhzCyQyGVFbpsKOSi5vB3bG0hyRnxF/mIQD8Cpz1z9qlL4
 imitV634eD+pFpYHTKYvqA8c2J5CRPcVxWOQprQO9bDxR0tkMQFQN/MFBbPPiKAslmuv
 OEROKB4I5JJR5HOLBUGy9Wlhe5J4jcclSMPeb6uVOVF0ZGoB849z0r2EIBfU7hZPdgYh
 18u339sGVHsbjqUQNKCVUbXpsWtm6nU/Hukw76mho0mPokWZBsQHt/HEaGm4jzaGQ7/a
 oo9fhNdgosbyyrsdeXMr9yNHwh/wfUywGFufqk5vHeUawBcNcKgITIFhFV5t+gOXDbSG
 yw/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797635176; x=1798239976;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=X7cVdbZSCGHQwZSJKglRddon8GxRD6C5OdkcKy9URIk=;
 b=u/MrgrZyDt+mVCKKa0Z5Y5PrsuIat6VPZImLUCzxPRgEjIb56ZGm6dYDg6yFkwFu7B
 V1ekLhM0eX9Z0S5Ivuq0wyOXtbAveGmBs3xaoJ+2X67xUe8SoCIE06Dal97AV+PAC5qW
 fGqQk6McCgYKIaZLV9xxQu03EyB8EN6DNxTcIb0JCpmcdw18hdfoPKkYm64b1684Efo8
 qzRvRaH0Xsg8iJqczhmM9uQ44SM/xC8ghfzolILp8bV4VEpzPHp+gVEDykjHZT3eOSX/
 cbhVIR4j7bMrs45eQNUM3IKxuPVo5aT/HIDg54y5GZMb6WqRfhVX0dpfQ+VWNAtWkgDV
 HAmw==
X-Forwarded-Encrypted: i=1;
 AL+hErHS43L/vEIlqemQBIriR7MWhDyIG645mwVWzgJC0Ef1noLDnF1Ub3bPyTaqzT8+Gp/DUXEJt6H9RFs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGpki3VRv6mZMYfb4zn2woAD2EOvAPE/4mVctsQMDSkAabLxiXQ
 ZAPh5vDGWqwBgafTRfK3l61KdnDhundxZDfe3J9VeWDwUxgxX4G0aPBkV2lMIEvu/QXWCgI9MS7
 iQSqYTbcwaEVDe83kELVMPAo4QRyLE3VYfukF4qoZ1/sbosgfEcVN0lJvdmKz1zy4Tebv5ww=
X-Gm-Gg: AZFdTZcslSGcnYWplFnIYVaissDxeM53Z+RB1t7/tY9TblickkT+Q9GyWg4GL3gRrjq
 rImTKN8nj/Pn3xKaI6aTwjTbfWp5bEMvVtgAu92A8luGx1suWrMCVACViHI8SmfYtZe/j1lHg4l
 WzraDHiqXCMUJIu9bRZ8kcOIbFWG62xwXRH5FLtLV84xkX3iiOiAoJl3qTJ9U+zrRmo4lGSa142
 MJjpTMoiZB406xTtz09ujLPL2B8ehgkqUcMnJ42oa4vFvzaxyJjQUmHNFxBcuVCZ1NHLEBH+QJU
 +RZ0u/yP4G5174GC5of/poVItqYVc2TbK/8d/m79Rbvh86v43KHE0IOwjFGYFy5Rn5tl9P6nAzF
 LZOSNj5Bph3VKbGXtogEGmJfAKCbPnrjI7uAL/cKt+ltGM3UWAm/ELqWcAmfdLX2MlP5iurcNQ1
 TOkBogj/OmQ+zpAM8UJikcWb0MFUZJpxzANxIKUwcbAXe6R9m6o5xKWQ8IN2aVcnLVJDYslXXW
X-Received: by 2002:a05:6102:3f56:b0:7db:bc7d:9bbc with SMTP id
 ada2fe7eead31-7dd908c2212mr70333137.13.1797635175744; 
 Fri, 18 Dec 2026 15:06:15 -0800 (PST)
X-Received: by 2002:a05:6102:3f56:b0:7db:bc7d:9bbc with SMTP id
 ada2fe7eead31-7dd908c2212mr70300137.13.1797635175198; 
 Fri, 18 Dec 2026 15:06:15 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 15:06:08 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:53 +0200
Subject: [PATCH v16 09/70] regulator: add a driver for the MSM8996 Kryo CPU
 cluster LDO
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-cpr3-gfx-v16-9-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=9425;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=qksz77Da2HG0MgF7BwgqfZJnqAuNzLFcIqSVJ16T2gA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwi2cPM6tZjn04NQdo7XzpiFLxT8jMTbDK2x
 DwyXyGXwa2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8IgAKCRCLPIo+Aiko
 1X0CB/sHnfuQ7OY8qUFpVhuHNofxmhbLbSLK/BBu5s1PPuU6JB3NnZz7W83dWZvbcq4aTnPYaah
 mN6FRgasPxfr/6tFrzm2sZPpugwfNGjRCr17QOXWMvyQZGLupNdjoWWQ+po8+KvlVllF8RaysGz
 5XZnS/Kwr87Y5m9xlKw09cPRu0tDv6JxDTyfISW8Vz+HHCodutoOBgZlZ4kQ/wdE4BPD696ZlDW
 HgAT1Y/caYQphip51EpA0qcOQQQXi4y3SHXShdC7iPri/XSmjxH8CAYvfWfgZ5awDtbFyLOzBh2
 QTUXJ00/hzmbq+EHc+sQ1pMiD6v028I586IuvvNf81E4nk3w
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: MWzts7h8vWo28ySbcBVD0KwSJm6s3Xmj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX4rJKEB9iahHm
 uWkxloJXB/RqLE7AqS3kGEOuVqTjsH5JXA1dlid2OihXaTwO7D7hdJZvJlIboLABO8f0GRVcJEm
 qmnLeUqfSukZ2QstFJ6ZC7EGRj9L5d8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX9NtQnJ/a4DvI
 W4tqG2SWTrw1FE2SVZ2HHQ3Pl/52yyJcQw3vMCv4fn4utMUHjNBENzF59Od49zIAEWpIs/QDW9I
 ZyAqOZ4lKlO4lc+jQkKJynY5ub8QntWqdEfABwZkF+ShL60ucdQhmewArgoWZMNLp/Dc0oBPSsy
 0f9vw0w3Zg0XwKTrXUnU4jjwfi5/9GltCZ3768jwN5hJJlZ/6jnXwiAen0Vao85YY9CoTW+dW3N
 P7Mm6Vk+ORiVyi4/0Ne3hatWgAwrzkhWY5zr9s5HXCutR3Wk2NNdL7xZFT3luw/BihSLzPduu0i
 pkegVH1xLpgok2enmOZhmVUIZSm7NNgd80jSCTIbwb5+5VrrOT1J4Qe2mFDDFRTt67GSC2ZNXlK
 Y/M8A0e0wKWW2VcGJTjKJnWQdNupnqJzO2D5/hnj+81Y+0F5SJYICA5E4aY7fb9E/xZK8/0mf55
 NOOxvAZYD4ytSyEVMLg==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25bc68 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=8NnjnwFFhcLMbnifsrkA:9 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-ORIG-GUID: MWzts7h8vWo28ySbcBVD0KwSJm6s3Xmj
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

The LDOs which can supply the MSM8996 CPU clusters have no driver, so the
CPU rail always has to be at the voltage of the most demanding cluster.

Add one. The output follows a 7-bit reference, and bypassing it closes
the block head switch to the rail once the power gate sequencer is idle;
the bypass state is read back from the power gate mode. Probe programs
the LDO, array power mux and power gate delay settings of the vendor
kernel, and drops a cluster the bootloader left on its LDO back to the
rail, as nothing knows the voltage it runs at. When a cluster may use
its LDO is left to the CPU CPR, which knows the rail, the array power
mux and the memory accelerator state. Without the bypass permission
the CPR's requests are no-ops, so warn about a DT lacking it.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 MAINTAINERS                       |   1 +
 drivers/regulator/Kconfig         |  13 +++
 drivers/regulator/Makefile        |   1 +
 drivers/regulator/qcom-kryo-ldo.c | 213 ++++++++++++++++++++++++++++++++++++++
 4 files changed, 228 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index ee5275471994..fa56305fd424 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23453,6 +23453,7 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/power/avs/qcom,cpr.yaml
 F:	Documentation/devicetree/bindings/regulator/qcom,msm8996-kryo-ldo.yaml
 F:	drivers/pmdomain/qcom/cpr.c
+F:	drivers/regulator/qcom-kryo-ldo.c
 
 QUALCOMM CPUCP MAILBOX DRIVER
 M:	Sibi Sankar <sibi.sankar@oss.qualcomm.com>
diff --git a/drivers/regulator/Kconfig b/drivers/regulator/Kconfig
index aba6a81aedd1..90fee78c1cab 100644
--- a/drivers/regulator/Kconfig
+++ b/drivers/regulator/Kconfig
@@ -1172,6 +1172,19 @@ config REGULATOR_QCOM_PM8008
 	  Select this option to enable support for the voltage regulators in
 	  Qualcomm PM8008 PMICs.
 
+config REGULATOR_QCOM_KRYO_LDO
+	tristate "Qualcomm Kryo CPU cluster LDO driver"
+	depends on ARCH_QCOM || COMPILE_TEST
+	depends on HAS_IOMEM
+	select REGMAP_MMIO
+	default MSM_GCC_8996
+	help
+	  This driver supports the LDOs which can supply a Kryo CPU cluster
+	  from the CPU rail on MSM8996, under the control of the CPU CPR.
+
+	  Say M here if you want to include support for this regulator as
+	  a module. The module will be named "qcom-kryo-ldo".
+
 config REGULATOR_QCOM_REFGEN
 	tristate "Qualcomm REFGEN regulator driver"
 	depends on ARCH_QCOM || COMPILE_TEST
diff --git a/drivers/regulator/Makefile b/drivers/regulator/Makefile
index dbde398ebe46..9f87ca5ddca8 100644
--- a/drivers/regulator/Makefile
+++ b/drivers/regulator/Makefile
@@ -125,6 +125,7 @@ obj-$(CONFIG_REGULATOR_NEX10000UB) += nex10000ub-regulator.o
 obj-$(CONFIG_REGULATOR_QCOM_LABIBB) += qcom-labibb-regulator.o
 obj-$(CONFIG_REGULATOR_QCOM_LCDB) += qcom-lcdb-regulator.o
 obj-$(CONFIG_REGULATOR_QCOM_PM8008) += qcom-pm8008-regulator.o
+obj-$(CONFIG_REGULATOR_QCOM_KRYO_LDO) += qcom-kryo-ldo.o
 obj-$(CONFIG_REGULATOR_QCOM_REFGEN) += qcom-refgen-regulator.o
 obj-$(CONFIG_REGULATOR_QCOM_RPM) += qcom_rpm-regulator.o
 obj-$(CONFIG_REGULATOR_QCOM_RPMH) += qcom-rpmh-regulator.o
diff --git a/drivers/regulator/qcom-kryo-ldo.c b/drivers/regulator/qcom-kryo-ldo.c
new file mode 100644
index 000000000000..bc6ce45e203a
--- /dev/null
+++ b/drivers/regulator/qcom-kryo-ldo.c
@@ -0,0 +1,213 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include <linux/bitfield.h>
+#include <linux/bits.h>
+#include <linux/io.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/platform_device.h>
+#include <linux/regmap.h>
+#include <linux/regulator/driver.h>
+#include <linux/regulator/machine.h>
+#include <linux/regulator/of_regulator.h>
+
+#define APC_LDO_VREF_SET		0x08
+#define APC_LDO_VREF			GENMASK(6, 0)
+#define APC_PWR_GATE_MODE		0x18
+#define APC_PWR_GATE_MODE_BHS		BIT(0)
+#define APC_PWR_GATE_DLY		0x28
+#define APC_PWR_GATE_DLY_MASK		GENMASK(11, 0)
+#define APC_LDO_CFG			0x40
+#define APC_APM_CFG			0x50
+#define APC_APM_CFG_MASK		GENMASK(7, 0)
+#define APC_PGSCTL_STS			0x60
+#define APC_PGSCTL_STS_FSM		GENMASK(5, 4)
+
+#define APC_PGS_SWITCH_TIMEOUT_US	10
+
+/**
+ * struct kryo_ldo_data - SoC specific LDO settings
+ * @min_uV:       output at the lowest reference setting
+ * @uV_step:      output change per reference step
+ * @ldo_cfg:      LDO configuration
+ * @apm_cfg:      cluster array power mux configuration
+ * @pwr_gate_dly: power gate sequencer delays
+ */
+struct kryo_ldo_data {
+	unsigned int min_uV;
+	unsigned int uV_step;
+	u32 ldo_cfg;
+	u32 apm_cfg;
+	u32 pwr_gate_dly;
+};
+
+/* Bypassing the LDO closes the block head switch (BHS) to the CPU rail */
+static int kryo_ldo_switch(struct regmap *map, bool bhs)
+{
+	u32 sts;
+	int ret;
+
+	ret = regmap_update_bits(map, APC_PWR_GATE_MODE, APC_PWR_GATE_MODE_BHS,
+				 bhs ? APC_PWR_GATE_MODE_BHS : 0);
+	if (ret)
+		return ret;
+
+	return regmap_read_poll_timeout_atomic(map, APC_PGSCTL_STS, sts,
+					       !(sts & APC_PGSCTL_STS_FSM), 1,
+					       APC_PGS_SWITCH_TIMEOUT_US);
+}
+
+static int kryo_ldo_set_bypass(struct regulator_dev *rdev, bool enable)
+{
+	struct regmap *map = rdev_get_regmap(rdev);
+	int ret;
+
+	ret = kryo_ldo_switch(map, enable);
+	if (ret) {
+		dev_err(&rdev->dev, "switch to %s failed: %d\n",
+			enable ? "BHS" : "LDO", ret);
+		kryo_ldo_switch(map, !enable);
+	}
+
+	return ret;
+}
+
+static int kryo_ldo_get_bypass(struct regulator_dev *rdev, bool *enable)
+{
+	u32 val;
+	int ret;
+
+	ret = regmap_read(rdev_get_regmap(rdev), APC_PWR_GATE_MODE, &val);
+	if (ret)
+		return ret;
+
+	*enable = val & APC_PWR_GATE_MODE_BHS;
+
+	return 0;
+}
+
+static const struct regulator_ops kryo_ldo_ops = {
+	.list_voltage = regulator_list_voltage_linear,
+	.map_voltage = regulator_map_voltage_linear,
+	.set_voltage_sel = regulator_set_voltage_sel_regmap,
+	.get_voltage_sel = regulator_get_voltage_sel_regmap,
+	.set_bypass = kryo_ldo_set_bypass,
+	.get_bypass = kryo_ldo_get_bypass,
+};
+
+static const struct regmap_config kryo_ldo_regmap_config = {
+	.reg_bits = 32,
+	.val_bits = 32,
+	.reg_stride = 4,
+	.max_register = APC_PGSCTL_STS,
+	.fast_io = true,
+};
+
+static int kryo_ldo_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	const struct kryo_ldo_data *data;
+	struct regulator_config config = { };
+	struct regulator_desc *desc;
+	struct regulator_dev *rdev;
+	void __iomem *base;
+	struct regmap *map;
+	u32 val;
+	int ret;
+
+	data = of_device_get_match_data(dev);
+	if (!data)
+		return -EINVAL;
+
+	desc = devm_kzalloc(dev, sizeof(*desc), GFP_KERNEL);
+	if (!desc)
+		return -ENOMEM;
+
+	base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(base))
+		return PTR_ERR(base);
+
+	map = devm_regmap_init_mmio(dev, base, &kryo_ldo_regmap_config);
+	if (IS_ERR(map))
+		return PTR_ERR(map);
+
+	desc->name = dev_name(dev);
+	desc->supply_name = "vin";
+	desc->ops = &kryo_ldo_ops;
+	desc->type = REGULATOR_VOLTAGE;
+	desc->owner = THIS_MODULE;
+	desc->min_uV = data->min_uV;
+	desc->uV_step = data->uV_step;
+	desc->n_voltages = FIELD_MAX(APC_LDO_VREF) + 1;
+	desc->vsel_reg = APC_LDO_VREF_SET;
+	desc->vsel_mask = APC_LDO_VREF;
+
+	/*
+	 * Nothing knows the voltage a bootloader left the cluster at, so
+	 * start from the CPU rail.
+	 */
+	ret = regmap_read(map, APC_PWR_GATE_MODE, &val);
+	if (ret)
+		return ret;
+
+	if (!(val & APC_PWR_GATE_MODE_BHS)) {
+		dev_info(dev, "switching the cluster to the CPU rail\n");
+		ret = kryo_ldo_switch(map, true);
+		if (ret)
+			return dev_err_probe(dev, ret,
+					     "failed to switch to the CPU rail\n");
+	}
+
+	regmap_write(map, APC_LDO_CFG, data->ldo_cfg);
+	regmap_update_bits(map, APC_APM_CFG, APC_APM_CFG_MASK, data->apm_cfg);
+	regmap_update_bits(map, APC_PWR_GATE_DLY, APC_PWR_GATE_DLY_MASK,
+			   data->pwr_gate_dly);
+
+	config.dev = dev;
+	config.regmap = map;
+	config.of_node = dev->of_node;
+	config.init_data = of_get_regulator_init_data(dev, dev->of_node, desc);
+	if (!config.init_data)
+		return -ENOMEM;
+
+	if (!(config.init_data->constraints.valid_ops_mask &
+	      REGULATOR_CHANGE_BYPASS))
+		dev_warn(dev, "no regulator-allow-bypass, the cluster stays on the CPU rail\n");
+
+	rdev = devm_regulator_register(dev, desc, &config);
+	if (IS_ERR(rdev))
+		return dev_err_probe(dev, PTR_ERR(rdev),
+				     "failed to register the LDO\n");
+
+	return 0;
+}
+
+static const struct kryo_ldo_data msm8996_kryo_ldo_data = {
+	.min_uV = 325285,
+	.uV_step = 4466,
+	.ldo_cfg = 0xf1f0e471,
+	.apm_cfg = 0,
+	.pwr_gate_dly = 0x101,
+};
+
+static const struct of_device_id kryo_ldo_match_table[] = {
+	{ .compatible = "qcom,msm8996-kryo-ldo", .data = &msm8996_kryo_ldo_data },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, kryo_ldo_match_table);
+
+static struct platform_driver kryo_ldo_driver = {
+	.probe = kryo_ldo_probe,
+	.driver = {
+		.name = "qcom-kryo-ldo",
+		.of_match_table = kryo_ldo_match_table,
+		.probe_type = PROBE_PREFER_ASYNCHRONOUS,
+	},
+};
+module_platform_driver(kryo_ldo_driver);
+
+MODULE_DESCRIPTION("Qualcomm Kryo CPU cluster LDO driver");
+MODULE_LICENSE("GPL");

-- 
2.47.3

