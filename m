Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF1C9606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 10:55:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GpTMVB20;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dAd6xD0t
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 50F3111331D;
	Fri, 11 Dec 2026 10:55:38 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DEFF211331D
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 10:55:27 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BB8p5kl1483855
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 10:55:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 YsoKsdQwAVhOUli/guxVoqTZNMTbze3GDzaOInu7S6U=; b=GpTMVB207i4PmMvF
 ZRaDc4Pll6KJ2Jo0MpTag5lxjqxyH6NpzzkqPXtp4pnFBmy7bBnfQNALDS0SeVsH
 S040mStVWSRmEfHTvgMkNFf642f0BxJDnF6+SQdDgnAuqvv4icYu/5sQXYCuL+5j
 Ant6EKw3rulXJNcK3eYDmWsH6Fh5BXe46cA2kzTqD12HC5Yi0V4oL/mynaE0TocP
 A1fI1KL4/BYSluJMnqv/aFtO6U/LwypY2Y5SANe7ycHcTC4WMvbekK6tQhFxYtef
 OdL0CYPJSHnr4A8jXbJ3jOnXNkXHaU1NkpV5B/71MEdSXW67v7N4mtGdk6GVV2Vz
 EQ4KTA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukgxw8-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 10:55:26 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b40e7f4fa2so1194381a91.2
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 02:55:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796986526; x=1797591326;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YsoKsdQwAVhOUli/guxVoqTZNMTbze3GDzaOInu7S6U=;
 b=dAd6xD0toexI8hB01PnWI1H++bBHYoq27oZFPNBLRIBPHniejOjvyMxikXZZySPTUs
 umM40ykgZEe6Re0j2yL/jhJsdVfHDlwuPMI9V6TiXqjisZnlLxywAElPXRcKLCiY2ZOK
 5SHbLz7rWbbV4+yI6whdLTftBQj9g+lswISg7CZk5pvZltDeJEPzgvGY4PmoSaQBBRwJ
 YrYHVKchd3VL16jbTtwzRxwUgswz2vZCVwj7z+ZcFPDcrwUuuUppI9T2SyOS/0uUkFGc
 CqR3icOmDKJ7jDDN4FPQMS1D0W9VKJEoisNekkvPu/N0LnHLkzqOFC/aN6XKp9snYVlz
 zTSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796986526; x=1797591326;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YsoKsdQwAVhOUli/guxVoqTZNMTbze3GDzaOInu7S6U=;
 b=YQjPDPaeL4gwORsAcErWt0+UZCGTB37TL3BqWGrhAy1PJO3zSEJDp967DE8cliHMnk
 V2gyVTSSBycKPOx/z8CVop0i7883ZMIiyWvHtoz9ZtU1pZHlCrD3UUlX6rGRHvAp++9j
 gO8CSwQpiR3D9vCGO1nz4xZXMZ0R0YIAHbzl91uMYq/d1z6Ycscfi4CETbjsUI5vpTO3
 ElV5APffXFI+9MrULeUby71OJXQts7DHrJxxUuZDKiONt07kBmBC1qod4IpOdnxw+18Z
 qpyBxzce0MNP19UgErFrkUkQOV3Gcgqyv3uUgOLSmm+Ec9iRvQ7KzGoFUFJHGP3xCDNN
 bftQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEQZ4hLwswfCHrdmQl3gyIbGHsAbsOWyVvJgL6exZPq1kC59TdGzgKBdvcWTGwZjBpOx03VgEstNIc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEN84ikPAoM4VLDTDl5lkgOllrPFr4tGUkDOpPs8tWTX/TWUcxZ
 Xhz9Ud/iwG9lU7LFKDT2Hd/DObvEANmRydBRne7QVvZd6LjGa9lmDgxoUpqfgwVVlUfrWRE9sQ1
 Qg2aq9hTuDgnxIAxdELpmLH6alCCEhT4KeQ2qfm+IRacoOyH9MOCzRUYNGDOMe+sZ2f9mo9U=
X-Gm-Gg: AZFdTZeGKLwzPVNaHkfbREMGk2nmg4WJuRvdn8G4KV85gN6FLEsMjqPLkBShPQkjono
 mx1K6ad+nHNQKVVV9Xhe+zv8qxXMGys8LAYiwbTUW7r/4mPwSmg8E3L1gqY/e1AEr2wxMOLYATa
 EZYWyoCorPQxpD4xHkKBG9EwkqnpkJeZPgIXsqcNkbn2WuBGk9vU9hnvQv4vv4r8wK4JsJYzoLo
 N9PQvb92QBEwJgwTEOWqXOPwaWWxgMgCr1eJZaf1J8y1C9BxfVqmDF/BS8KgvNxR2brHpirfiP2
 RbYl8gR96MP9Kf/7x9vu2eudtuBup2RKL6BpfcMWrQZ5BvYFfz63EwNq0tiyhYWe8MxJrM68mFH
 ygKGSc27coiRGaCaHY6vWBmqPM3A2WdWUrQRwqVektlt3/UPOzpORrUxpVVX8AY0wY1tWxNDBrN
 0=
X-Received: by 2002:a17:90b:2dc5:b0:3b5:e070:1c7a with SMTP id
 98e67ed59e1d1-3b8ba8282damr1979546a91.46.1796986525670; 
 Fri, 11 Dec 2026 02:55:25 -0800 (PST)
X-Received: by 2002:a17:90b:2dc5:b0:3b5:e070:1c7a with SMTP id
 98e67ed59e1d1-3b8ba8282damr1979526a91.46.1796986525155; 
 Fri, 11 Dec 2026 02:55:25 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf4d8c3csm3079962a91.10.2026.12.11.02.55.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 02:55:24 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:23:54 +0530
Subject: [PATCH v5 10/10] phy: qcom: edp: Add Nord DP PHY support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-nord-drv-dt-v5-10-e33a86730caa@oss.qualcomm.com>
References: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
In-Reply-To: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796986433; l=12384;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=fxGO+v87ssTaP67E09+i/YGJflo5SGNpVG3ud0Nj/PA=;
 b=lk4rgJvy/g4vHOrXbi3HRDTx/nYj7tOnDymym8ZG+lHD2Zrcxvy2FEm0aKjZF25E/9OBO5R1H
 2lKeqE+17ezDooZLkCYnC1/M6hZH4+kotRRz37zHI+TCY9zJhNw2hnI
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-GUID: hC__9WOivGDd1HOK0DYKosqohFc3gKSB
X-Proofpoint-ORIG-GUID: hC__9WOivGDd1HOK0DYKosqohFc3gKSB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfXz0f6G3CkrWbJ
 nupzhXIfUz0h8uteNvGIy47i1TeFHQWoROXkyV0btmN7DBYIR2BFHnYcxZ8sRuT9PK9GeGUAYbZ
 f1GyETsGIRXDN/+sPYcJTO5cl+S8+yx6GIxiNAPtvloJsMLDA5MiNeSQdughsBfo7GdlPgIKRV/
 UeJ3GFugJYvZ0rxG/WqfHHqdbFoaIce/or6opGqR3/3deM5hjvPkiVubo5gfFEL8KXy9nCy3po6
 7YMvwt31hYpKl3uhRhT6dOi2IDu4OHhd4IjfyFjE1ryySrkJHUhBVBAesmHoFGJG2ND07dD6bel
 4AKpr9hfvNMHcLbPQk4vibo0S+psIyY4GQ7rd9hjA2Sx9B87uL9jQZIw+1pKFHsvyFFKlBvfNqQ
 10dnh/Ro8O60XCUR7gJlPc5RsB03K9Y0CuXQ9uf0VTmuX5YP8RJjNDVJU9jxxunl41TbctHlPgO
 hwkCnKLHspWOdwOEBcw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX0s9K8zKVGwdI
 DfdBfS3U8tBR1iOlakaO8Sbikppcke67gYhIHFaMjDBSCwF6IJbG/RvWx0Tyxh4CWVqIHrKVFeN
 BI7U53WWFs49qSTArESsvngiPUTIVZo=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1bd69e cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=tLQfL87xQJ0Zpv4pFQUA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043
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

Make com_ldo_config optional in the ver_ops dispatch so Nord (which does
not need LDO programming) can leave it NULL without breaking the common
power-on and set-voltages paths.

[BK: integrated Nord-specific DCC handling and link-rate-specific
AUX_CFG2/TX band values]

Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-edp.c | 316 +++++++++++++++++++++++++++++++++++-
 1 file changed, 310 insertions(+), 6 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-edp.c b/drivers/phy/qualcomm/phy-qcom-edp.c
index d13743e2618e..b9549644fa3d 100644
--- a/drivers/phy/qualcomm/phy-qcom-edp.c
+++ b/drivers/phy/qualcomm/phy-qcom-edp.c
@@ -385,9 +385,11 @@ static int qcom_edp_set_voltages(struct qcom_edp *edp, const struct phy_configur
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
@@ -1131,6 +1133,305 @@ static struct qcom_edp_phy_cfg glymur_phy_cfg = {
 	.tx2_tx3_lane_ctl = DP_PHY_TX2_TX3_LANE_CTL,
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
+	u32 tx_band;
+
+	if (edp->dp_opts.link_rate == 8100) {
+		aux_cfg2 = 0xa0;
+		tx_band = 0x07;
+	} else {
+		aux_cfg2 = 0xa4;
+		tx_band = 0x05;
+	}
+
+	writel(aux_cfg2, edp->edp + DP_PHY_AUX_CFG(2));
+	writel(0x06, edp->tx0 + TXn_RES_CODE_LANE_OFFSET_TX0);
+	writel(0x06, edp->tx0 + TXn_RES_CODE_LANE_OFFSET_TX1);
+	writel(0x06, edp->tx1 + TXn_RES_CODE_LANE_OFFSET_TX0);
+	writel(0x06, edp->tx1 + TXn_RES_CODE_LANE_OFFSET_TX1);
+	writel(0x06, edp->tx0 + TXn_TX_EMP_POST1_LVL);
+	writel(0x06, edp->tx1 + TXn_TX_EMP_POST1_LVL);
+	writel(tx_band, edp->tx0 + TXn_TX_BAND_NORD);
+	writel(tx_band, edp->tx1 + TXn_TX_BAND_NORD);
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
+};
+
+
 static int qcom_edp_phy_power_on(struct phy *phy)
 {
 	const struct qcom_edp *edp = phy_get_drvdata(phy);
@@ -1144,9 +1445,11 @@ static int qcom_edp_phy_power_on(struct phy *phy)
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
@@ -1529,6 +1832,7 @@ static const struct of_device_id qcom_edp_phy_match_table[] = {
 	{ .compatible = "qcom,sc8280xp-dp-phy", .data = &sc8280xp_dp_phy_cfg, },
 	{ .compatible = "qcom,sc8280xp-edp-phy", .data = &sc8280xp_edp_phy_cfg, },
 	{ .compatible = "qcom,x1e80100-dp-phy", .data = &x1e80100_phy_cfg, },
+	{ .compatible = "qcom,nord-dp-phy", .data = &nord_edp_phy_cfg, },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, qcom_edp_phy_match_table);

-- 
2.34.1

