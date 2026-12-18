Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC76D606A685
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:10:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m0GdPP08;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D2PZS9Z/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 13EDF1136AE;
	Fri, 18 Dec 2026 13:10:26 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F3EC11136B2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:10:14 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BICxC6L3972332
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:10:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 1xhKXGKT5NJnKkIMzLChW/fXlX/O+TUmyoR2FiAtLlU=; b=m0GdPP08bEZk35Ym
 PGdVFf48OlEqFJjMnqGQ5MkNsRMsBev8Z8pR7XUeNe3ePCgPoF7Of+LOZCTvWUWB
 UL3RNtK38pra5w/I2hpjZsQ/WpUM9cn7HAYB9MfgOgCY/GLVyyo885mMVzgQcqqS
 m8FwO+KlD/+2pJaMejHURFc2E38inW142aK5pZlrXd0j3GT4kmZbYL4N/NRilkq4
 6BmRkdsEP9m5quf70eNBT4imSrBETgqyQMQaOCuBZSYOUGSagURTg/aK/2R03Hmm
 hkiGcoBXTYUAJO+vDAE54upvZB8ySpi69yy/DXqhCWZT3JzspEUtdaxprlascw+g
 qi37TQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn5ang1gj-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:10:13 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b5361fb600so1899646a91.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 05:10:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797599413; x=1798204213;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1xhKXGKT5NJnKkIMzLChW/fXlX/O+TUmyoR2FiAtLlU=;
 b=D2PZS9Z/sMEkAuIFUUvA+mMyUhUntt5FDcP2gezvgUVMd7SuARnOHW8qMZ9E8I/ce8
 fUqxko7gUVIRhKRD6SDiXszkHIA3IjHR/H5kkPUwxmnjYQvohVOINB1QOjNIw+JvB6sc
 O2PCQF6Ou+RfWiCBn9OctpdVej0kp9kntUUk0Ni/bCmYsjKEJtzjRBjzbG02r9ACqyd0
 VOsG4YpTVOdrxAnEWHjpYdNIpq83+l9vbfLZfbbCbtd/8+7P1VCE3O/FUhdlS3Lbn5mV
 AcG+VowMWtNVN/XzelB43kJ5ue3vlwqHAW1BHfI8EmsH7bY8zHkaty9EXt0J8lNpk8Sv
 CxwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797599413; x=1798204213;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1xhKXGKT5NJnKkIMzLChW/fXlX/O+TUmyoR2FiAtLlU=;
 b=zeqaXj0pl7mU5ai2jaYTCb2xWHv0/of1dPX1pcGCUFODdAfTlJnriQ6GZ0OY+GgDli
 mzao8sOEwQj6NKCnx+eZlVAMvZPxHQGoQAHw/ZnBaTEwvAPgLwnKmUR3uVrn66A/S6Ju
 uNt0/ih7ewErWkXP/11Qi8gSFJ/h8VxaogsntvAVlHzx4tPf7fjjUVdqVk7aObhsbPK2
 Mz3Ol7sNp+B0po6pkENLWtJ7KOiG8DDAh3WoqGY5WvegDnL4lR5r5fTJ5BQI5hNiJ2CG
 YO52gPHiK/wog9dkXS88CbtkT1yIO5L52Mo9BlWpJVY0EgwF93xbamQKmM7g1zxKPg6L
 Q+Pw==
X-Forwarded-Encrypted: i=1;
 AL+hErHKg25BwN7u/oKvMomoloLBF6EOFPfcYAlF0kQZgDD/lVZeJG60Jbkm9Pc4L13sk26I3tq6aBNosf0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFPlan0jTiV8LqZajyCy9Tk89XN3N1qMFJivueDcEUjDO+k8mmb
 UkUL1DyfEcrQjZPAUsTYY5bJMJD/iyA5//BZ7idsHDG4sy4X3bsxF2jjHj5fMGcBMzdSvn59phH
 E2umYoX9lSX/6bLlPDYGklxt+PSTH+JvWVpQW++NzAsh4RyutGadyKh5b1RY/yPHQvqMvD2k=
X-Gm-Gg: AZFdTZdutRS396IHE144gbb0FuHGlrDCGeCe59VSla2IAWLTICrMenFh/L5HU+tA23/
 Qip2Zk1hQQp6s74eDetOa5NNeDNy3wVOJXrIkKcUOEub9nPeGjrHDXXUA3BKY7br9dmWXW1+3ER
 kNxMb67NcHvZ0iefQ6MvQu+ejzmSAVnWSH/9SqGenM3g6PxB5FEkaDqmKYlmzyhAlIYy0fRfX5S
 GOerOQykfIbMXe9UNrH1jNz/mMypj54is1bSpQ/N83nUZv3ONpKx5+wJUOYQgbAZ1ihyPKl6jc/
 RHdAKr1LCCKz8Q66wHImJMw8w63X7bdPJESBCxhC835/mDcQTqu89BJZIQh/Fv+uoKwSarJgd7E
 mx79lUZTjtyNFKCbUSvO9ejUawiq9og+ym70CU1Ka1VHBvBnR28yPEzc35kGWH2RdICZD/1FO+J
 CP6SfpBZobVI0=
X-Received: by 2002:a17:90b:2685:b0:3b3:b36e:8c40 with SMTP id
 98e67ed59e1d1-3b9701f3965mr4026570a91.62.1797599412772; 
 Fri, 18 Dec 2026 05:10:12 -0800 (PST)
X-Received: by 2002:a17:90b:2685:b0:3b3:b36e:8c40 with SMTP id
 98e67ed59e1d1-3b9701f3965mr4026527a91.62.1797599412181; 
 Fri, 18 Dec 2026 05:10:12 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7970363csm11031645b3a.10.2026.12.18.05.10.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 05:10:11 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:38:41 +0530
Subject: [PATCH v7 10/10] phy: qcom: edp: Add Nord DP PHY support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-nord-drv-dt-v7-10-4c8863a69d98@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
In-Reply-To: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kuogee Hsieh <quic_khsieh@quicinc.com>,
 Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
 Mahadevan P <mahadevan.p@oss.qualcomm.com>,
 Nabige Aala <nabige.aala@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797599316; l=12635;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=RsM4aJmUTwQdNnoZi0FTuSyXmq10sZEQju/pVueZWNI=;
 b=CcDWmE5krhVwSY9oCGvg7wB0ycfHl827gGZ/y0UYKsoz62lQEkrnpi5CnDGpNLH78dXfsBNYW
 eTe8OQR0uXBBbYeHpI9/ndfjWeXiG41DuJ6OQz1uuubggxcomIazOxk
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=Q4JHcI2a c=1 sm=1 tr=0 ts=6b2530b5 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=k41dP1NkNmUoDQUGJc8A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX4x95se4LCPnH
 tmynRONIbSgWaXBlsUTJbttFxtNl04qBIx6STcL/dVeyOc7oF6uHUIQtA/o1T5xrNMHZ9x9hGVi
 Ne2Oah2+OoGSyCAC5htNypHyuXxwBpuSH2DA0YnPB+ADy8lQ4CAW0O4zOec8TZJDYcYUmg79Kko
 /DjaQYFYrLezrvtF7mhIo64uY9haFDPDv5D0v1WPW8/97mAvHDJDMhTkvMJv55GGSyT2iqQt9QJ
 a+Rt5JciTwDl3qqojzPMkkW1SOpuJDdXl1TXrlC5JYbn/DNvGKunk/iPrVwf7QKY3HT8i77+fWW
 jHcptOdUt3Hxu9c/KFOvSsx4JVtpcNGispbwcI+Dc/mPKb1l72DZ465De/Qv/J4Gt+mOC1ncjCc
 iqN9K6nBe6xEg/QVW2hODQDLBSKCgJPQcx+DlTxU9ISYZ2vKLlfwwRhl82UVHH6RS2VVGTOefYJ
 dlOcIKoC5pO+M75Mofw==
X-Proofpoint-ORIG-GUID: 7B4bRiE65DKvresHNksUkBD5Wke1NMv2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfXzAURS9Qj4BaN
 YJLS8j5yrQLipL4dh6TT38KRJ9W/0ytMjoRcyOsl/CEbtValKQ2mlUg5YvnjS1EQF47awiJEZ6P
 /szYdC2OQ7IPOS6ZWEz+8VahdecXQF8=
X-Proofpoint-GUID: 7B4bRiE65DKvresHNksUkBD5Wke1NMv2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 suspectscore=0
 priorityscore=1501 malwarescore=0 phishscore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180052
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

Add DP PHY support for the Qualcomm Nord SoC. Nord's QSERDES COM block
shares the same register layout as the v6 QSERDES COM, so reuse the
existing QSERDES_V6_COM_* definitions from phy-qcom-qmp-qserdes-com-v6.h
instead of introducing a Nord-specific header.

Add SSC and PLL programming using v6 COM register macros, relocated COM
status polling (DP_PHY_STATUS_NORD, QSERDES_V6_COM_C_READY_STATUS),
voltage-swing and pre-emphasis tables, TX resistor and TX band
configuration, AUX/VCO tables, and the qcom,nord-dp-phy compatible.

Set the TX band register offset to 0x0024 and select 0x07 for HBR3 or
0x05 for lower link rates through the per-SoC configuration. Let the
common power-on path program both TX blocks before VCO divider setup
and PHY resets, rather than writing TX band in the resistor callback.

Make com_ldo_config optional in the ver_ops dispatch so Nord (which does
not need LDO programming) can leave it NULL without breaking the common
power-on and set-voltages paths.

[BK: integrated Nord-specific DCC handling and link-rate-specific
AUX_CFG2/TX band values]
[QGenie CLI: assisted with moving Nord TX band setup to the common path]

Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-edp.c | 312 +++++++++++++++++++++++++++++++++++-
 1 file changed, 306 insertions(+), 6 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-edp.c b/drivers/phy/qualcomm/phy-qcom-edp.c
index dea435265bc5..b64d0259a52d 100644
--- a/drivers/phy/qualcomm/phy-qcom-edp.c
+++ b/drivers/phy/qualcomm/phy-qcom-edp.c
@@ -388,9 +388,11 @@ static int qcom_edp_set_voltages(struct qcom_edp *edp, const struct phy_configur
 	if (swing == 0xff || emph == 0xff)
 		return -EINVAL;
 
-	ret = edp->cfg->ver_ops->com_ldo_config(edp);
-	if (ret)
-		return ret;
+	if (edp->cfg->ver_ops->com_ldo_config) {
+		ret = edp->cfg->ver_ops->com_ldo_config(edp);
+		if (ret)
+			return ret;
+	}
 
 	if (edp->cfg->ver_ops->set_voltages)
 		return edp->cfg->ver_ops->set_voltages(edp, swing, emph);
@@ -1153,6 +1155,301 @@ static struct qcom_edp_phy_cfg glymur_phy_cfg = {
 	.tx_band_hbr3 = 0x04,
 };
 
+static const u8 nord_dp_pre_emp_hbr_rbr[4][4] = {
+	{ 0x00, 0x0e, 0x15, 0x1a },
+	{ 0x00, 0x0e, 0x15, 0xff },
+	{ 0x00, 0x0e, 0xff, 0xff },
+	{ 0x02, 0xff, 0xff, 0xff },
+};
+
+static const struct qcom_edp_swing_pre_emph_cfg nord_dp_swing_pre_emph_cfg = {
+	.swing_hbr_rbr		= &dp_swing_hbr_rbr,
+	.swing_hbr3_hbr2	= &dp_swing_hbr2_hbr3,
+	.pre_emphasis_hbr_rbr	= &nord_dp_pre_emp_hbr_rbr,
+	.pre_emphasis_hbr3_hbr2	= &dp_pre_emp_hbr2_hbr3,
+};
+
+/* Nord DP PHY register offsets */
+#define DP_PHY_TX2_TX3_LANE_CTL_NORD		0x00c0
+#define DP_PHY_STATUS_NORD			0x0110
+#define DP_PHY_TX_LN0_DRV_LVL_NORD		0x00e4
+#define DP_PHY_TX_LN1_DRV_LVL_NORD		0x00e8
+#define TXn_TX_BAND_NORD			0x0024
+#define TXn_DCC0_CTRL_NORD			0x00c8
+#define TXn_DCC1_CTRL_NORD			0x00d0
+#define TXn_DCC_DONE_NORD			0x00e0
+
+static int qcom_edp_com_configure_ssc_nord(const struct qcom_edp *edp)
+{
+	const struct phy_configure_opts_dp *dp_opts = &edp->dp_opts;
+	u32 step1;
+	u32 step2;
+
+	switch (dp_opts->link_rate) {
+	case 1620:
+		step1 = 0x83;
+		step2 = 0x02;
+		break;
+
+	case 2700:
+	case 5400:
+		step1 = 0x18;
+		step2 = 0x02;
+		break;
+
+	case 8100:
+		step1 = 0x5b;
+		step2 = 0x02;
+		break;
+
+	default:
+		return -EINVAL;
+	}
+
+	writel(0x01, edp->pll + QSERDES_V6_COM_SSC_EN_CENTER);
+	writel(0x00, edp->pll + QSERDES_V6_COM_SSC_ADJ_PER1);
+	writel(0x6b, edp->pll + QSERDES_V6_COM_SSC_PER1);
+	writel(0x02, edp->pll + QSERDES_V6_COM_SSC_PER2);
+	writel(step1, edp->pll + QSERDES_V6_COM_SSC_STEP_SIZE1_MODE0);
+	writel(step2, edp->pll + QSERDES_V6_COM_SSC_STEP_SIZE2_MODE0);
+
+	return 0;
+}
+
+static int qcom_edp_com_configure_pll_nord(const struct qcom_edp *edp)
+{
+	const struct phy_configure_opts_dp *dp_opts = &edp->dp_opts;
+	u32 div_frac_start2_mode0;
+	u32 div_frac_start3_mode0;
+	u32 dec_start_mode0;
+	u32 lock_cmp1_mode0;
+	u32 lock_cmp2_mode0;
+	u32 lock_cmp_en;
+	u32 hsclk_sel;
+	u32 code1_mode0;
+	u32 code2_mode0;
+	u32 core_clk_div_mode0 = 0x14;
+
+	switch (dp_opts->link_rate) {
+	case 1620:
+		hsclk_sel = 0x0c;
+		dec_start_mode0 = 0x54;
+		div_frac_start2_mode0 = 0x00;
+		div_frac_start3_mode0 = 0x06;
+		lock_cmp1_mode0 = 0x37;
+		lock_cmp2_mode0 = 0x04;
+		lock_cmp_en = 0x04;
+		code1_mode0 = 0x8d;
+		code2_mode0 = 0x27;
+		break;
+
+	case 2700:
+		hsclk_sel = 0x04;
+		dec_start_mode0 = 0x46;
+		div_frac_start2_mode0 = 0x00;
+		div_frac_start3_mode0 = 0x05;
+		lock_cmp1_mode0 = 0x07;
+		lock_cmp2_mode0 = 0x07;
+		lock_cmp_en = 0x08;
+		code1_mode0 = 0xf6;
+		code2_mode0 = 0x20;
+		break;
+
+	case 5400:
+		hsclk_sel = 0x01;
+		dec_start_mode0 = 0x46;
+		div_frac_start2_mode0 = 0x00;
+		div_frac_start3_mode0 = 0x05;
+		lock_cmp1_mode0 = 0x0f;
+		lock_cmp2_mode0 = 0x0e;
+		lock_cmp_en = 0x08;
+		code1_mode0 = 0xf6;
+		code2_mode0 = 0x20;
+		break;
+
+	case 8100:
+		hsclk_sel = 0x03;
+		dec_start_mode0 = 0x4f;
+		div_frac_start2_mode0 = 0xa0;
+		div_frac_start3_mode0 = 0x01;
+		lock_cmp1_mode0 = 0x17;
+		lock_cmp2_mode0 = 0x15;
+		lock_cmp_en = 0x08;
+		code1_mode0 = 0x14;
+		code2_mode0 = 0x25;
+		core_clk_div_mode0 = 0x0a;
+		break;
+
+	default:
+		return -EINVAL;
+	}
+
+	writel(0x01, edp->pll + QSERDES_V6_COM_SVS_MODE_CLK_SEL);
+	writel(0x0b, edp->pll + QSERDES_V6_COM_SYSCLK_EN_SEL);
+	writel(0x02, edp->pll + QSERDES_V6_COM_SYS_CLK_CTRL);
+	writel(0x0c, edp->pll + QSERDES_V6_COM_CLK_ENABLE1);
+	writel(0x06, edp->pll + QSERDES_V6_COM_SYSCLK_BUF_ENABLE);
+	writel(0x30, edp->pll + QSERDES_V6_COM_CLK_SELECT);
+	writel(hsclk_sel, edp->pll + QSERDES_V6_COM_HSCLK_SEL_1);
+	writel(0x07, edp->pll + QSERDES_V6_COM_PLL_IVCO);
+	writel(lock_cmp_en, edp->pll + QSERDES_V6_COM_LOCK_CMP_EN);
+	writel(0x36, edp->pll + QSERDES_V6_COM_PLL_CCTRL_MODE0);
+	writel(0x16, edp->pll + QSERDES_V6_COM_PLL_RCTRL_MODE0);
+	writel(0x06, edp->pll + QSERDES_V6_COM_CP_CTRL_MODE0);
+	writel(dec_start_mode0, edp->pll + QSERDES_V6_COM_DEC_START_MODE0);
+	writel(0x00, edp->pll + QSERDES_V6_COM_DIV_FRAC_START1_MODE0);
+	writel(div_frac_start2_mode0, edp->pll + QSERDES_V6_COM_DIV_FRAC_START2_MODE0);
+	writel(div_frac_start3_mode0, edp->pll + QSERDES_V6_COM_DIV_FRAC_START3_MODE0);
+	writel(0x12, edp->pll + QSERDES_V6_COM_CMN_CONFIG_1);
+	writel(0x3f, edp->pll + QSERDES_V6_COM_INTEGLOOP_GAIN0_MODE0);
+	writel(0x00, edp->pll + QSERDES_V6_COM_INTEGLOOP_GAIN1_MODE0);
+	writel(0x00, edp->pll + QSERDES_V6_COM_VCO_TUNE_MAP);
+	writel(lock_cmp1_mode0, edp->pll + QSERDES_V6_COM_LOCK_CMP1_MODE0);
+	writel(lock_cmp2_mode0, edp->pll + QSERDES_V6_COM_LOCK_CMP2_MODE0);
+	writel(0x0a, edp->pll + QSERDES_V6_COM_BG_TIMER);
+	writel(core_clk_div_mode0, edp->pll + QSERDES_V6_COM_PLL_CORE_CLK_DIV_MODE0);
+	writel(0x00, edp->pll + QSERDES_V6_COM_VCO_TUNE_CTRL);
+	writel(0x1f, edp->pll + QSERDES_V6_COM_PLL_BIAS_EN_CLK_BUFLR_EN);
+	writel(0x0f, edp->pll + QSERDES_V6_COM_CORE_CLK_EN);
+	writel(0xa0, edp->pll + QSERDES_V6_COM_VCO_TUNE1_MODE0);
+	writel(0x01, edp->pll + QSERDES_V6_COM_VCO_TUNE2_MODE0);
+	writel(code1_mode0, edp->pll + QSERDES_V6_COM_BIN_VCOCAL_CMP_CODE1_MODE0);
+	writel(code2_mode0, edp->pll + QSERDES_V6_COM_BIN_VCOCAL_CMP_CODE2_MODE0);
+
+	return 0;
+}
+
+static const u8 edp_phy_aux_cfg_nord[DP_AUX_CFG_SIZE] = {
+	0x00, 0x13, 0xa4, 0x00, 0x0a, 0x26, 0x0a, 0x03, 0x37, 0x03, 0x02, 0x02, 0x04,
+};
+
+static int qcom_edp_tx_res_config_nord(const struct qcom_edp *edp)
+{
+	u32 aux_cfg2;
+
+	if (edp->dp_opts.link_rate == 8100)
+		aux_cfg2 = 0xa0;
+	else
+		aux_cfg2 = 0xa4;
+
+	writel(aux_cfg2, edp->edp + DP_PHY_AUX_CFG(2));
+	writel(0x06, edp->tx0 + TXn_RES_CODE_LANE_OFFSET_TX0);
+	writel(0x06, edp->tx0 + TXn_RES_CODE_LANE_OFFSET_TX1);
+	writel(0x06, edp->tx1 + TXn_RES_CODE_LANE_OFFSET_TX0);
+	writel(0x06, edp->tx1 + TXn_RES_CODE_LANE_OFFSET_TX1);
+	writel(0x06, edp->tx0 + TXn_TX_EMP_POST1_LVL);
+	writel(0x06, edp->tx1 + TXn_TX_EMP_POST1_LVL);
+	writel(0x12, edp->edp + DP_PHY_TX_LN0_DRV_LVL_NORD);
+	writel(0x12, edp->edp + DP_PHY_TX_LN1_DRV_LVL_NORD);
+
+	return 0;
+}
+
+static void qcom_edp_dcc_disable_nord(const struct qcom_edp *edp)
+{
+	writel(0x06, edp->tx0 + TXn_DCC0_CTRL_NORD);
+	writel(0x06, edp->tx0 + TXn_DCC1_CTRL_NORD);
+	writel(0x06, edp->tx1 + TXn_DCC0_CTRL_NORD);
+	writel(0x06, edp->tx1 + TXn_DCC1_CTRL_NORD);
+}
+
+static int qcom_edp_dcc_calibrate_nord(const struct qcom_edp *edp)
+{
+	u32 tx0_done = 0;
+	u32 tx1_done = 0;
+	u32 tx0_mask;
+	u32 tx1_mask;
+	int ret = 0;
+
+	if (edp->dp_opts.lanes == 1) {
+		tx0_mask = BIT(0);
+		tx1_mask = 0;
+	} else {
+		tx0_mask = 0x03;
+		tx1_mask = 0x03;
+	}
+
+	writel(tx0_mask & BIT(0) ? 0x07 : 0x06, edp->tx0 + TXn_DCC0_CTRL_NORD);
+	writel(tx0_mask & BIT(1) ? 0x07 : 0x06, edp->tx0 + TXn_DCC1_CTRL_NORD);
+	writel(tx1_mask & BIT(0) ? 0x07 : 0x06, edp->tx1 + TXn_DCC0_CTRL_NORD);
+	writel(tx1_mask & BIT(1) ? 0x07 : 0x06, edp->tx1 + TXn_DCC1_CTRL_NORD);
+
+	usleep_range(200, 250);
+
+	if (tx0_mask) {
+		ret = readl_poll_timeout(edp->tx0 + TXn_DCC_DONE_NORD, tx0_done,
+					 (tx0_done & tx0_mask) == tx0_mask,
+					 50, 10000);
+		if (ret)
+			goto out_disable;
+	}
+
+	if (tx1_mask) {
+		ret = readl_poll_timeout(edp->tx1 + TXn_DCC_DONE_NORD, tx1_done,
+					 (tx1_done & tx1_mask) == tx1_mask,
+					 50, 10000);
+	}
+
+out_disable:
+	qcom_edp_dcc_disable_nord(edp);
+
+	return ret;
+}
+
+static int qcom_edp_phy_power_on_nord(const struct qcom_edp *edp)
+{
+	u32 val;
+
+	writel(DP_PHY_PD_CTL_PWRDN | DP_PHY_PD_CTL_AUX_PWRDN |
+	       DP_PHY_PD_CTL_LANE_0_1_PWRDN | DP_PHY_PD_CTL_LANE_2_3_PWRDN |
+	       DP_PHY_PD_CTL_PLL_PWRDN | DP_PHY_PD_CTL_DP_CLAMP_EN,
+	       edp->edp + DP_PHY_PD_CTL);
+	writel(0xfc, edp->edp + DP_PHY_MODE);
+
+	qcom_edp_dcc_disable_nord(edp);
+
+	return readl_poll_timeout(edp->pll + QSERDES_V6_COM_CMN_STATUS,
+				  val, val & BIT(7), 5, 200);
+}
+
+static int qcom_edp_set_voltages_nord(struct qcom_edp *edp, u8 swing, u8 emph)
+{
+	writel(swing, edp->edp + DP_PHY_TX_LN0_DRV_LVL_NORD);
+	writel(emph, edp->tx0 + TXn_TX_EMP_POST1_LVL);
+
+	writel(swing, edp->edp + DP_PHY_TX_LN1_DRV_LVL_NORD);
+	writel(emph, edp->tx1 + TXn_TX_EMP_POST1_LVL);
+
+	return 0;
+}
+
+static const struct phy_ver_ops qcom_edp_phy_ops_nord = {
+	.com_power_on		= qcom_edp_phy_power_on_nord,
+	.com_resetsm_cntrl	= qcom_edp_phy_com_resetsm_cntrl_v6,
+	.com_bias_en_clkbuflr	= qcom_edp_com_bias_en_clkbuflr_v6,
+	.com_clk_fwd_cfg	= qcom_edp_com_clk_fwd_cfg_v4,
+	.com_configure_pll	= qcom_edp_com_configure_pll_nord,
+	.com_configure_ssc	= qcom_edp_com_configure_ssc_nord,
+	.tx_res_config		= qcom_edp_tx_res_config_nord,
+	.set_voltages		= qcom_edp_set_voltages_nord,
+	.dcc_calibrate		= qcom_edp_dcc_calibrate_nord,
+};
+
+static const struct qcom_edp_phy_cfg nord_edp_phy_cfg = {
+	.is_edp			= false,
+	.aux_cfg		= edp_phy_aux_cfg_nord,
+	.vco_div_cfg		= edp_phy_vco_div_cfg_v8,
+	.dp_swing_pre_emph_cfg	= &nord_dp_swing_pre_emph_cfg,
+	.edp_swing_pre_emph_cfg	= &edp_phy_swing_pre_emph_cfg,
+	.ver_ops		= &qcom_edp_phy_ops_nord,
+	.phy_status_reg		= DP_PHY_STATUS_NORD,
+	.bias1_en_2lane		= 0x03,
+	.tx2_tx3_lane_ctl	= DP_PHY_TX2_TX3_LANE_CTL_NORD,
+	.tx_band_reg		= TXn_TX_BAND_NORD,
+	.tx_band		= 0x05,
+	.tx_band_hbr3		= 0x07,
+};
+
 static int qcom_edp_phy_power_on(struct phy *phy)
 {
 	const struct qcom_edp *edp = phy_get_drvdata(phy);
@@ -1167,9 +1464,11 @@ static int qcom_edp_phy_power_on(struct phy *phy)
 	if (ret)
 		return ret;
 
-	ret = edp->cfg->ver_ops->com_ldo_config(edp);
-	if (ret)
-		return ret;
+	if (edp->cfg->ver_ops->com_ldo_config) {
+		ret = edp->cfg->ver_ops->com_ldo_config(edp);
+		if (ret)
+			return ret;
+	}
 
 	writel(0x00, edp->tx0 + TXn_LANE_MODE_1);
 	writel(0x00, edp->tx1 + TXn_LANE_MODE_1);
@@ -1557,6 +1856,7 @@ static const struct of_device_id qcom_edp_phy_match_table[] = {
 	{ .compatible = "qcom,sc8280xp-dp-phy", .data = &sc8280xp_dp_phy_cfg, },
 	{ .compatible = "qcom,sc8280xp-edp-phy", .data = &sc8280xp_edp_phy_cfg, },
 	{ .compatible = "qcom,x1e80100-dp-phy", .data = &x1e80100_phy_cfg, },
+	{ .compatible = "qcom,nord-dp-phy", .data = &nord_edp_phy_cfg, },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, qcom_edp_phy_match_table);

-- 
2.34.1

