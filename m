Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5186F606A33F
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:08:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b3mS1Acu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YnvftqUf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 672A210F2D7;
	Fri, 18 Dec 2026 23:08:03 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6A21110F29F
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:07:21 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIJQSJv1238964
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:07:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 zG5neR1rKPlrsrEZx/wpILqAmaJlEDeo2+9bD3bCRWY=; b=b3mS1Acu43Rya8os
 CVQhhxtRPB3GMT7LjOydIFlCeY2w0Vl3rx0S3LskIER+GMvGh+dVjbVGl4+OOOl/
 z/LRti86h0GlZXcZ96lxDpGRsXih8IkbMgcGTspJ7GJs7qiexlIkLd2diUfY/CBe
 2Kwc9SHkuE+QVPFT8SWPOtgaPkiN+qHiEAXyGCLCSkGWaCLQ+FpGbu9JyNAzJcOw
 czINiPqTSr+eZ3Wjz0milMesP8BTNLXCxd18Cg5rYjprRkizyUrhS+AbHAW8phOn
 sg8P6+ezyEDCACqtxASp6rhbHhbM0o7icsqhU72WhNTFnLHNGZ4peIJjlVMcLtyK
 o17yeQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn50e25xv-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:07:20 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-949b0d322fbso388873285a.3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:07:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797635239; x=1798240039;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zG5neR1rKPlrsrEZx/wpILqAmaJlEDeo2+9bD3bCRWY=;
 b=YnvftqUffhCozwUo7aDRqlF/Z5h1qKgiJWfCTrKee9PtVSHghoVGA3UuVvUmWMArxd
 6d88fUNwl4EiQz41y4x7kO/TPpNYIQn/SpMhrMY1BFbWWbESznmaaOjV4bKWKSb+2w0o
 6owxiWx56KB9pdduW/YIQX7xUSdDv+PJqt456RPr3qat+DnNWgVgBHXCFHQxr4E7dFca
 qP9mwKITfTSKNPCjASTMkOv0GbPpcDntyKfl6XFWwuNxaXgQkjpS+KPhviEG8BBpddTq
 AKvzB4d20FnIsoDLCTKZYxMmYpLYdGzJnbY9CI3YZwKZDxjR938nZ8kwh4tf+MSqj5wF
 xrkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797635239; x=1798240039;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zG5neR1rKPlrsrEZx/wpILqAmaJlEDeo2+9bD3bCRWY=;
 b=jS/Mt03dBByrFIrqK9Ds7+nuqyXgTsj0yn0Y/ep06kyx2PGjSL/eLympLZWY+1+feA
 nfvy4NTHJC1Odc4rpltMI1dIUpgY/jEuS7fB9dH++BVBHUP3Rq2LmS/+hS6EczWBzD3Y
 h2DHQrXwXr89k+KoTzbZyrecD0WhyZp0awtgQ3IQn6J0TyC7BTMKEH9wFEFL/2hz+R3v
 Xm7CzkTOAsvh8h9WV6tayGl2dKjY3oEnPE/YSqq7YxLosvAhRQQ47gTZZ1rDi8IHYInk
 ulxFo7UqE3pID2abiFantZErxCl8xC1LcdYgYk4jFuqOHLUPsvG0ZR3fzIKlQEI01001
 t+fg==
X-Forwarded-Encrypted: i=1;
 AL+hErGsP9qJfIVdN/WRsIAruDeQcg1he3oQLBGljybsVvBtm58dni4B1ryAjjrlekYCgAordHgUhjp5xyw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE7z2cynwoYosApQ1+5sjGBnEIYbjyt5rmhSiWgcO3Gfq0Det1B
 5yZGe5pg1d+ItTwpsPlOKFMZxSrOJmHYgjf+UVwPMlLE6O/GFiaS5TEItCqcQpVeu4p4SEBI8JY
 kbDzgsHU9FEgYbPvhe+VR8XLqKvOIbS3/e7XnZAdL24opojMd/ETD9sYHAZ+y5/xbsZ2R31M=
X-Gm-Gg: AZFdTZff7rBNbCp5mtgjlGXKnuTqomPQZwJorNRORxkZBvrdpaYTiaFBlykALgp/lpn
 v09uQY/Oeq13vB32I+FVnb2xhL3ahzOGhCGf5COveLz4sy+WpUNvQMd4xfsMRAaGKpil/VPFB5s
 RulLNhxK6/rJSwY0s28fyrcn7cZ+VlfF27obf0TY9KySOopmmQlmEd0uQ0nGM1hv956hRYt5E1c
 g6h8UTxoEEnj5MGAEDTgWktwimrJEZuvNz7y/e5xbuO9+Ur76QPbWdQVLjibn4npfRccINOkpUr
 H2NsZpHaQnzjoy7GiieqDaNf4Q1tKr1XZ28O/pCbgUm9Y4DWn+YUm0eSzP31BD2KEXzzlxhzDmg
 gTjKC75g2DeXh9uW+hkg2G8pdWoeEMQ4uKQ1hfS/FFZxOFWSNszJkUDD7w/l1jnrrY1JuA2Dcpi
 o3ddE7FiPemQYSySG9DM5xIEm5jpwgGd7F7J3/gMBDx7Jdf2frqhvIyb10NuTivXjIOhz0ULxx
X-Received: by 2002:a05:620a:28cc:b0:949:78c0:e186 with SMTP id
 af79cd13be357-951df8ffc26mr6992485a.25.1797635238481; 
 Fri, 18 Dec 2026 15:07:18 -0800 (PST)
X-Received: by 2002:a05:620a:28cc:b0:949:78c0:e186 with SMTP id
 af79cd13be357-951df8ffc26mr6981785a.25.1797635237754; 
 Fri, 18 Dec 2026 15:07:17 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 15:07:16 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:12 +0200
Subject: [PATCH v16 28/70] pmdomain: qcom: cpr-common: add the corner
 arithmetic helpers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-cpr3-gfx-v16-28-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3326;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=zticVpQGdJzst9ob275a3FywiSUhkFo+/vwFYmI/iJo=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwsK7eIXSmn0sUVqBq5GWQS0yYIdF5/TJGVN
 zFHfmbjBA6JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8LAAKCRCLPIo+Aiko
 1Vd3B/9o8dOYqdFgfhyctaRCUxbMHcuq0hH/Heye6eGbZhI6Rd/Wf0Hm27OcSsahxueqaz6Bfvl
 s7uvQAX8imPHY++G5oY3lL+eUxp6T7nXSbW4s0gw14kfb7OOaAQF5LE53PPYPemj1SdrhRD7Ebr
 Rgu2n0cSaD0siG/wmBEnu9kBinxhhYdZDfW2+z7sW/LY1nCn7vEd6bdRblNQKputF+aXb0tNQwS
 ZOd5gDQBieHO1YA8KfHtyF5F7qOj9IUUJoAWSkREgjkWjIwLxu23up6m6kxAdkKqGCnLboLQ09T
 kEVwHQ8XKsmDLsWbuDhZ4tF6vKyBfSnb9LhYeL0yUnJ8tqH1
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=DbaCOftW c=1 sm=1 tr=0 ts=6b25bca8 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=yo6mcdM96ceB36MrDvgA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: d5IitOB9mh_mbK_gGEJYSyNiK3F5UlGE
X-Proofpoint-ORIG-GUID: d5IitOB9mh_mbK_gGEJYSyNiK3F5UlGE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX3iIpCnR5+KKF
 AxY/X3oIlzmWSoaRWrO/ihvECxU8h/NRizFKMkzneYUFHOf/ge+pQirbXIahqwNIU132B5GePJu
 5gZbgMb663du55nkDhvHBhP8u0iwKxl2P8M+hFhVCIqeW6ppH995Wu166NCMpWcBTnHtzU/dsmR
 fqrtHGUmQSHdNgJJ70mfYkWeRlqtHr1j/YmydY6B9+F+4t1g7Wx6KdSnFGQplQqHOtEaKpE782N
 ajeOV8h3pEXvC88YfQKVRehDEyjINAp7nE0uVSXE9wtPSsZUe96bv5BsfBrYxYVgp5o5n0GIPgu
 GlXl+L+M9lzkPzo8dS5uWLqgWgSHSv+YQywNWTvvoZn7dcPjUwBqscX8jfGlfCYwCiMLJtm+JbB
 AGiBM1FRTjTcmnvk17wcHlawC0JNdwLnSFZiP723mJrD51Ctkaf1jj4F8C01OGKTN6+pEOyVhuu
 utz4tU272UQGFIoASOg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXxUgKHifpPkzL
 6b1tp3BBjfc5RPRA8F7kBvO0iaF6tiqVU8eHQa9JJIOcVxXsRYCZaMbSZ8fiLhzKjysOIEGoUDg
 Id+d198zuBOuqIx6W66LQ4RVh2cS8eQ=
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

The CPRh, GFX CPR3 and CPU CPR3 drivers that follow all interpolate
linearly between fuse corners the way the vendor drivers do, adjust the
target quotients for a voltage change and decode the sign-magnitude
fused voltages, which cpr_read_fuse_uV() so far did inline.

Add these as inline helpers to the common header, and decode the fused
voltage in cpr_read_fuse_uV() with the helper.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr-common.c | 10 +---------
 drivers/pmdomain/qcom/cpr-common.h | 33 +++++++++++++++++++++++++++++++++
 2 files changed, 34 insertions(+), 9 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/cpr-common.c
index ab29aec1b1e1..7bb5457683dc 100644
--- a/drivers/pmdomain/qcom/cpr-common.c
+++ b/drivers/pmdomain/qcom/cpr-common.c
@@ -52,7 +52,6 @@ static int cpr_read_fuse_uV(int init_v_width, int step_size_uV, int ref_uV,
 			    int adj, const char *init_v_efuse,
 			    struct device *dev)
 {
-	int steps, uV;
 	u32 bits = 0;
 	int ret;
 
@@ -60,15 +59,8 @@ static int cpr_read_fuse_uV(int init_v_width, int step_size_uV, int ref_uV,
 	if (ret)
 		return ret;
 
-	steps = bits & ~BIT(init_v_width - 1);
-	/* Not two's complement.. instead highest bit is sign bit */
-	if (bits & BIT(init_v_width - 1))
-		steps = -steps;
-
-	uV = ref_uV + steps * step_size_uV;
-
 	/* Apply open-loop fixed adjustments to fused values */
-	return uV + adj;
+	return cpr_fused_uV(bits, init_v_width, step_size_uV, ref_uV) + adj;
 }
 
 const struct cpr_fuse *cpr_get_fuses(struct device *dev, int tid,
diff --git a/drivers/pmdomain/qcom/cpr-common.h b/drivers/pmdomain/qcom/cpr-common.h
index 1f4268b8baf6..575d4409e89e 100644
--- a/drivers/pmdomain/qcom/cpr-common.h
+++ b/drivers/pmdomain/qcom/cpr-common.h
@@ -1,6 +1,8 @@
 /* SPDX-License-Identifier: GPL-2.0 */
 
+#include <linux/bits.h>
 #include <linux/clk.h>
+#include <linux/math64.h>
 #include <linux/platform_device.h>
 #include <linux/pm_opp.h>
 #include <linux/regulator/consumer.h>
@@ -111,3 +113,34 @@ int cpr_interpolate(const struct corner *corner, int step_volt,
 		    const struct fuse_corner_data *fdata);
 int cpr_check_vreg_constraints(struct device *dev, struct regulator *vreg,
 			       struct fuse_corner *f);
+
+/*
+ * Voltage of a fuse holding a sign-magnitude number of steps from the
+ * reference voltage: the highest of its @width bits is the sign.
+ */
+static inline int cpr_fused_uV(u32 fuse, int width, int step_uV, int ref_uV)
+{
+	int steps = fuse & (BIT(width - 1) - 1);
+
+	if (fuse & BIT(width - 1))
+		steps = -steps;
+
+	return ref_uV + steps * step_uV;
+}
+
+/* Interpolate at @f between two set points, like the vendor drivers do */
+static inline int cpr_interpolate_linear(u64 f_low, int y_low, u64 f_high,
+					 int y_high, u64 f)
+{
+	if (f_low >= f_high || y_low > y_high || f < f_low || f > f_high)
+		return y_high;
+
+	return y_high - (int)div64_u64((u64)(y_high - y_low) * (f_high - f),
+				       f_high - f_low);
+}
+
+/* Quotient change resulting from @uV with an RO scaling @ro_scale per V */
+static inline int cpr_quot_adjustment(int ro_scale, int uV)
+{
+	return div_s64((s64)ro_scale * uV, 1000000);
+}

-- 
2.47.3

