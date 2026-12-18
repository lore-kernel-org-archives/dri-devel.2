Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE89C606A332
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:08:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nRJk1B5Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OEbpnC6h
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1A822113945;
	Fri, 18 Dec 2026 23:08:06 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6928810F2B0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:07:29 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIJa9dn1558368
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:07:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 6nCdsL3Stf4L+PSNEIrxpFkrCi/U27C4h2R8uFNbs7U=; b=nRJk1B5YJsKNdEPL
 +NMKDG0/VjpmjgZ7x2yFLUWQF6n9re1W0tEoP0RipKv9kiuPPbTYkFKHgfnWvAs7
 YDlSLTW1USDyRtoN4EDGgAFHwHLhHsBpM/c0Ky1Ties3+tZ7HgPol+rk5JlhxbTV
 LM91URTYinwyshpNeoktSuLuBrS69+j5XdtEDt+1+QGB03GRKA8oCrPYGoOm3HTB
 j2N9P7PkAvMWqUAQnEqiAYLm8exT0mddQaOE9LAxuDTdweCVtw0bhVBeq8nHofoq
 RNMx3OCUVZOZlhkTlaMmCjeXDAf/kmgeF7uNdcfBqPAIGWMHJO1qKSrl/5ZPcNoG
 kn0Yug==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb4r0ksy-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:07:28 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-55db3f05536so43085211cf.3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:07:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797635248; x=1798240048;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6nCdsL3Stf4L+PSNEIrxpFkrCi/U27C4h2R8uFNbs7U=;
 b=OEbpnC6hLn7bKDHVDBH3w/K58bHJKr8WCM6h7nYgd52kovoNNB14+YngIICPgBcxal
 OA/HnHftcCKlJEP7KdIi/l1dxYM1lDbzSStrYwPvKWdauDebtRoiHykHp2pXIHdmOHpc
 daYLDaM8ytZhW2OYVwgD0mZJeJ6NrJOv1pRQm2/aDN0m3jFX1X9LU28J90Cb/8E04loq
 0qnXQyEWxWoFz+O9SiNmYkdEjiTdu76r9EYDmR1kmtPUk4ZYvanPDGISsst/H2BY9AB9
 Fzo90ur7wzkpkxIlMSyfAZc+G4o/wQlbHhB6pEEeUMuqc4uGGienoyove+JMJLVHDdzy
 AglA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797635248; x=1798240048;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=6nCdsL3Stf4L+PSNEIrxpFkrCi/U27C4h2R8uFNbs7U=;
 b=2c9bxmMR2lIN4bZdqH8SiE2bpEZn2hoUjavjhWblKhAQkWyw5n5VZh7tXQ4x2SL77s
 sbFVxd9k1FkbVnSrFxeix4hv6Ylpx/VI5BBWbIcPz+hN9duyqduWf4eZTd5b4XepsLzR
 19AkpqaH9fH1wbAxJgVMZr+5nMcASUFmiCQYvbGKqBIiQzccxXWAYQkJhmAsimhfCzOZ
 Rxq/+MgEBpH/2ezLtC7EU5jTBJNNd9CqGwNbUGUAGdZQL1SaGD8eKeiViK3UaA9Lv+uF
 YuiiMXHhD9h4icyZj6lv/Uclu0pYuTa5ZtGQBf5z8c+Si68UYO0nYwlEkg7sUcAORaAX
 UqdQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGwYggtq8iCdjv8YThDYecmLCptBYRFyHKaBqDJw56gkJfiA6LXWJmoGdLaFs1fHdnJli/r8cMgHqc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGJjfFo2WcdOdMAu1ZeBTCrQGRxfgiO/MmnfPsYeT2+XADppSgx
 H19vNLjDeTQ0QHNmDGuv57OKRDr2ONCtrWc8LE/GqzDmcKqMd+DVklnr8CUkP8tuOL1201mV6bV
 gavyd14cktoqz2JsybIxBIMqrYvDofegiTWR9tdpR+MD2pSuKN+IPDYwBnXhNOikpJ0+utZw=
X-Gm-Gg: AZFdTZfU5JugKINtPxVppPGC50BGp1h/WtLOjJgPsW7IETEQJM9ZiS09c1lnzf5p1wa
 RZYsQggpAjOoUEV9sdyV5lqoaSMfikUvn/CgUhJJ2qxJuQ1uteNbwxFWez3fkMOC+NmFpu1648K
 5OVbPthe4sPt/YZxf2YgnJ8VWRBs0OqWkASuGwB0NVj7YeQ+p0LlYfpqC/SwcKlvIVFHdZaZqAJ
 myizsP5lGBQe+PwPvtxIpliVQ90MVRZ5uJfRfdgMtCtiHZFiT+JdNGBPsUOg0XVZnf+PAHunmOy
 a8zdHGqD48QiCWjvAzUejewhQHQnZbj8xeUqGVxROyrM3l2kxz9CRHuqjNX+1qhiSAFJn6b3llS
 evG6YK5FLqPR3uTnChbvKUQ8DjuxKDDI3U0bFJETKEE5vttLwM/UL+06RKGd0AYVCsXhLIkIsa+
 sMhNTAt8FDp2tceXwRGTHmG0mWEPceGncMPr6DebZk1SlCF/WIRqwTXsFf2aXdVk/o5Na5p3ia
X-Received: by 2002:a05:622a:652:b0:55d:be45:fc8b with SMTP id
 d75a77b69052e-5606a48999emr1226251cf.8.1797635247526; 
 Fri, 18 Dec 2026 15:07:27 -0800 (PST)
X-Received: by 2002:a05:622a:652:b0:55d:be45:fc8b with SMTP id
 d75a77b69052e-5606a48999emr1225291cf.8.1797635246939; 
 Fri, 18 Dec 2026 15:07:26 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 15:07:25 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:15 +0200
Subject: [PATCH v16 31/70] pmdomain: qcom: cpr-common: add the CPR3 aging
 measurement
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-cpr3-gfx-v16-31-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=10774;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=GDljfCEv+bDdffP0nkc5YL7ZaMo9HBCNV2T+9fUQPnk=;
 b=owEBbAGT/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwu9W6T3lMiXb3g5IIcIogoC5+Jr5YjAMQqV
 Rp7smECbD6JATIEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8LgAKCRCLPIo+Aiko
 1aT0B/j6/MNCpQ5dCCvp0v07iW6k+ihR+mw1upQQm1dAuIwhiqVgUN4M9/NRU40awSSb7MvMhv5
 JVbihS1zlzxkPX16sjm0NA0QvivvUkXp2F11iVRwp0vowYabmDCHpjiVP7sEcipWhQtQRkIv+9r
 /9rRznd8RJ3j6hg0yKrJ7DGjOM62gJ4Gtp4wtI0Z+CaHShZd6n1+Pe/qCCbTRKCEUOzQXFwsKN2
 WMkm1s75weCSZ7DgnrvrznvZG7cB2SnB6NRqyAS1oPVshmi6dwmoOIbLy6qcQ7QNbZKCMhuMkaf
 4FbZlCd5dsuq2FlezMY8wt+RmGjzjPZCE67OzQcLdVoaA7Q=
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX0ZBPQsQ32sPi
 nJuGx5awz2cF0UGPNpGXJzXeKSHO2aDW5q8MYLmddFmytbbMtS2ufv/DxRmcSzPbmHY/7gtLttB
 vd/CypyzduiBS2Nv+5uXxde++aTloWs=
X-Proofpoint-GUID: hpypwEZ9gH5JDVKSbyorqzGbi25vdh4_
X-Authority-Analysis: v=2.4 cv=VIVIDNPX c=1 sm=1 tr=0 ts=6b25bcb0 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=3UzXQf8IRuRqeTsLwW8A:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX2SuKevlRDVvp
 Fr3B+FUrqkEe/8kllYgCnM6RbWbkgVJowNEfuBxncD7uAiFYLR60RTukhEorhPE71VlF5Ak1tAx
 nCB+2FMMC0bW36cBSL1l/18Wx8XfsprClUn1lEHbt2M1MJUa3/6+s8/cS/tJHQUYKf7O0v4olst
 bnWQ8KVUw04WIyL0s3av4jZgYTNAqY4C991fA3reZm9jqiVCmFyxxW4INKJm388QYCwdq/xgaJ8
 zxX6oq5e5jJnmkPCu4YvnfuiwiClwqmaUkVDMs09laK7mFnAY+nezLU6R/XD7/jN/CeSsWS2mpI
 otlomcKZwZAN6Ic9ppvx81REHFEA+EvHlgbpUpKuM69PdtmISk0sdeVck5HQGOfSrkyQORioeFk
 3d+LsCJ41978/UZyVHafGPWEgTnNUlcVbi4sxyep5hGDDKy35A5sG+AQ74JLg2JIomd5j9zztT4
 Nz+F895UmzYC/gAcfmg==
X-Proofpoint-ORIG-GUID: hpypwEZ9gH5JDVKSbyorqzGbi25vdh4_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501 bulkscore=0
 malwarescore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092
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

Silicon slows down as it ages, and the CPR ring oscillators do not age
like the critical paths, so the closed loop gradually loses margin.
CPR3 controllers carry an aging sensor to measure it.

Add the measurement the vendor driver does, for the GFX and CPU CPR3
drivers that follow: route the aging sensor alone to thread 0, run
sixteen measurements in the aging count mode at a scaled gate count,
drop the three lowest and three highest results and average the rest,
then restore the loop configuration. The quotient difference is scaled
back to the gate count of the fused value.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr-common.c | 191 +++++++++++++++++++++++++++++++++++++
 drivers/pmdomain/qcom/cpr-common.h |  19 ++++
 drivers/pmdomain/qcom/cpr3-regs.h  |   4 +
 3 files changed, 214 insertions(+)

diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/cpr-common.c
index d028dadabef7..107bc3fe3c40 100644
--- a/drivers/pmdomain/qcom/cpr-common.c
+++ b/drivers/pmdomain/qcom/cpr-common.c
@@ -12,6 +12,7 @@
 #include <linux/init.h>
 #include <linux/interrupt.h>
 #include <linux/io.h>
+#include <linux/iopoll.h>
 #include <linux/kernel.h>
 #include <linux/list.h>
 #include <linux/mfd/syscon.h>
@@ -25,6 +26,7 @@
 #include <linux/regmap.h>
 #include <linux/regulator/consumer.h>
 #include <linux/slab.h>
+#include <linux/sort.h>
 #include <linux/string.h>
 
 #include "cpr-common.h"
@@ -446,6 +448,7 @@ void cpr3_loop_init(struct cpr3_loop *loop, void __iomem *base,
 	/* GCNT == 0 means one reference clock cycle */
 	temp = (u64)desc->clock_rate * desc->sensor_time;
 	gcnt = DIV_ROUND_UP_ULL(temp, NSEC_PER_SEC) - 1;
+	loop->gcnt = gcnt;
 	for (i = 0; i < CPR3_RO_COUNT; i++)
 		if (ro_used & BIT(i))
 			cpr3_write(loop, CPR3_REG_GCNT(i), gcnt);
@@ -628,5 +631,193 @@ void cpr3_loop_ack(struct cpr3_loop *loop, bool up, bool stepped,
 }
 EXPORT_SYMBOL_GPL(cpr3_loop_ack);
 
+#define CPR3_AGING_ITERATIONS		16
+#define CPR3_AGING_FILTER		3
+#define CPR3_AGING_TIMEOUT_US		5000
+
+static int cpr3_loop_wait_idle(struct cpr3_loop *loop)
+{
+	u32 sts;
+
+	return read_poll_timeout(readl, sts, !(sts & CPR3_CPR_STATUS_BUSY),
+				 100, CPR3_AGING_TIMEOUT_US, true,
+				 loop->base + CPR3_REG_CPR_STATUS);
+}
+
+static int cpr3_cmp_int(const void *a, const void *b)
+{
+	return *(const int *)a - *(const int *)b;
+}
+
+static unsigned int cpr3_loop_num_sensors(const struct cpr3_loop_desc *desc)
+{
+	unsigned int t, n = 0;
+
+	for (t = 0; t < desc->num_threads; t++)
+		n = max_t(unsigned int, n, desc->threads[t].sensor_last + 1);
+
+	return n;
+}
+
+static unsigned int cpr3_loop_sensor_owner(const struct cpr3_loop_desc *desc,
+					   unsigned int sensor)
+{
+	unsigned int t;
+
+	for (t = 0; t < desc->num_threads; t++)
+		if (sensor >= desc->threads[t].sensor_first &&
+		    sensor <= desc->threads[t].sensor_last)
+			return t;
+
+	return 0;
+}
+
+/**
+ * cpr3_loop_measure_aging() - measure the aging of the silicon
+ * @loop:      loop state, with the loop stopped
+ * @aging:     aging sensor parameters
+ * @quot_diff: measured quotient difference of the aging sensor ROs
+ *
+ * The aging sensor compares a stressed RO with a reference one. Each
+ * CONT_CMD NACK runs one measurement on thread 0 with only the aging sensor
+ * left, and the extremes of the results are dropped before averaging them,
+ * like the vendor driver does. The rail must be at the aging reference
+ * voltage. The loop is left stopped, with its configuration restored.
+ *
+ * Return: 0 on success, -EAGAIN if the sensor is masked, -EBUSY if too few
+ * measurements completed, or another negative error code
+ */
+int cpr3_loop_measure_aging(struct cpr3_loop *loop,
+			    const struct cpr3_aging_desc *aging, int *quot_diff)
+{
+	const struct cpr3_loop_desc *desc = loop->desc;
+	unsigned int bank = aging->sensor / 32, nbanks, i, count = 0;
+	unsigned int sensors = cpr3_loop_num_sensors(desc);
+	int results[CPR3_AGING_ITERATIONS];
+	u32 gcnt, gcnt_restore[2], val;
+	int sum = 0, ret;
+
+	if (cpr3_read(loop, CPR3_REG_SENSOR_MASK_READ(bank)) &
+	    BIT(aging->sensor % 32))
+		return -EAGAIN;
+
+	nbanks = DIV_ROUND_UP(sensors, 32);
+	gcnt = loop->gcnt * aging->gcnt_scale / 1000;
+	gcnt_restore[0] = cpr3_read(loop, CPR3_REG_GCNT(0));
+	gcnt_restore[1] = cpr3_read(loop, CPR3_REG_GCNT(1));
+
+	cpr3_write(loop, CPR3_REG_IRQ_EN,
+		   CPR3_IRQ_UP | CPR3_IRQ_DOWN | CPR3_IRQ_MID);
+	cpr3_write(loop, CPR3_REG_SENSOR_OWNER(aging->sensor), 0);
+	cpr3_write(loop, CPR3_REG_GCNT(0), gcnt);
+	cpr3_write(loop, CPR3_REG_GCNT(1), gcnt);
+	cpr3_write(loop, CPR3_REG_RO_MASK(0), 0);
+
+	for (i = 0; i < nbanks; i++) {
+		u32 mask = GENMASK(min(31U, sensors - 1 - i * 32), 0);
+
+		if (i == bank)
+			mask &= ~BIT(aging->sensor % 32);
+		cpr3_write(loop, CPR3_REG_SENSOR_MASK_WRITE(i), mask);
+		cpr3_write(loop, CPR3_REG_SENSOR_BYPASS_WRITE(i),
+			   i < CPR3_AGING_BANKS ? aging->bypass_mask[i] : 0);
+	}
+
+	if (desc->up_down_delay) {
+		cpr3_write(loop, CPR3_REG_CPR_TIMER_MID_CONT, 0);
+		cpr3_write(loop, CPR3_REG_CPR_TIMER_UP_DN_CONT, 0);
+	} else {
+		cpr3_write(loop, CPR3_REG_CPR_TIMER_AUTO_CONT, 0);
+	}
+
+	val = cpr3_read(loop, CPR3_REG_CPR_CTL);
+	val &= ~(CPR3_CPR_CTL_COUNT_MODE | CPR3_CPR_CTL_COUNT_REPEAT);
+	val |= FIELD_PREP(CPR3_CPR_CTL_COUNT_MODE,
+			  CPR3_CPR_CTL_COUNT_MODE_ALL_AT_ONCE_MIN);
+	cpr3_write(loop, CPR3_REG_CPR_CTL, val);
+	cpr3_loop_enable(loop, true);
+
+	ret = cpr3_loop_wait_idle(loop);
+	if (ret)
+		goto restore;
+
+	val = cpr3_read(loop, CPR3_REG_CPR_CTL);
+	val &= ~CPR3_CPR_CTL_COUNT_MODE;
+	val |= FIELD_PREP(CPR3_CPR_CTL_COUNT_MODE,
+			  CPR3_CPR_CTL_COUNT_MODE_ALL_AT_ONCE_AGE);
+	cpr3_write(loop, CPR3_REG_CPR_CTL, val);
+
+	for (i = 0; i < CPR3_AGING_ITERATIONS; i++) {
+		u32 res, qmin, qmax;
+
+		cpr3_write(loop, CPR3_REG_CONT_CMD, CPR3_CONT_CMD_NACK);
+		ret = cpr3_loop_wait_idle(loop);
+		if (ret)
+			goto restore;
+
+		if (!(cpr3_read(loop, CPR3_REG_CPR_STATUS) &
+		      CPR3_CPR_STATUS_PAGE_IS_AGE))
+			continue;
+
+		/* Scale the quotients to the gate count of the fused value */
+		res = cpr3_read(loop, CPR3_REG_RESULT1(0));
+		qmin = FIELD_GET(CPR3_RESULT1_QUOT_MIN, res) *
+		       (loop->gcnt + 1) / (gcnt + 1);
+		qmax = FIELD_GET(CPR3_RESULT1_QUOT_MAX, res) *
+		       (loop->gcnt + 1) / (gcnt + 1);
+
+		if (FIELD_GET(CPR3_RESULT1_RO_MAX, res) == 1)
+			results[count++] = qmax - qmin;
+		else
+			results[count++] = qmin - qmax;
+	}
+
+	if (count <= 2 * CPR3_AGING_FILTER) {
+		ret = -EBUSY;
+		goto restore;
+	}
+
+	sort(results, count, sizeof(*results), cpr3_cmp_int, NULL);
+	for (i = CPR3_AGING_FILTER; i < count - CPR3_AGING_FILTER; i++)
+		sum += results[i];
+	*quot_diff = sum / (int)(count - 2 * CPR3_AGING_FILTER);
+
+restore:
+	cpr3_loop_enable(loop, false);
+	cpr3_write(loop, CPR3_REG_IRQ_EN, loop->irq_en);
+	cpr3_write(loop, CPR3_REG_RO_MASK(0), loop->ro_mask[0]);
+	cpr3_write(loop, CPR3_REG_GCNT(0), gcnt_restore[0]);
+	cpr3_write(loop, CPR3_REG_GCNT(1), gcnt_restore[1]);
+
+	val = div_u64((u64)desc->clock_rate * desc->loop_time, NSEC_PER_SEC);
+	if (desc->up_down_delay) {
+		cpr3_write(loop, CPR3_REG_CPR_TIMER_MID_CONT, val);
+		cpr3_write(loop, CPR3_REG_CPR_TIMER_UP_DN_CONT,
+			   div_u64((u64)desc->clock_rate * desc->up_down_delay,
+				   NSEC_PER_SEC));
+	} else {
+		cpr3_write(loop, CPR3_REG_CPR_TIMER_AUTO_CONT, val);
+	}
+
+	for (i = 0; i < nbanks; i++) {
+		cpr3_write(loop, CPR3_REG_SENSOR_MASK_WRITE(i), 0);
+		cpr3_write(loop, CPR3_REG_SENSOR_BYPASS_WRITE(i), 0);
+	}
+
+	val = cpr3_read(loop, CPR3_REG_CPR_CTL);
+	val &= ~(CPR3_CPR_CTL_COUNT_MODE | CPR3_CPR_CTL_COUNT_REPEAT);
+	val |= FIELD_PREP(CPR3_CPR_CTL_COUNT_MODE, desc->count_mode) |
+	       FIELD_PREP(CPR3_CPR_CTL_COUNT_REPEAT, desc->count_repeat);
+	cpr3_write(loop, CPR3_REG_CPR_CTL, val);
+
+	cpr3_write(loop, CPR3_REG_SENSOR_OWNER(aging->sensor),
+		   cpr3_loop_sensor_owner(desc, aging->sensor));
+	cpr3_write(loop, CPR3_REG_IRQ_CLEAR,
+		   CPR3_IRQ_UP | CPR3_IRQ_DOWN | CPR3_IRQ_MID);
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(cpr3_loop_measure_aging);
+
 MODULE_DESCRIPTION("Core Power Reduction (CPR) common");
 MODULE_LICENSE("GPL");
diff --git a/drivers/pmdomain/qcom/cpr-common.h b/drivers/pmdomain/qcom/cpr-common.h
index f01bf0dd8358..7ec82b9a099b 100644
--- a/drivers/pmdomain/qcom/cpr-common.h
+++ b/drivers/pmdomain/qcom/cpr-common.h
@@ -206,10 +206,12 @@ struct cpr3_loop_desc {
  * @irq_en:  armed step requests
  * @ro_mask: per thread programmed RO mask
  * @quot:    per thread programmed target quotients
+ * @gcnt:    gate count of the measurements
  */
 struct cpr3_loop {
 	void __iomem *base;
 	const struct cpr3_loop_desc *desc;
+	u32 gcnt;
 	bool on;
 	u32 irq_en;
 	u32 ro_mask[CPR3_LOOP_MAX_THREADS];
@@ -231,3 +233,20 @@ void cpr3_loop_arm(struct cpr3_loop *loop, bool can_up, bool can_down);
 enum cpr3_loop_request cpr3_loop_request(struct cpr3_loop *loop);
 void cpr3_loop_ack(struct cpr3_loop *loop, bool up, bool stepped,
 		   bool can_up, bool can_down);
+
+#define CPR3_AGING_BANKS	2
+
+/**
+ * struct cpr3_aging_desc - CPR3 aging sensor parameters
+ * @sensor:      the aging sensor
+ * @bypass_mask: per bank sensors to bypass while measuring
+ * @gcnt_scale:  per mille scaling of the gate count while measuring
+ */
+struct cpr3_aging_desc {
+	unsigned int sensor;
+	u32 bypass_mask[CPR3_AGING_BANKS];
+	unsigned int gcnt_scale;
+};
+
+int cpr3_loop_measure_aging(struct cpr3_loop *loop,
+			    const struct cpr3_aging_desc *aging, int *quot_diff);
diff --git a/drivers/pmdomain/qcom/cpr3-regs.h b/drivers/pmdomain/qcom/cpr3-regs.h
index 0ae220076af1..bdd9c0c1af4a 100644
--- a/drivers/pmdomain/qcom/cpr3-regs.h
+++ b/drivers/pmdomain/qcom/cpr3-regs.h
@@ -25,6 +25,7 @@
 
 #define CPR3_REG_CPR_STATUS			0x8
 #define CPR3_CPR_STATUS_BUSY			BIT(0)
+#define CPR3_CPR_STATUS_PAGE_IS_AGE		BIT(1)
 
 /* Absent on controllers supporting HW closed loop, but for CPR4 APSS */
 #define CPR3_REG_CPR_TIMER_AUTO_CONT		0xc
@@ -34,7 +35,10 @@
 #define CPR3_CPR_STEP_QUOT_MAX			GENMASK(11, 6)
 
 #define CPR3_REG_GCNT(ro)			(0xa0 + 0x4 * (ro))
+#define CPR3_REG_SENSOR_BYPASS_WRITE(bank)	(0xe0 + 0x4 * (bank))
 #define CPR3_REG_PD_THROTTLE			0xe8
+#define CPR3_REG_SENSOR_MASK_WRITE(bank)	(0x120 + 0x4 * (bank))
+#define CPR3_REG_SENSOR_MASK_READ(bank)		(0x140 + 0x4 * (bank))
 #define CPR3_REG_SENSOR_OWNER(sensor)		(0x200 + 0x4 * (sensor))
 
 #define CPR3_REG_LAST_MEASUREMENT		0x7f8

-- 
2.47.3

