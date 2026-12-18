Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5760D606A332
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:08:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D6oB7YoV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j38MElrF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 79EA710F2E0;
	Fri, 18 Dec 2026 23:08:10 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 42F0A10F2D9
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:07:56 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIJXGp73158631
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:07:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 b6IHAwNGgdHmR1eFrmFjlQNxf5rLRhjnzcsrbcNMnFw=; b=D6oB7YoVNpiDSzNu
 M7oDWLU/H0hnN71rzZKQyM5yLepKqo7BlXk8dqB/gvhBWXViRQ4FsT6gz7siPG62
 CwOqLmt+mp21vhQAIWIHThBQatqoWtX6m9vHM9gbOlP/T4UxBuvv0jnLtDWe/il+
 M3n6i5P8R52HKMLO7Xti7h/dTLygYtJeNa8wbUirhT92y7aZ+9bg0YkkCFLGlWZr
 Zi1W8pk6w9wIfGcnjd4Q3tbHIZ1KnEcAp2Jyi6n3mPFHT4tngi3jV8xZ4rS15bZC
 9z5YnZqMpZTa/iRlzfndvBR6k0gYJ5b6E59OAdP6rTsIsF4Sxtwra0esr/2qk6WA
 CCLz/g==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb3c8m8e-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:07:55 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-5363b06bcb2so44371801cf.2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:07:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797635275; x=1798240075;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=b6IHAwNGgdHmR1eFrmFjlQNxf5rLRhjnzcsrbcNMnFw=;
 b=j38MElrFzgiXjiVcJLsvxzGvUWJEMjCGpUgEROLrDPin4dr0ekGUZqsTpQvgWVQbh/
 y7M4m7QS8UXHH55phYZeNxBkalhVW88GaewWiQarC7Mhy19R4q5031bavNARJT1VCZ4a
 R2VItCC+5wyMUF0022LEMKC/oXKrAot3Bnrpb6ofFFyalYj8WmzHsPgW0kQxLeJBGmy5
 grnr6IKrc9ldNsIAtafi4Va2AfZBp5afcUPcdsnZIbeQw9c0NWKlfeh09MamvbpMgdML
 KcNQ6to1x+yv0rfsK5dXQbyJOgrZvJCm1em2wtKYmONAJ1o9zfZBzDRmGXXeX6h/RCtD
 yZMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797635275; x=1798240075;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=b6IHAwNGgdHmR1eFrmFjlQNxf5rLRhjnzcsrbcNMnFw=;
 b=JEM8D5nwoZXI5fgu7+0In1SJ1/yFjaCpCEWVSDTiJBLujajwJW6+GRVdQz5/U5Aowd
 AJI9DxMQ8srrbZQ1yfdsE2vjqUqn2v5N5JRDVHk3gQ4RuyiCM9cJ2JGs6Uzjxu04lmB0
 v+ph2yy+g+/Jannk3aJHEozCRlqWt3iJ7kmPuR+ymsKDt3HMr0BH9jCsA+u78ZmX4zje
 f3QE+8GPTlKtMtlcdkbAgWJy+GlGvgkvkqR1s4BvfzOgAFyRTjDoxPCx9thbwJzwVSpK
 1FuDdLytIccrw5dNc1DJQlWte7NDKbxHriEvw5+oItKImBiuaas+wRuoJbMLe2gmbl9A
 l18w==
X-Forwarded-Encrypted: i=1;
 AL+hErE8ZfkGU0+b+BT59d4nAOEevdfj5k7akhJpEHncALhK13pVdIc1gOApCUsg0kQOREuz+g8cwFI6aHI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGHcHktsVyrTOgNK7jmsjiKrNvHzJxSGLP84fwf8wOr2qWcl5Y/
 n4d2ZsYGGiOhgMi1IqmzriJFrFCn0TJUR/oW5NJexsWl7JyqeNMT4G7uaz2C8TyWSF5t5iyecg+
 7SIxzkuySMtMVgOAjqq1tBMW4zjRKWT0UA0fYAyJflNgWTgDC6f0To+DIdFwZ+lgMVIUiLFg=
X-Gm-Gg: AZFdTZfpTC2r5xHu6VyPiYJRXFmJxETo1MZcMHZUCOK/U425kcl0YL3I1X2OrjmEbA2
 I/yoON9L/cdui4cpc4xos4dyvhgMXRLCi6RBQbXpFOTqHhHiFHlLnqcllKyKYKV6hytWRzDfFMi
 eLoW+Q8Q6kYa0krQzGmz1AtxRe51RYptG5IDOCzCtoLlOapel7ku4DPm9xZK+C3Pb/Os1ZnNTwv
 E26EFg226xvmUQfgpCt3dAdBvLuxXyS2wOpjsWQMja7e+xW8JFP9XOkmrnVNKWZhbVmJMiUKy7t
 65xAmp8OhCLOt7AH5WyNPq4ZB/vv99wjEIpb3Qd2czWwlq4RP3E7nx8/l/YTCruahZivBja7YRg
 IjAVr9cQIKJux8A4466oFeXz3poKdtVTEJo7f4xp+Ai3sRoGufw0L/W+8wwdm9v/68KTV+X32nV
 EksD06N6Tv21xXLxNapVXcWRHs4Lh9lvkKGJMdc6wJYc9lVb6P6ihhQEBmDEkl3GPLL7R3A6S3
X-Received: by 2002:a05:622a:1e1a:b0:560:4aed:557c with SMTP id
 d75a77b69052e-5606a5048e2mr954931cf.25.1797635274171; 
 Fri, 18 Dec 2026 15:07:54 -0800 (PST)
X-Received: by 2002:a05:622a:1e1a:b0:560:4aed:557c with SMTP id
 d75a77b69052e-5606a5048e2mr953981cf.25.1797635273519; 
 Fri, 18 Dec 2026 15:07:53 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 15:07:50 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:27 +0200
Subject: [PATCH v16 43/70] pmdomain: qcom: cpr3-cpu: run the CPU clusters
 from their LDOs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-cpr3-gfx-v16-43-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=17067;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=5HR7Dqdf/HDgvo2nfaZT8WqDdt3NXQ9J04zTbGHH9S8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbw1YN1IYQYbzKd4VkaO4qPAUK4OdkTMb3PDj
 2K6kfTDsW2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8NQAKCRCLPIo+Aiko
 1YQ2B/9V7GAtpfgbJBLyCtr5a6BFGgqIKKwKGI0/4tdn1CsT8KKLTwTMD8itjfincz/6kLGa0IT
 I7NxwLifbqNiaNG5oJzh66PesL0DE2kSgFHzgLoViQrkvaPhnWyq0WvEbMYVnJ5jLFN6CLy60L7
 cbEDIGCmXDPjkBxTz0xGM6vA1fLYl82YeJcwwhKi2zfGrexk5SoDo8BWBEtrYcK6OHjMV/bxMfk
 cWgnkB8Fky4H+r0nNG190lEfbNweNZrd3An6B9CFL5IrK6YQmbjm3PoWsoGqz2h86YiYpTuN9qS
 1rlqnMZmwI58Mi65TwDXSc9p25+z+7I6aW6yW1bQ5a/Gbv0q
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: krgY2zoicRMwWpLVAim264J_xiQVJT2V
X-Authority-Analysis: v=2.4 cv=Sa9i5fRu c=1 sm=1 tr=0 ts=6b25bccb cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=xXh_OhuCBBq_B-aU7WMA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: krgY2zoicRMwWpLVAim264J_xiQVJT2V
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX0jhLaLg4UZfB
 wZe8Mma1VHFh+Polv3tCsHCVESh/i0+mbO250Npt+PHJNWTlYgXr24JWXEmNk04z6QdFhdJt1cR
 4JbDkBTgkng5FgNOwUYs4xSx3JxfsoA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX4t/JXCVLeiNu
 UtmgZN+7fGYOn6v5Gb+pozhYhHPTS0YwdftHDyn9wqseeasTQlNdeKhNjRKTpA/dg73sPjPOBic
 RbGGItG2LFGYszvbIdbqiA5zm9SfN1ML0TEsBCZs2Wkk6NP25hbmrfvCc8vq0Vpqn3HZkM92zo7
 umqccxOnu2748xm864Of2YETFne3/JML/xqyag0w/1K3+Eq8daqakkBApp/gmtUEkAeb7uCdUfN
 C8E43hWV3W6scpt1zaX33PP0rA45D2XceNkDWrWDYGj2hRx17OcszmfEEgCoVx5ZtAeDLpzseSF
 6S9G5mA4M7eZKEO1VU9He4MSHjkHd8brw2wC/QFFNiflfSWizcBLDi3e2u+LJJCfQIMqJ4R+gkY
 ZUnqreCYXk6t4lyn/UxXN8aBwcPuYXy3pc3uVCCC82lxMgvN8OaK4qu14okZz+G7Fxn9Qs5hP6/
 6+myPd/3nXF4ZxKvitw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 malwarescore=0 bulkscore=0 lowpriorityscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 phishscore=0 impostorscore=0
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

VDD_APCC follows the most demanding of the two CPU clusters and the CPU
bus fabric, so an idle cluster runs at the voltage another one needs.

Like the vendor driver, run a cluster from its LDO at the open-loop
voltage of its corner when the rail is at least the minimum headroom
above it, keeping the maximum headroom to the rail ceiling. Unlike the
vendor driver, only do so with the rail at the array power mux threshold
or above. The LDO output can then always be parked at the memory
accelerator threshold to switch the cluster memories, which now follow
the LDO output, while the vendor driver switches modes across that
threshold and leaves the memories on the wrong setting.

Go back to the rail before the last CPU of a cluster goes offline, as the
firmware may then collapse the cluster, and across system suspend and
shutdown. A cluster which fails to switch to its LDO stays on the rail.
LDO retention stays disallowed, as no idle state uses it.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr3-cpu.c | 365 +++++++++++++++++++++++++++++++++++++--
 1 file changed, 354 insertions(+), 11 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr3-cpu.c b/drivers/pmdomain/qcom/cpr3-cpu.c
index 2ad96e9e4b5d..af7799d58047 100644
--- a/drivers/pmdomain/qcom/cpr3-cpu.c
+++ b/drivers/pmdomain/qcom/cpr3-cpu.c
@@ -8,6 +8,7 @@
 #include <linux/bitops.h>
 #include <linux/clk.h>
 #include <linux/cpu.h>
+#include <linux/cpuhotplug.h>
 #include <linux/debugfs.h>
 #include <linux/delay.h>
 #include <linux/interrupt.h>
@@ -29,6 +30,9 @@
 #include "cpr-common.h"
 #include "cpr3-regs.h"
 
+#define APCC_PWR_CTL_OVERRIDE			0x38
+#define APCC_PWR_CTL_OVERRIDE_PGS(cluster)	(GENMASK(2, 0) << (3 * (cluster)))
+
 #define APCC_APM_MODE				0x98
 #define APCC_APM_MODE_MX			0x00
 #define APCC_APM_MODE_APCC			0x10
@@ -111,6 +115,12 @@ struct cpr3_cpu_vadj {
  * @num_oloop_min_diff: number of entries in @oloop_min_diff
  * @dynamic_floor_level: level whose settled voltage stays the floor while
  *                     the domain is collapsed, 0 for none
+ * @ldo_supply:        supply name of the LDO which can run the cluster, NULL
+ *                     for none
+ * @ldo_min_headroom_uV: smallest rail to LDO output difference
+ * @cluster:           index of the cluster in the APCC
+ * @mem_acc_mask:      accelerator selector bits of the cluster memories
+ * @mem_acc_low:       their value below the threshold
  */
 struct cpr3_cpu_domain_desc {
 	unsigned int thread;
@@ -127,6 +137,23 @@ struct cpr3_cpu_domain_desc {
 	const int *oloop_min_diff;
 	unsigned int num_oloop_min_diff;
 	unsigned int dynamic_floor_level;
+	const char *ldo_supply;
+	int ldo_min_headroom_uV;
+	unsigned int cluster;
+	u32 mem_acc_mask;
+	u32 mem_acc_low;
+};
+
+/**
+ * struct cpr3_cpu_ldo_desc - CPU cluster LDO parameters
+ * @max_headroom_uV: largest rail ceiling to LDO output difference
+ * @min_uV:          lowest LDO output
+ * @max_uV:          highest LDO output
+ */
+struct cpr3_cpu_ldo_desc {
+	int max_headroom_uV;
+	int min_uV;
+	int max_uV;
 };
 
 /**
@@ -157,6 +184,7 @@ struct cpr3_cpu_domain_desc {
  * @mem_acc_low:        accelerator selector value below the threshold
  * @tz_clk_ctrl:        the CPU clocks must be parked by the TZ across APM
  *                      switches and recalibrated after voltage changes
+ * @ldo:                CPU cluster LDO parameters
  */
 struct cpr3_cpu_desc {
 	u32 min_soc_version;
@@ -185,6 +213,7 @@ struct cpr3_cpu_desc {
 	u32 mem_acc_mask;
 	u32 mem_acc_low;
 	bool tz_clk_ctrl;
+	struct cpr3_cpu_ldo_desc ldo;
 };
 
 struct cpr3_cpu_fuses {
@@ -219,6 +248,13 @@ struct cpr3_cpu_domain {
 	int *cloop_vadj;
 	struct cpr3_cpu_corner *corner;
 	bool voted;
+
+	struct cpumask cpus;
+	struct regulator *ldo;
+	int ldo_uV;
+	bool ldo_on;
+	bool ldo_acc_low;
+	bool ldo_failed;
 };
 
 struct cpr3_cpu_thread {
@@ -246,6 +282,10 @@ struct cpr3_cpu_drv {
 
 	bool cloop;
 	bool resume_loop;
+	bool ldo_blocked;
+	struct cpumask online;
+	struct hlist_node cpuhp_node;
+	int cpuhp_state;
 	bool apm_apcc;
 	bool mem_acc_low;
 	int boot_uV;
@@ -338,15 +378,158 @@ static int cpr3_cpu_switch_apm(struct cpr3_cpu_drv *drv, bool apcc)
 	return 0;
 }
 
+/* The memories of a cluster running from its LDO follow the LDO output */
 static void cpr3_cpu_set_mem_acc(struct cpr3_cpu_drv *drv, bool low)
 {
 	const struct cpr3_cpu_desc *desc = drv->desc;
+	u32 mask = desc->mem_acc_mask;
+	unsigned int i;
 
-	regmap_update_bits(drv->apcc, APCC_MEM_ACC, desc->mem_acc_mask,
+	for (i = 0; i < desc->num_domains; i++)
+		if (drv->domains[i].ldo_on)
+			mask &= ~drv->domains[i].desc->mem_acc_mask;
+
+	regmap_update_bits(drv->apcc, APCC_MEM_ACC, mask,
 			   low ? desc->mem_acc_low : 0);
 	drv->mem_acc_low = low;
 }
 
+static void cpr3_cpu_ldo_write(struct cpr3_cpu_drv *drv,
+			       struct cpr3_cpu_domain *dom, int uV)
+{
+	int ret;
+
+	if (uV == dom->ldo_uV)
+		return;
+
+	ret = regulator_set_voltage(dom->ldo, uV, INT_MAX);
+	if (ret) {
+		dev_err_ratelimited(drv->dev, "%s: failed to set the LDO to %d uV: %d\n",
+				    dom->pd.name, uV, ret);
+		return;
+	}
+
+	dom->ldo_uV = uV;
+}
+
+static void cpr3_cpu_ldo_move(struct cpr3_cpu_drv *drv,
+			      struct cpr3_cpu_domain *dom, int uV)
+{
+	const struct cpr3_cpu_domain_desc *ddesc = dom->desc;
+	int acc = drv->desc->mem_acc_threshold_uV;
+
+	if (acc && dom->ldo_acc_low != (uV < acc)) {
+		cpr3_cpu_ldo_write(drv, dom, acc);
+		regmap_update_bits(drv->apcc, APCC_MEM_ACC, ddesc->mem_acc_mask,
+				   uV < acc ? ddesc->mem_acc_low : 0);
+		dom->ldo_acc_low = uV < acc;
+	}
+
+	cpr3_cpu_ldo_write(drv, dom, uV);
+}
+
+static int cpr3_cpu_ldo_set_mode(struct cpr3_cpu_drv *drv,
+				 struct cpr3_cpu_domain *dom, bool ldo)
+{
+	int ret;
+
+	ret = regulator_allow_bypass(dom->ldo, !ldo);
+	if (ret) {
+		dev_err(drv->dev, "%s: failed to switch to %s: %d\n",
+			dom->pd.name, ldo ? "LDO" : "BHS", ret);
+		return ret;
+	}
+
+	dom->ldo_on = ldo;
+
+	return 0;
+}
+
+/*
+ * The LDO output starts from the rail minus the headroom, which is above the
+ * memory accelerator threshold, and the cluster memories keep the settings
+ * of the rail until the output moves.
+ */
+static int cpr3_cpu_ldo_enter(struct cpr3_cpu_drv *drv,
+			      struct cpr3_cpu_domain *dom, int rail_uV)
+{
+	const struct cpr3_cpu_ldo_desc *ldo = &drv->desc->ldo;
+
+	dom->ldo_acc_low = drv->mem_acc_low;
+	cpr3_cpu_ldo_write(drv, dom, min(rail_uV - dom->desc->ldo_min_headroom_uV,
+					 ldo->max_uV));
+
+	return cpr3_cpu_ldo_set_mode(drv, dom, true);
+}
+
+static int cpr3_cpu_ldo_exit(struct cpr3_cpu_drv *drv,
+			     struct cpr3_cpu_domain *dom, int rail_uV)
+{
+	const struct cpr3_cpu_ldo_desc *ldo = &drv->desc->ldo;
+
+	cpr3_cpu_ldo_move(drv, dom, min(rail_uV - dom->desc->ldo_min_headroom_uV,
+					ldo->max_uV));
+
+	return cpr3_cpu_ldo_set_mode(drv, dom, false);
+}
+
+/*
+ * A cluster runs from its LDO at the open-loop voltage of its corner when
+ * the rail is high enough above it. The rail must also be at the array power
+ * mux threshold or above: the LDO can then always be parked at the memory
+ * accelerator threshold to switch the cluster memories, and its headroom
+ * only depends on the CPU rail. The transitions happen at @now_uV, the rail
+ * voltage before a decrease and after an increase to @new_uV.
+ */
+static int cpr3_cpu_ldo_update(struct cpr3_cpu_drv *drv, int new_uV,
+			       int now_uV)
+{
+	const struct cpr3_cpu_desc *desc = drv->desc;
+	const struct cpr3_cpu_ldo_desc *ldo = &desc->ldo;
+	unsigned int i;
+	int ret;
+
+	for (i = 0; i < desc->num_domains; i++) {
+		struct cpr3_cpu_domain *dom = &drv->domains[i];
+		struct cpr3_cpu_corner *c = dom->corner;
+		bool allowed;
+
+		if (!dom->ldo)
+			continue;
+
+		allowed = c && !drv->ldo_blocked && !dom->ldo_failed &&
+			  cpumask_intersects(&dom->cpus, &drv->online) &&
+			  new_uV >= desc->apm_threshold_uV &&
+			  new_uV >= c->open_uV + dom->desc->ldo_min_headroom_uV &&
+			  c->open_uV >= ldo->min_uV && c->open_uV <= ldo->max_uV;
+
+		if (!allowed) {
+			if (dom->ldo_on) {
+				ret = cpr3_cpu_ldo_exit(drv, dom, now_uV);
+				if (ret)
+					return ret;
+			}
+			continue;
+		}
+
+		if (!dom->ldo_on) {
+			ret = cpr3_cpu_ldo_enter(drv, dom, now_uV);
+			if (ret) {
+				dom->ldo_failed = true;
+				return cpr3_cpu_ldo_exit(drv, dom, now_uV);
+			}
+		}
+
+		cpr3_cpu_ldo_move(drv, dom,
+				  min(max(c->open_uV,
+					  max(drv->ceiling_uV, now_uV) -
+					  ldo->max_headroom_uV),
+				      ldo->max_uV));
+	}
+
+	return 0;
+}
+
 /*
  * The memory accelerator and the array power mux are switched with the rail
  * at their threshold, so that they match the voltage on both sides of the
@@ -362,8 +545,14 @@ static int cpr3_cpu_scale_vdd(struct cpr3_cpu_drv *drv, int new_uV)
 	unsigned int i;
 	int ret;
 
+	if (new_uV < drv->last_uV) {
+		ret = cpr3_cpu_ldo_update(drv, new_uV, drv->last_uV);
+		if (ret)
+			return ret;
+	}
+
 	if (new_uV == drv->last_uV)
-		return 0;
+		return cpr3_cpu_ldo_update(drv, new_uV, new_uV);
 
 	for (i = 0; i < 2; i++) {
 		bool acc_first = up == (acc <= apm);
@@ -389,7 +578,11 @@ static int cpr3_cpu_scale_vdd(struct cpr3_cpu_drv *drv, int new_uV)
 		}
 	}
 
-	return cpr3_cpu_set_vdd(drv, new_uV);
+	ret = cpr3_cpu_set_vdd(drv, new_uV);
+	if (ret)
+		return ret;
+
+	return cpr3_cpu_ldo_update(drv, new_uV, new_uV);
 }
 
 static bool cpr3_cpu_all_voted(struct cpr3_cpu_drv *drv)
@@ -462,13 +655,13 @@ static int cpr3_cpu_update(struct cpr3_cpu_drv *drv)
 	ceiling = max(ceiling, floor);
 	last = clamp(last, floor, ceiling);
 
+	drv->floor_uV = floor;
+	drv->ceiling_uV = ceiling;
+
 	ret = cpr3_cpu_scale_vdd(drv, last);
 	if (ret)
 		return ret;
 
-	drv->floor_uV = floor;
-	drv->ceiling_uV = ceiling;
-
 	if (!drv->cloop)
 		return 0;
 
@@ -876,10 +1069,13 @@ static int cpr3_cpu_attach_dev(struct generic_pm_domain *pd,
 
 	guard(mutex)(&drv->lock);
 
+	cpu = of_cpu_node_to_id(dev->of_node);
+	if (cpu >= 0)
+		cpumask_set_cpu(cpu, &dom->cpus);
+
 	if (dom->consumer)
 		return 0;
 
-	cpu = of_cpu_node_to_id(dev->of_node);
 	dom->consumer = cpu >= 0 ? get_cpu_device(cpu) : dev;
 	if (!dom->consumer)
 		return -ENODEV;
@@ -997,6 +1193,118 @@ static irqreturn_t cpr3_cpu_irq_handler(int irq, void *data)
 	return IRQ_HANDLED;
 }
 
+static void cpr3_cpu_ldo_block(struct cpr3_cpu_drv *drv, bool block)
+{
+	guard(mutex)(&drv->lock);
+
+	drv->ldo_blocked = block;
+	cpr3_cpu_ldo_update(drv, drv->last_uV, drv->last_uV);
+}
+
+/*
+ * The firmware may collapse a cluster once its last CPU is off, which the
+ * LDO must not be used across.
+ */
+static int cpr3_cpu_cpu_online(unsigned int cpu, struct hlist_node *node)
+{
+	struct cpr3_cpu_drv *drv = hlist_entry(node, struct cpr3_cpu_drv,
+					       cpuhp_node);
+
+	guard(mutex)(&drv->lock);
+
+	cpumask_set_cpu(cpu, &drv->online);
+	cpr3_cpu_ldo_update(drv, drv->last_uV, drv->last_uV);
+
+	return 0;
+}
+
+static int cpr3_cpu_cpu_offline(unsigned int cpu, struct hlist_node *node)
+{
+	struct cpr3_cpu_drv *drv = hlist_entry(node, struct cpr3_cpu_drv,
+					       cpuhp_node);
+
+	guard(mutex)(&drv->lock);
+
+	cpumask_clear_cpu(cpu, &drv->online);
+
+	return cpr3_cpu_ldo_update(drv, drv->last_uV, drv->last_uV);
+}
+
+/*
+ * The clusters start from the rail, with LDO retention disallowed like the
+ * vendor driver does.
+ */
+static int cpr3_cpu_ldo_init(struct cpr3_cpu_drv *drv)
+{
+	const struct cpr3_cpu_desc *desc = drv->desc;
+	bool found = false;
+	unsigned int i;
+	int ret;
+
+	for (i = 0; i < desc->num_domains; i++) {
+		struct cpr3_cpu_domain *dom = &drv->domains[i];
+		const struct cpr3_cpu_domain_desc *ddesc = dom->desc;
+		struct regulator *ldo;
+
+		if (!ddesc->ldo_supply)
+			continue;
+
+		ldo = devm_regulator_get_optional(drv->dev, ddesc->ldo_supply);
+		if (IS_ERR(ldo)) {
+			if (PTR_ERR(ldo) == -ENODEV)
+				continue;
+			return dev_err_probe(drv->dev, PTR_ERR(ldo),
+					     "failed to get the %s supply\n",
+					     ddesc->ldo_supply);
+		}
+
+		ret = regulator_allow_bypass(ldo, true);
+		if (ret)
+			return dev_err_probe(drv->dev, ret,
+					     "failed to bypass the %s supply\n",
+					     ddesc->ldo_supply);
+
+		ret = regulator_get_voltage(ldo);
+		if (ret < 0)
+			return ret;
+
+		dom->ldo = ldo;
+		dom->ldo_uV = ret;
+		regmap_update_bits(drv->apcc, APCC_PWR_CTL_OVERRIDE,
+				   APCC_PWR_CTL_OVERRIDE_PGS(ddesc->cluster),
+				   APCC_PWR_CTL_OVERRIDE_PGS(ddesc->cluster));
+		found = true;
+	}
+
+	if (!found)
+		return 0;
+
+	ret = cpuhp_setup_state_multi(CPUHP_AP_ONLINE_DYN,
+				      "pmdomain/qcom/cpr3-cpu:online",
+				      cpr3_cpu_cpu_online, cpr3_cpu_cpu_offline);
+	if (ret < 0)
+		return ret;
+	drv->cpuhp_state = ret;
+
+	ret = cpuhp_state_add_instance(drv->cpuhp_state, &drv->cpuhp_node);
+	if (ret) {
+		cpuhp_remove_multi_state(drv->cpuhp_state);
+		drv->cpuhp_state = 0;
+	}
+
+	return ret;
+}
+
+static void cpr3_cpu_ldo_remove(struct cpr3_cpu_drv *drv)
+{
+	if (!drv->cpuhp_state)
+		return;
+
+	cpuhp_state_remove_instance_nocalls(drv->cpuhp_state, &drv->cpuhp_node);
+	cpuhp_remove_multi_state(drv->cpuhp_state);
+	cpr3_cpu_ldo_block(drv, true);
+}
+
 static int cpr3_cpu_cl_init(struct platform_device *pdev,
 			    struct cpr3_cpu_drv *drv, void __iomem *base)
 {
@@ -1126,6 +1434,11 @@ static int cpr3_cpu_debug_domain_show(struct seq_file *s, void *unused)
 	guard(mutex)(&drv->lock);
 
 	seq_printf(s, "corner %d\n", dom->corner ? (int)(dom->corner - dom->corners) : -1);
+	if (dom->ldo)
+		seq_printf(s, "%s, LDO %d uV, mem-acc %s%s\n",
+			   dom->ldo_on ? "LDO" : "BHS", dom->ldo_uV,
+			   (dom->ldo_on ? dom->ldo_acc_low : drv->mem_acc_low) ?
+			   "low" : "high", dom->ldo_failed ? ", failed" : "");
 	for (i = 0; i < dom->num_corners; i++) {
 		struct cpr3_cpu_corner *c = &dom->corners[i];
 
@@ -1372,24 +1685,37 @@ static int cpr3_cpu_probe(struct platform_device *pdev)
 	if (ret)
 		goto err_remove;
 
-	ret = of_genpd_add_provider_onecell(dev->of_node, &drv->cell_data);
+	ret = cpr3_cpu_ldo_init(drv);
 	if (ret)
 		goto err_remove;
 
+	ret = of_genpd_add_provider_onecell(dev->of_node, &drv->cell_data);
+	if (ret)
+		goto err_ldo;
+
 	platform_set_drvdata(pdev, drv);
 	cpr3_cpu_debugfs_init(drv);
 
 	return 0;
 
+err_ldo:
+	cpr3_cpu_ldo_remove(drv);
 err_remove:
 	cpr3_cpu_domains_remove(drv);
 	return ret;
 }
 
+static void cpr3_cpu_shutdown(struct platform_device *pdev)
+{
+	cpr3_cpu_ldo_block(platform_get_drvdata(pdev), true);
+}
+
 static int cpr3_cpu_suspend(struct device *dev)
 {
 	struct cpr3_cpu_drv *drv = dev_get_drvdata(dev);
 
+	cpr3_cpu_ldo_block(drv, true);
+
 	guard(mutex)(&drv->lock);
 
 	drv->resume_loop = drv->loop.on;
@@ -1403,10 +1729,11 @@ static int cpr3_cpu_resume(struct device *dev)
 {
 	struct cpr3_cpu_drv *drv = dev_get_drvdata(dev);
 
-	guard(mutex)(&drv->lock);
+	scoped_guard(mutex, &drv->lock)
+		if (drv->resume_loop)
+			cpr3_loop_enable(&drv->loop, true);
 
-	if (drv->resume_loop)
-		cpr3_loop_enable(&drv->loop, true);
+	cpr3_cpu_ldo_block(drv, false);
 
 	return 0;
 }
@@ -1557,6 +1884,11 @@ static const struct cpr3_cpu_domain_desc msm8996_cpu_domains[] = {
 		.cloop_fuse_adjust = msm8996_pwrcl_cloop_fuse_adjust,
 		.oloop_min_diff = msm8996_cpu_oloop_min_diff,
 		.num_oloop_min_diff = ARRAY_SIZE(msm8996_cpu_oloop_min_diff),
+		.ldo_supply = "pwrcl-ldo",
+		.ldo_min_headroom_uV = 150000,
+		.cluster = 0,
+		.mem_acc_mask = GENMASK(1, 0),
+		.mem_acc_low = 2,
 	},
 	/* Performance cluster */
 	{
@@ -1572,6 +1904,11 @@ static const struct cpr3_cpu_domain_desc msm8996_cpu_domains[] = {
 		.oloop_min_diff = msm8996_cpu_oloop_min_diff,
 		.num_oloop_min_diff = ARRAY_SIZE(msm8996_cpu_oloop_min_diff),
 		.dynamic_floor_level = 1,
+		.ldo_supply = "perfcl-ldo",
+		.ldo_min_headroom_uV = 150000,
+		.cluster = 1,
+		.mem_acc_mask = GENMASK(3, 2),
+		.mem_acc_low = 2 << 2,
 	},
 	/* CPU bus fabric */
 	{
@@ -1635,6 +1972,11 @@ static const struct cpr3_cpu_desc msm8996_cpu_desc = {
 	.mem_acc_mask = GENMASK(4, 0),
 	.mem_acc_low = BIT(4) | (2 << 2) | 2,
 	.tz_clk_ctrl = true,
+	.ldo = {
+		.max_headroom_uV = 470000,
+		.min_uV = 545000,
+		.max_uV = 890000,
+	},
 };
 
 static const struct of_device_id cpr3_cpu_match_table[] = {
@@ -1645,6 +1987,7 @@ MODULE_DEVICE_TABLE(of, cpr3_cpu_match_table);
 
 static struct platform_driver cpr3_cpu_driver = {
 	.probe = cpr3_cpu_probe,
+	.shutdown = cpr3_cpu_shutdown,
 	.driver = {
 		.name = "qcom-cpr3-cpu",
 		.of_match_table = cpr3_cpu_match_table,

-- 
2.47.3

