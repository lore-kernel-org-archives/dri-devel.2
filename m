Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD94660A2609
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:33:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K2PvLYwi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Psf6WMVz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 44BCB10FEE7;
	Tue, 15 Dec 2026 13:33:05 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 52CBF10FEF8
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:32:53 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFD1Ul2065268
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:32:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 BYD1sPj8RTejayMiuCnwpAZuMESbuiRTQGXMMyWsBuc=; b=K2PvLYwit6sZsqVu
 iDY4mZ28JXiWG6h8VV9loC37GqU0+fEWXJc6G8xH+WZoGII47gJsEsVTBx4aKEgc
 Zu7sUS6GfB6dmYlqOPjKoFIRL68HqrV7ktQJa6g1cUS2hsZ0pn8NwatP4HT2GwVd
 gzOVAh4d9+Pr3D5C9i0VUc6fjLYNisjPjih/KKEFH69MhlzEfON+aErUatzKL5Wz
 Yv80dK81gZn43NPRg45AqyBQV/6p2unCBpUzNTyVT4zY80uNSi7QETJLsJA8Q6dN
 AAPfFFjYf9iNsMqJCOPfdMPNFFzpimfdfo4PGQZ9tQvHGxPaBbCdgGI0eDidkbJg
 kNYJFA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd52gyt-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:32:52 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b7f8421792so585088a91.2
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 05:32:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797341571; x=1797946371;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BYD1sPj8RTejayMiuCnwpAZuMESbuiRTQGXMMyWsBuc=;
 b=Psf6WMVzUbs0lw+TlX1WXeA6IvPEo2OHu3Uvyy09CxGUllQ2Yc1dM4NLBAh/ahfroy
 QLLkueeXX1Ojy6XB81EQyJ7RlJetynJ8HUmTUAm016lBXJb26Cvd7W2VvQhToEZrXAz2
 lcXx6i0HaEa0XOpDY2nKc37/0d4wMFPreeeDbUbE/0PN5wLePHz8xxcleSLjytgNAjaY
 lC5AITOXOTA5V7X9SEB04pn1ieKc/s6o3Fg3RaSAPTbQrvJEgSkoYKGJJjRTrzZQ+L5O
 c96adLe6iWxCrFgTvfxgJ9EmZkBmKmWDPVDcIKCPPLkxo2t15MVvdlnFkLn9C558xNr/
 zrYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797341571; x=1797946371;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=BYD1sPj8RTejayMiuCnwpAZuMESbuiRTQGXMMyWsBuc=;
 b=TtHhZMbs1O9ZCJSg4savMY7Yc2+d3gUUH9r+R2oPEaEXcmzJ2Xa8ftIvwR9QEyBWAC
 jxHkW3jILjjwm6r1MLumdU63wiWJioYP/RIxLr4FMYAsGVF/MTxLPzpGcZl3xg3Ujkze
 2530AfMARmVFU0loVQkUM625tSyyi0KpJ1BpAn0LseQRba+dZ4pjcVL5I7l/sOU7+CWG
 NtEBXInwdrI4UwKkvnS4HpsrJTTPneSfsiYnFQPIk9BClK8rQUTwb4wbkiRhKer4TL4u
 HT7kojxu9JPLIswBhbzg/Uy3uNewovnia+ct2Lx0fMcvFWAqLfYsIFDjsl7cPdycMWsH
 zk9A==
X-Forwarded-Encrypted: i=1;
 AL+hErEe5BdfS7PB3cV+GgMxq/vNq7QnweuDJAjr8gc5Lylhf8aStu+K8dxi3aFPXVJUY69ns121Led0d5I=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFfZOWJnPj2zHzBLqJKFAmAmmZ9PUCLOSqAr0ee1AS0F8Mrosue
 s/TxoA3cNSpsQKU7dIdienGp3ADnYJyeMrTskLDT+2xKRXDTqB2tFneUc/C7/HfBAPCXjPwcJpa
 i7lx+stf95eiLFtEYT53Y4t3eF7j+URv4MNEHlRxoX/TI6/sh6QharpZbmMk/ZPxNZqVtFjk=
X-Gm-Gg: AZFdTZepIW0m3TUKgnp/Z5FJKPLU5XEZugdD1O7F27fPg2myOiQxJYKLi9BPNEj5oWR
 ZostxdAY3GD5Yl6Lq4zokTa+P2StP2vve5opSFIW3DfEcEQxaMBGXxWSjAuAnIZBkzq2YOebyP0
 62epMo2lOrYrPZQly8+02blOAjL+zZeW/8mMk5V5URmrd1ToZRlIZiCIIONFOyfYD72OAhhoJyU
 0YBSqf0EH1FkbRSVFhsU1V7MupAOj1PvvqQbVCZlhQi+u8J4iIeV4D13f8ZKmm3CbPR4tuQ07TC
 dFYSMhM1TuLM/xC2u79oPjVmRMMW+fJL2EWuH2NKQ4xcM0YxEXFHhaoK1a5vYVmc1xZzDj8WMYM
 WoFSqxniHZ32D6m2wORi1hVzw6HCB7l/YpYyvfDMh9Q4Km7eqSfmhRWUslxlPI0nuYYwEdmM6HA
 ==
X-Received: by 2002:a17:90b:1642:b0:3b8:23d1:bb48 with SMTP id
 98e67ed59e1d1-3b8ea0309b0mr7870523a91.49.1797341571047; 
 Tue, 15 Dec 2026 05:32:51 -0800 (PST)
X-Received: by 2002:a17:90b:1642:b0:3b8:23d1:bb48 with SMTP id
 98e67ed59e1d1-3b8ea0309b0mr7870469a91.49.1797341570409; 
 Tue, 15 Dec 2026 05:32:50 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.32.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 05:32:50 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:27 +0530
Subject: [PATCH v2 02/17] clk: qcom: Add Hawi GXCLKCTL support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-hawi-gpu-v2-2-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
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
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Taniya Das <taniya.das@oss.qualcomm.com>,
 Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
 Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=3119;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=oqrXMqq67fDjSu+McYk0M6aJ8XIblv70b9D/lLFy7CE=;
 b=up7InuyRdj5rMyBoEnjGuQzY61iVtrz7xvZGNhY1j1GzLfHAOrXAhO3gX+Tuvs+a9SLIQaHTV
 eLcIy7hKK5qAHDBs3Mlaf92VFx0mWrUw8+3a/ysH4eopbQW/ewwqD6R
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b214184 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=Z_f-BxDyRiPexvfdoBoA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX/4Q+316AsXAO
 6kYhGOtVzbdYv/Yn73CUpvKofRnibpz9MZeHYs+k78MQtyRCDI7spOBilHhyXqe2SA6AzHkxTQX
 wdNKmfMqURbPbRHbvEHaOR2bPwyrgoh1FoFq9BlCgbnpFH6qYDDVBge/4v0lBZvOHmfQ+Yl/vC2
 zKT2BEA3U37Y9gqy58XRFH4BuqQjblajp4MF/Rs3fLvOUEryiE9epc6oXqSoytIUQeIgAimzACI
 wbxcLZRiVQc92Mwm0XLqsD2DGmQbKPlro9BKqgtFwUBY7UifieUv82FvUeBCIomskyeFmfehHVj
 zO2/SnEYqBTMmbNgisj9EvGPp9YW52NmRoLxBJIP/FiUCuqlgiVx8meE+O0RZIaq0uIE2SLauYq
 jQ9AKzJvTbs9lTNqrt5p8Nsl/a2lZQNOiJyR7ZEoEq/Ws5WdM81pjlLHLCq1pP16p8sgzQCEV1v
 lWuhES0uN21Y/fjii3g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX6NpjRh22pkLX
 NbElF4RvAc6kUnDMr3vWQR+lTdAfCoMtxB/XuvTgptXcRyU8tAdC3bI/7SpHWJcq3gOzEksBqt1
 CtZmk9vkAaKRpYHJCWxLRzWIYt1sUSQ=
X-Proofpoint-ORIG-GUID: _b0vB9EFNThSLSxFCT6j8Ef09vQIpuk8
X-Proofpoint-GUID: _b0vB9EFNThSLSxFCT6j8Ef09vQIpuk8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150053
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

From: Taniya Das <taniya.das@oss.qualcomm.com>

Hawi GXCLKCTL has an additional GX Malu power domain at a different
register offset from the Kaanapali controller. Select the Hawi-specific
descriptor for its compatible and register both of its power domains so
consumers can control GX and GX Malu independently.

Fixes: 96352d319e81 ("clk: qcom: Add support for Hawi GPUCC")
Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 drivers/clk/qcom/gxclkctl-kaanapali.c | 47 +++++++++++++++++++++++++++++++----
 1 file changed, 42 insertions(+), 5 deletions(-)

diff --git a/drivers/clk/qcom/gxclkctl-kaanapali.c b/drivers/clk/qcom/gxclkctl-kaanapali.c
index 8b71dc66ebbd..5a66d2161ea6 100644
--- a/drivers/clk/qcom/gxclkctl-kaanapali.c
+++ b/drivers/clk/qcom/gxclkctl-kaanapali.c
@@ -44,6 +44,33 @@ static const struct regmap_config gx_clkctl_regmap_config = {
 	.fast_io = true,
 };
 
+static struct gdsc gx_clkctl_gx_malu_gdsc = {
+	.gdscr = 0x4238,
+	.en_rest_wait_val = 0x2,
+	.en_few_wait_val = 0x2,
+	.clk_dis_wait_val = 0xf,
+	.pd = {
+		.name = "gx_clkctl_gx_malu_gdsc",
+		.power_on = gdsc_gx_do_nothing_enable,
+		.power_off = gdsc_gx_disable,
+	},
+	.pwrsts = PWRSTS_OFF_ON,
+	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
+};
+
+static struct gdsc *gx_hawi_clkctl_gdscs[] = {
+	[GX_CLKCTL_GX_GDSC] = &gx_clkctl_gx_gdsc,
+	[GX_CLKCTL_GX_MALU_GDSC] = &gx_clkctl_gx_malu_gdsc,
+};
+
+static const struct regmap_config gx_hawi_clkctl_regmap_config = {
+	.reg_bits = 32,
+	.reg_stride = 4,
+	.val_bits = 32,
+	.max_register = 0x4258,
+	.fast_io = true,
+};
+
 static const struct qcom_cc_desc gx_clkctl_kaanapali_desc = {
 	.config = &gx_clkctl_regmap_config,
 	.gdscs = gx_clkctl_gdscs,
@@ -51,20 +78,30 @@ static const struct qcom_cc_desc gx_clkctl_kaanapali_desc = {
 	.use_rpm = true,
 };
 
+static const struct qcom_cc_desc gx_clkctl_hawi_desc = {
+	.config = &gx_hawi_clkctl_regmap_config,
+	.gdscs = gx_hawi_clkctl_gdscs,
+	.num_gdscs = ARRAY_SIZE(gx_hawi_clkctl_gdscs),
+	.use_rpm = true,
+};
+
 static const struct of_device_id gx_clkctl_kaanapali_match_table[] = {
-	{ .compatible = "qcom,glymur-gxclkctl" },
-	{ .compatible = "qcom,kaanapali-gxclkctl" },
-	{ .compatible = "qcom,milos-gxclkctl" },
-	{ .compatible = "qcom,sm8750-gxclkctl" },
+	{ .compatible = "qcom,glymur-gxclkctl", .data = &gx_clkctl_kaanapali_desc },
+	{ .compatible = "qcom,hawi-gxclkctl", .data = &gx_clkctl_hawi_desc },
+	{ .compatible = "qcom,kaanapali-gxclkctl", .data = &gx_clkctl_kaanapali_desc },
+	{ .compatible = "qcom,milos-gxclkctl", .data = &gx_clkctl_kaanapali_desc },
+	{ .compatible = "qcom,sm8750-gxclkctl", .data = &gx_clkctl_kaanapali_desc },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, gx_clkctl_kaanapali_match_table);
 
 static int gx_clkctl_kaanapali_probe(struct platform_device *pdev)
 {
+	const struct qcom_cc_desc *desc;
 	int ret;
 
-	ret = qcom_cc_probe(pdev, &gx_clkctl_kaanapali_desc);
+	desc = of_device_get_match_data(&pdev->dev);
+	ret = qcom_cc_probe(pdev, desc);
 	if (ret)
 		return ret;
 

-- 
2.55.0

