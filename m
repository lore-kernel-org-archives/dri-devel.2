Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 128C2606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:08:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kd+/0O4j;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EeqCUANx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 56472113AC0;
	Fri, 18 Dec 2026 23:08:19 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 58EC410F2DC
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:07:58 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIJQapC3678781
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:07:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 /Q5CSvxon5IBiW74iMMAgJam4hFEr75U2ZKvGgxhUwA=; b=kd+/0O4jBMdq4ApC
 UD1h3reoegfFmB5ZPBMdC9fMu9wpRitcJABhUgOIc4QSPUg/HYqjJ0TcRrcbNTpa
 jawJ12FOL4BGd6GE+R2tPk55vLfLJ0FBqo31W8OoWqPzou1m6e+R3mFW6iViX0cJ
 rOQoDye+KniK5AS28eKZBLJJumUDRk6jqJjKbaXrE9LTaBI2Di+qsedfQYTAGD7K
 u42KN9qxYqUjGwQm4Dmc4QrRklcCgEvHVRywKVQyKh9Et2nqIaCRzq3rtt8/D4l8
 tTQc121F0JemQEA3KNIgMXctVYmlnWHaAh3OhuhXbJcbo2/0G8UoMJl06KBhAF7s
 4bAj4Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn8hf18bq-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:07:57 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-95041ca2e02so310419785a.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:07:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797635276; x=1798240076;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/Q5CSvxon5IBiW74iMMAgJam4hFEr75U2ZKvGgxhUwA=;
 b=EeqCUANxvwYhkg4Sx4/5L2aqD6ggkfhrWyPi8BZ3sTSW+fT9mE9ZlqGk+YNB6pU2/T
 vLprQIoJDIakcKby/9oGlJ9XEWcLWzAjq5n81hpov21gqny2KOOxo21YNKVEIxx8eIzw
 In3pzKesANO7nuUMuhQ7r+iI6EqLc3GHAjwqpiJqO0DiuMqbdGYEEEmpjyF/p/SNZt4z
 IwdhjBGMZRX1K4EIigKanK6UcBDp0HqSE3W8lLupLwUsmertGFJOSa2nRCVn1DZ9dMHf
 A4fFa5B8wdLxSlwvCcBhJdaptnfOKem5QKm84VeMWxGYGVS9niVn5CpP78KKjgLYzR3F
 48ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797635276; x=1798240076;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/Q5CSvxon5IBiW74iMMAgJam4hFEr75U2ZKvGgxhUwA=;
 b=UNTSCQvt/8T5ZPLmVOBE2QlAGSVLy+0YAU9IsIK72Tr3fkHPJF9vw5NKsM5P69lPH3
 26TFClkb1uVU3r5WT1994qpWTLtukCK97TVEmEI3kjQ/j1jNTnH49u7oXniUVC+CnGSz
 ZGcLDgGvQF/iA71G3h35gKBg1yTLcd3K9RoLrg/FewSCAvpTLDaseMfXPJigX9eq8Dr2
 c7F8g2zKzbBev/ch3H4b6LlPuPkA/qSMa8vMzOnWACBHr26iqFrEfqI8sOro03SJxUsI
 sxvNXMRN24xRnKk7KmtBSZl09rvaI86L4PTDkBuO9bBZerwAlMueBVF4/wtXZU4KF306
 /Xbg==
X-Forwarded-Encrypted: i=1;
 AL+hErEtrFAqs6c+PBOuuNQSv5usDjR2wVzwWa7pWm4o4zQs74BUT08GoNvoYQFRBqnzfbXVc5HQQjnNrsQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH7CRxflxNyl/FFqNtlegcmWFnFVw7DKlyj0PU5OvqmJNp/Abh6
 YninAjIR/rMBnGy81CDucj8xUgV7woaepGh9QElbSF8lFPCQ8H7JOtADZghE3Wy2Bzr5Bkf4/Dg
 SI2TkzftziLWDvif+BrtHwnh49it+x9YZogdthbCz2I3P2OycJfUSHO+stU5TWjGAJlpZxNk=
X-Gm-Gg: AZFdTZeGU/+JCLV0xOx16LlnsoUh1CSCvc6yHhV4utkkrMEUD1YRdR3+uH2QKiYL7ft
 85X7N3t9m7WVN/Gb07aecwbd0l4JiJTqOFizwjCcD4NCXgtJ79iZZ6NVCLUqI083gEXcg5mvFFd
 2mYMb/pF7ZAKZB69Txc1Cwsr+lYYp3z4/ozVeyi75PWxhTl+sH9kepjlZCp+J0m9segafQffTBq
 EwYaWVOLde6swA5A7vCkKmzBk8+gkUlsAb7m5Fo6WxQRoGwfwA7tYn7unANR5igtbKHg8kp8IDD
 vcSLqXAZJhZ0X1OVviHkFdljurf5vioyJLAL+WYrnDqu3h9OAUUJ9pGkMEFTwDIRoV2t++iCRUZ
 0Ym/BDXZbDbKbYCsdvKS4+v0N76FFcUYS9wxxBuzqjqzu+UGRCfNYXoJ3KdJ/gbGYmAc+L9bLip
 gVoAbPtHG+Q0haSpf2MlKtnUm4ZPZL/APf9M2Lmwm4caIafXHKkut0hev1OVyr4TXaUecd/mEw
X-Received: by 2002:a05:620a:410f:b0:949:70ec:7e9d with SMTP id
 af79cd13be357-951dd5b8471mr10459585a.14.1797635275973; 
 Fri, 18 Dec 2026 15:07:55 -0800 (PST)
X-Received: by 2002:a05:620a:410f:b0:949:70ec:7e9d with SMTP id
 af79cd13be357-951dd5b8471mr10449585a.14.1797635275225; 
 Fri, 18 Dec 2026 15:07:55 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 15:07:54 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:28 +0200
Subject: [PATCH v16 44/70] pmdomain: qcom: cpr3-cpu: add MSM8996Pro support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-cpr3-gfx-v16-44-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=15728;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=PZgFvzPb7hHz7StzQeKmfgBenUiYXB9FcNnDQQhWSNc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbw2gbyqcGf1lj2MyknBNMLfX2p0FhFzHsUxr
 JRJWTVkVjaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8NgAKCRCLPIo+Aiko
 1fW2B/9+rCm+6GTt+10OBWBeJGWpYK7ojpAjIvGxzYNuFE+IZgGJsNnZ4nnDv5JCg3BkJbehEHg
 aCMgsFWk0XOA7JPOMR2jDz6xHOWY7LkwbzoHPhbkkq9gArqoS+BXb8UxPXCXa20pd4lZovTOSiE
 Bg3hdSRd1E+uI4kEm7carOs5fC6IguRuLHYtRCWooPkby52uGtAR2aY8NWhpCigafgZarU0SZqX
 f4xt7PtPRYWrTTGLFU+is4GITbT4P/HNILt9Vd1PeBuNMcNzW2rHO5G96gFIDUtD8Bp2eZSlYRy
 tvv8rOls9h/UzpwmDCHINfdHX77YWv1KjbDXAOt36oxDECOn
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=J7Q/fwnS c=1 sm=1 tr=0 ts=6b25bccd cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=PSwq0UhAOTzPf2fhNRwA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX52wfhIb9ZlZT
 ZvAas3vNrLfrLIX2QQ+iuWerRqMUDLPTzMnLU2IWYg3B6QQT3i5C8djiWDIj9LSpv8mBm1W/VxX
 wZReciQchBBhEnQImm+RzBvFgrDcvi4=
X-Proofpoint-ORIG-GUID: n9-Lt4G3V1F1kAa8zKmJCJ9iC01Hv5DR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXwvuOPx+uOvrQ
 LXK/d4TLy3XZp0UQQQy2mQyneriM3lTwktsvemWA2TEnvFmJjkHbgiswsi/+t5RlFZLc0g0IJho
 RysxVW6BUVeTVguYsm/2Lz38JwG/W99geIW8FbtlicwhPzVyBqrgoWK4ewAUHA2pIe9j41q3PDh
 Nco26+XbZD7n4PxSHSE144Wojt5D+7uCs+193i38wtj4fz3Q4vGCo0uCpHK2Dee/ANXI9F/Qrun
 EQFyYS7/WbtOgJMngCvCv10KMGmSGFp1OuL+HCXhoCxoKjodCGLBKvI6gtc12nFAvh27fltcZBC
 D8pAy8SDFQzYKzpkc/zG1OMJcR+GoDnHr6hLBhQrARb+2/yuXCUXoA2fr5iOAdTGC96JJ+zmThH
 65LLgVO8UucM/I0aSOQG1Xm++fD/noko8y8OdQ8rLSqrB4xdmu/XkfNJs8cAkUov70C2E2O+yjO
 qHRK0mW987o+r3Lwh9A==
X-Proofpoint-GUID: n9-Lt4G3V1F1kAa8zKmJCJ9iC01Hv5DR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 adultscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0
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

The CPU rail of MSM8996Pro stays at the voltage the bootloader left, as
the CPU CPR3 driver only knows the MSM8996 tables.

Add the Pro ones, from the vendor driver. Apart from the tables, Pro
differs in a few ways:

 - the MinSVS fuse corner spans more corners from fusing revision 2 on;
 - the TURBO fmax corner of the power cluster is not an operating point,
   and the top corner runs above it at a speed bin specific rate;
 - the CPU bus fabric has fused voltage offsets, from fusing revision 1
   on, which move both its open-loop voltages and its target quotients;
 - each cluster needs its own LDO headroom;
 - the TZ does not park and recalibrate the CPU clocks, the hardware
   recalibrates them after voltage changes once given the settling
   delays.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr3-cpu.c | 314 ++++++++++++++++++++++++++++++++++++++-
 1 file changed, 312 insertions(+), 2 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr3-cpu.c b/drivers/pmdomain/qcom/cpr3-cpu.c
index af7799d58047..f27b66e925e4 100644
--- a/drivers/pmdomain/qcom/cpr3-cpu.c
+++ b/drivers/pmdomain/qcom/cpr3-cpu.c
@@ -43,6 +43,10 @@
 #define APCC_APM_SWITCH_TIMEOUT_US		10
 
 #define APCC_MEM_ACC				0xc0
+#define APCC_RECAL_CPR_DLY			0xc8
+#define APCC_RECAL_CPR_DLY_SETTING		0x00000000
+#define APCC_RECAL_VCTL_DLY			0xd0
+#define APCC_RECAL_VCTL_DLY_SETTING		0x800003ff
 
 #define QCOM_APCC_CLK_SMC			0xc4000020
 #define QCOM_APCC_CLK_ASSERT			0
@@ -52,6 +56,7 @@
 #define CPR3_CPU_NUM_FUSE_CORNERS		5
 #define CPR3_CPU_NUM_FUSE_REVS			8
 #define CPR3_CPU_NUM_SPEED_BINS			4
+#define CPR3_CPU_MAX_OFFSET_SEGMENTS		3
 
 #define CPR3_CPU_LIMITATION_UNSUPPORTED		2
 #define CPR3_CPU_LIMITATION_NO_CPR		3
@@ -121,6 +126,7 @@ struct cpr3_cpu_vadj {
  * @cluster:           index of the cluster in the APCC
  * @mem_acc_mask:      accelerator selector bits of the cluster memories
  * @mem_acc_low:       their value below the threshold
+ * @voltage_offset:    the fused voltage offsets apply to the domain
  */
 struct cpr3_cpu_domain_desc {
 	unsigned int thread;
@@ -142,6 +148,7 @@ struct cpr3_cpu_domain_desc {
 	unsigned int cluster;
 	u32 mem_acc_mask;
 	u32 mem_acc_low;
+	bool voltage_offset;
 };
 
 /**
@@ -184,6 +191,14 @@ struct cpr3_cpu_ldo_desc {
  * @mem_acc_low:        accelerator selector value below the threshold
  * @tz_clk_ctrl:        the CPU clocks must be parked by the TZ across APM
  *                      switches and recalibrated after voltage changes
+ * @hw_recal:           the hardware recalibrates the CPU clocks after voltage
+ *                      changes once given the settling delays
+ * @voltage_offset_bits: per fuse corner bit-widths of the segments of the
+ *                      fused voltage offset, least significant first, NULL
+ *                      for none
+ * @voltage_offset_min_rev: lowest fusing revision with voltage offsets
+ * @voltage_offset_step: voltage in uV per step of the fused voltage offsets
+ * @voltage_offset_width: bit-width of the fused voltage offsets
  * @ldo:                CPU cluster LDO parameters
  */
 struct cpr3_cpu_desc {
@@ -213,6 +228,11 @@ struct cpr3_cpu_desc {
 	u32 mem_acc_mask;
 	u32 mem_acc_low;
 	bool tz_clk_ctrl;
+	bool hw_recal;
+	const u8 (*voltage_offset_bits)[CPR3_CPU_MAX_OFFSET_SEGMENTS];
+	u32 voltage_offset_min_rev;
+	int voltage_offset_step;
+	int voltage_offset_width;
 	struct cpr3_cpu_ldo_desc ldo;
 };
 
@@ -275,6 +295,7 @@ struct cpr3_cpu_drv {
 	u32 fusing_rev;
 	u32 limitation;
 	u32 partial_binning;
+	int voltage_offset_uV[CPR3_CPU_NUM_FUSE_CORNERS];
 
 	struct cpr3_cpu_thread *threads;
 	struct cpr3_cpu_domain *domains;
@@ -762,6 +783,10 @@ static void cpr3_cpu_corner_voltages(struct cpr3_cpu_domain *dom,
 					  cpr3_cpu_ref_uV(drv, i)) +
 			     ddesc->oloop_fuse_adjust[drv->fusing_rev][i];
 
+	if (ddesc->voltage_offset)
+		for (i = 0; i < CPR3_CPU_NUM_FUSE_CORNERS; i++)
+			fuse_uV[i] += drv->voltage_offset_uV[i];
+
 	fuse_uV[CPR3_CPU_FC_LOWSVS] = fuse_uV[CPR3_CPU_FC_SVS];
 	for (i = 1; i < CPR3_CPU_NUM_FUSE_CORNERS; i++)
 		fuse_uV[i] = max(fuse_uV[i], fuse_uV[i - 1]);
@@ -828,15 +853,19 @@ static void cpr3_cpu_corner_quots(struct cpr3_cpu_domain *dom, const int *fmax,
 	const struct cpr3_cpu_desc *desc = drv->desc;
 	const struct cpr3_cpu_domain_desc *ddesc = dom->desc;
 	const struct cpr3_cpu_fuses *f = &drv->threads[ddesc->thread].fuses;
-	const int *adj = ddesc->cloop_fuse_adjust[drv->fusing_rev];
+	int adj[CPR3_CPU_NUM_FUSE_CORNERS];
 	int quot_low[CPR3_CPU_NUM_FUSE_CORNERS], quot_high[CPR3_CPU_NUM_FUSE_CORNERS];
 	int scale[CPR3_CPU_NUM_FUSE_CORNERS];
 	struct cpr3_cpu_corner *c = dom->corners;
 	unsigned int i, j, n = dom->num_corners;
 	int quot;
 
-	for (i = 0; i < CPR3_CPU_NUM_FUSE_CORNERS; i++)
+	for (i = 0; i < CPR3_CPU_NUM_FUSE_CORNERS; i++) {
 		scale[i] = desc->ro_scale[i][f->ro_sel[i]];
+		adj[i] = ddesc->cloop_fuse_adjust[drv->fusing_rev][i];
+		if (ddesc->voltage_offset)
+			adj[i] += drv->voltage_offset_uV[i];
+	}
 
 	quot_high[CPR3_CPU_FC_MINSVS] = f->quot[CPR3_CPU_FC_MINSVS] +
 		cpr_quot_adjustment(scale[CPR3_CPU_FC_MINSVS],
@@ -1395,6 +1424,52 @@ static int cpr3_cpu_read_fuses(struct cpr3_cpu_drv *drv, unsigned int tid,
 	return 0;
 }
 
+/*
+ * The voltage offsets are sign-magnitude numbers whose bits are scattered
+ * over several fuse rows.
+ */
+static int cpr3_cpu_read_voltage_offsets(struct cpr3_cpu_drv *drv)
+{
+	const struct cpr3_cpu_desc *desc = drv->desc;
+	unsigned int fc, i;
+	int ret;
+
+	if (!desc->voltage_offset_bits ||
+	    drv->fusing_rev < desc->voltage_offset_min_rev)
+		return 0;
+
+	for (fc = 0; fc < CPR3_CPU_NUM_FUSE_CORNERS; fc++) {
+		unsigned int shift = 0;
+		u32 val = 0;
+
+		for (i = 0; i < CPR3_CPU_MAX_OFFSET_SEGMENTS; i++) {
+			unsigned int bits = desc->voltage_offset_bits[fc][i];
+			char name[32];
+			u32 seg;
+
+			if (!bits)
+				break;
+
+			snprintf(name, sizeof(name), "cpr_voltage_offset%u_%u",
+				 fc + 1, i);
+			ret = nvmem_cell_read_variable_le_u32(drv->dev, name, &seg);
+			if (ret)
+				return ret;
+
+			val |= (seg & GENMASK(bits - 1, 0)) << shift;
+			shift += bits;
+		}
+
+		drv->voltage_offset_uV[fc] = cpr_fused_uV(val,
+							  desc->voltage_offset_width,
+							  desc->voltage_offset_step, 0);
+		dev_dbg(drv->dev, "fuse corner %u voltage offset %d uV\n", fc,
+			drv->voltage_offset_uV[fc]);
+	}
+
+	return 0;
+}
+
 static int cpr3_cpu_read_hw_state(struct cpr3_cpu_drv *drv)
 {
 	const struct cpr3_cpu_desc *desc = drv->desc;
@@ -1468,6 +1543,11 @@ static int cpr3_cpu_debug_state_show(struct seq_file *s, void *unused)
 	seq_printf(s, "speed bin %u, fusing rev %u, limitation %u, partial binning %u\n",
 		   drv->speed_bin, drv->fusing_rev, drv->limitation,
 		   drv->partial_binning);
+	if (drv->desc->voltage_offset_bits)
+		seq_printf(s, "voltage offsets %d %d %d %d %d uV\n",
+			   drv->voltage_offset_uV[0], drv->voltage_offset_uV[1],
+			   drv->voltage_offset_uV[2], drv->voltage_offset_uV[3],
+			   drv->voltage_offset_uV[4]);
 
 	for (t = 0; t < drv->desc->loop.num_threads; t++) {
 		const struct cpr3_cpu_fuses *f = &drv->threads[t].fuses;
@@ -1671,10 +1751,21 @@ static int cpr3_cpu_probe(struct platform_device *pdev)
 			return ret;
 	}
 
+	ret = cpr3_cpu_read_voltage_offsets(drv);
+	if (ret)
+		return ret;
+
 	ret = cpr3_cpu_read_hw_state(drv);
 	if (ret)
 		return ret;
 
+	if (desc->hw_recal) {
+		regmap_write(drv->apcc, APCC_RECAL_CPR_DLY,
+			     APCC_RECAL_CPR_DLY_SETTING);
+		regmap_write(drv->apcc, APCC_RECAL_VCTL_DLY,
+			     APCC_RECAL_VCTL_DLY_SETTING);
+	}
+
 	if (drv->limitation != CPR3_CPU_LIMITATION_NO_CPR) {
 		ret = cpr3_cpu_cl_init(pdev, drv, base);
 		if (ret)
@@ -1979,8 +2070,227 @@ static const struct cpr3_cpu_desc msm8996_cpu_desc = {
 	},
 };
 
+static const int msm8996pro_pwrcl_oloop_fuse_adjust[][CPR3_CPU_NUM_FUSE_CORNERS] = {
+	{ -45000, 0, 0, -25000, 0 },
+	{ }, { }, { }, { }, { }, { }, { },
+};
+
+static const int msm8996pro_pwrcl_cloop_fuse_adjust[][CPR3_CPU_NUM_FUSE_CORNERS] = {
+	{ -55000, -25000,  -5000, -20000, -15000 },
+	{      0, -15000, -15000, -15000, -15000 },
+	{      0, -15000, -15000, -15000, -15000 },
+	{      0, -15000, -15000, -15000, -15000 },
+	{      0, -15000, -15000, -15000, -15000 },
+	{      0, -15000, -15000, -15000, -15000 },
+	{      0, -15000, -15000, -15000, -15000 },
+	{      0, -15000, -15000, -15000, -15000 },
+};
+
+static const int msm8996pro_perfcl_oloop_fuse_adjust[][CPR3_CPU_NUM_FUSE_CORNERS] = {
+	{ -45000, 0, 15000, -20000, 0 },
+	{ }, { }, { }, { }, { }, { }, { },
+};
+
+static const int msm8996pro_perfcl_cloop_fuse_adjust[][CPR3_CPU_NUM_FUSE_CORNERS] = {
+	{ -55000, -20000,  15000, -15000, -10000 },
+	{      0, -10000, -15000,      0, -10000 },
+	{      0, -10000, -15000,      0, -10000 },
+	{      0, -10000, -15000,      0, -10000 },
+	{      0, -10000, -15000,      0, -10000 },
+	{      0, -10000, -15000,      0, -10000 },
+	{      0, -10000, -15000,      0, -10000 },
+	{      0, -10000, -15000,      0, -10000 },
+};
+
+static const int msm8996pro_cbf_oloop_fuse_adjust[][CPR3_CPU_NUM_FUSE_CORNERS] = {
+	{ -40000, 0, 0, -10000, -50000 },
+	{      0, 0, 0,  15000,      0 },
+	{      0, 0, 0,  15000,      0 },
+	{      0, 0, 0,  15000,      0 },
+	{      0, 0, 0,  15000,      0 },
+	{      0, 0, 0,  15000,      0 },
+	{      0, 0, 0,  15000,      0 },
+	{      0, 0, 0,  15000,      0 },
+};
+
+static const int msm8996pro_cbf_cloop_fuse_adjust[][CPR3_CPU_NUM_FUSE_CORNERS] = {
+	{ -45000, -25000, 10000, -10000, -40000 },
+	{ -15000, -10000,  5000,  20000,      0 },
+	{ -15000, -10000,  5000,  20000,      0 },
+	{ -15000, -10000,  5000,  20000,      0 },
+	{ -15000, -10000,  5000,  20000,      0 },
+	{ -15000, -10000,  5000,  20000,      0 },
+	{ -15000, -10000,  5000,  20000,      0 },
+	{ -15000, -10000,  5000,  20000,      0 },
+};
+
+/* The MinSVS fuse corner spans several corners from fusing revision 2 on */
+static const struct cpr3_cpu_fmax_map msm8996pro_pwrcl_fmax_maps[] = {
+	{
+		.bins = BIT(0) | BIT(1) | BIT(2),
+		.fmax = { 1, 6, 9, 14, 19 },
+		.turbo_hz = 1785600000,
+	}, {
+		.bins = BIT(0) | BIT(1) | BIT(2),
+		.min_rev = 2,
+		.fmax = { 3, 6, 9, 14, 19 },
+		.turbo_hz = 1785600000,
+	},
+};
+
+static const struct cpr3_cpu_fmax_map msm8996pro_perfcl_fmax_maps[] = {
+	{ .bins = BIT(0), .fmax = { 1, 7, 10, 15, 27 } },
+	{ .bins = BIT(0), .min_rev = 2, .fmax = { 4, 7, 10, 15, 27 } },
+	{
+		.bins = BIT(1) | BIT(2),
+		.fmax = { 1, 7, 10, 15, 25 },
+		.turbo_hz = 2150400000,
+	}, {
+		.bins = BIT(1) | BIT(2),
+		.min_rev = 2,
+		.fmax = { 4, 7, 10, 15, 25 },
+		.turbo_hz = 2150400000,
+	},
+};
+
+static const struct cpr3_cpu_fmax_map msm8996pro_cbf_fmax_maps[] = {
+	{ .bins = BIT(0) | BIT(1) | BIT(2), .fmax = { 1, 4, 7, 14, 19 } },
+};
+
+static const int msm8996pro_pwrcl_vadj[] = {
+	-15000, -15000, -15000, -15000, -15000, -15000, -15000, -15000,
+	-15000, -17000, -19000, -21000, -23000, -25000, -26000, -27000,
+	-27000, -28000, -30000,
+};
+
+/* The top corner is above the TURBO fmax, at a speed bin specific rate */
+static const struct cpr3_cpu_vadj msm8996pro_pwrcl_bin_vadj[] = {
+	{ .bins = BIT(0), .level = 20, .oloop = 120000, .cloop = 110000 },
+	{ .bins = BIT(1), .level = 20, .oloop = 70000, .cloop = 60000 },
+};
+
+static const int msm8996pro_perfcl_vadj[] = {
+	-15000, -15000, -15000, -15000, -15000, -15000, -15000, -15000,
+	-15000, -15000, -17000, -19000, -21000, -23000, -25000, -25000,
+	-26000, -26000, -27000, -27000, -28000, -28000, -29000, -29000,
+	-30000, -30000, -30000,
+};
+
+static const struct cpr3_cpu_domain_desc msm8996pro_cpu_domains[] = {
+	/* Power cluster */
+	{
+		.thread = 0,
+		.pd_bypass_mask = 0x07,
+		.max_corners = { 20, 20, 19 },
+		.fmax_maps = msm8996pro_pwrcl_fmax_maps,
+		.num_fmax_maps = ARRAY_SIZE(msm8996pro_pwrcl_fmax_maps),
+		.vadj = msm8996pro_pwrcl_vadj,
+		.num_vadj = ARRAY_SIZE(msm8996pro_pwrcl_vadj),
+		.bin_vadj = msm8996pro_pwrcl_bin_vadj,
+		.num_bin_vadj = ARRAY_SIZE(msm8996pro_pwrcl_bin_vadj),
+		.oloop_fuse_adjust = msm8996pro_pwrcl_oloop_fuse_adjust,
+		.cloop_fuse_adjust = msm8996pro_pwrcl_cloop_fuse_adjust,
+		.oloop_min_diff = msm8996_cpu_oloop_min_diff,
+		.num_oloop_min_diff = ARRAY_SIZE(msm8996_cpu_oloop_min_diff),
+		.ldo_supply = "pwrcl-ldo",
+		.ldo_min_headroom_uV = 80000,
+		.cluster = 0,
+		.mem_acc_mask = GENMASK(1, 0),
+		.mem_acc_low = 2,
+	},
+	/* Performance cluster */
+	{
+		.thread = 1,
+		.pd_bypass_mask = 0xe0,
+		.max_corners = { 27, 25, 25 },
+		.fmax_maps = msm8996pro_perfcl_fmax_maps,
+		.num_fmax_maps = ARRAY_SIZE(msm8996pro_perfcl_fmax_maps),
+		.vadj = msm8996pro_perfcl_vadj,
+		.num_vadj = ARRAY_SIZE(msm8996pro_perfcl_vadj),
+		.oloop_fuse_adjust = msm8996pro_perfcl_oloop_fuse_adjust,
+		.cloop_fuse_adjust = msm8996pro_perfcl_cloop_fuse_adjust,
+		.oloop_min_diff = msm8996_cpu_oloop_min_diff,
+		.num_oloop_min_diff = ARRAY_SIZE(msm8996_cpu_oloop_min_diff),
+		.dynamic_floor_level = 1,
+		.ldo_supply = "perfcl-ldo",
+		.ldo_min_headroom_uV = 130000,
+		.cluster = 1,
+		.mem_acc_mask = GENMASK(3, 2),
+		.mem_acc_low = 2 << 2,
+	},
+	/* CPU bus fabric */
+	{
+		.thread = 0,
+		.pd_bypass_mask = 0x18,
+		.max_corners = { 19, 19, 19 },
+		.fmax_maps = msm8996pro_cbf_fmax_maps,
+		.num_fmax_maps = ARRAY_SIZE(msm8996pro_cbf_fmax_maps),
+		.oloop_fuse_adjust = msm8996pro_cbf_oloop_fuse_adjust,
+		.cloop_fuse_adjust = msm8996pro_cbf_cloop_fuse_adjust,
+		.voltage_offset = true,
+	},
+};
+
+static const u8 msm8996pro_voltage_offset_bits[][CPR3_CPU_MAX_OFFSET_SEGMENTS] = {
+	{ 3, 1 },
+	{ 2, 1, 1 },
+	{ 2, 2 },
+	{ 1, 3 },
+	{ 4 },
+};
+
+static const struct cpr3_cpu_desc msm8996pro_cpu_desc = {
+	.num_domains = ARRAY_SIZE(msm8996pro_cpu_domains),
+	.domains = msm8996pro_cpu_domains,
+	.num_speed_bins = 3,
+
+	.loop = {
+		.clock_rate = 19200000,
+		.sensor_time = 1000,
+		.loop_time = 5000000,
+		.up_down_delay = 3000,
+		.idle_clocks = 15,
+		.step_quot_min = 11,
+		.step_quot_max = 13,
+		.count_mode = CPR3_CPR_CTL_COUNT_MODE_ALL_AT_ONCE_MIN,
+		.count_repeat = 25,
+		.num_threads = ARRAY_SIZE(msm8996_cpu_threads),
+		.threads = msm8996_cpu_threads,
+	},
+	.clock_throttle = 0x20,
+
+	.init_voltage_step = 10000,
+	.init_voltage_width = 6,
+	.quot_offset_scale = 5,
+	.ref_uV = { 605000, 745000, 745000, 905000, 1140000 },
+	.ceiling_uV = { 670000, 670000, 745000, 905000, 1140000 },
+	.floor_uV = {
+		470000, 470000, 470000, 470000,
+		470000, 470000, 470000, 470000,
+	},
+	.range_uV = { 80000, 80000, 80000, 80000, 80000 },
+	.ro_scale = msm8996_cpu_ro_scale,
+
+	.vreg_step = 5000,
+	.apm_threshold_uV = 850000,
+	.mem_acc_threshold_uV = 700000,
+	.mem_acc_mask = GENMASK(4, 0),
+	.mem_acc_low = BIT(4) | (2 << 2) | 2,
+	.hw_recal = true,
+	.voltage_offset_bits = msm8996pro_voltage_offset_bits,
+	.voltage_offset_min_rev = 1,
+	.voltage_offset_step = 10000,
+	.voltage_offset_width = 4,
+	.ldo = {
+		.max_headroom_uV = 470000,
+		.min_uV = 545000,
+		.max_uV = 890000,
+	},
+};
+
 static const struct of_device_id cpr3_cpu_match_table[] = {
 	{ .compatible = "qcom,msm8996-cpr3-cpu", .data = &msm8996_cpu_desc },
+	{ .compatible = "qcom,msm8996pro-cpr3-cpu", .data = &msm8996pro_cpu_desc },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, cpr3_cpu_match_table);

-- 
2.47.3

