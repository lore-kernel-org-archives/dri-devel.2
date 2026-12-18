Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD041606A695
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:07:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZGsphQOs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hhkcrUvh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C58C10F28F;
	Fri, 18 Dec 2026 23:07:19 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E2FE310F28E
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:06:53 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIJQesg665658
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:06:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 0tr/t09iLhCETPK7XiE7Ta0iXJ2U+g7TRc6CMnCFl2s=; b=ZGsphQOsMHc6qv0q
 oILnE+M7Vgxco5+oCx0gtEV1KoR/b5Hxf9L0xMssR+6Sy3gSYwIhc61mLPxMKC7i
 SD1I7WtJNMPDD9L5feGfVwfQfI2GdCbPa0tniqt9Q+8xcNunvQD97AQ7dL639tNJ
 sZmSN/pF8s22H3xcwjmBaNf7ANtYkEAm9L7Czgv+SiDU9UoGov4WMP6hTJg8rhcu
 24dkc1AyC7qLAswsji5cVV0kcotZpqR6klMYVQ0YQXnNGoIBBFr1YHCly9S2+DoI
 XoMktLNcaf/UTc6d5qgAPZWXqo+lndYc6dtZ2HXx+PpxazbHbOd2ISmV5yW+xShD
 gsx/9A==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com
 [209.85.217.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn5anj6s5-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:06:52 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id
 ada2fe7eead31-7dd82e1a896so137146137.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:06:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797635212; x=1798240012;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0tr/t09iLhCETPK7XiE7Ta0iXJ2U+g7TRc6CMnCFl2s=;
 b=hhkcrUvhWMsJRXTUEL5ftKD7zn7k0q3KVUABLGimccaQgJsFoyWhHP5v1qpD4vwCTv
 nEpWAk7Xs1nq1r6WR4OTA44ms83nevbXAcD4fON8UModNzfuFYkz5yHaFWKVyRtHPVdc
 jKo1oh/YOiP98I+IjPzIvgwojMRIufKepMlGHMabtZpZ15vb9rGloGaPKIRwM3tVFr5W
 UYrgE6MIJ1PCXzOYz25qumLGXYAXVcInlU4yQFteoQJU58d1d3ELPJDqnJkgyLRMnGCr
 AnXXrMfdvnThBXaP2HtO8NOMkpL02ynH+6T5a2JlHiogMsB47yC0084r2OBqYN70U0Ph
 p98g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797635212; x=1798240012;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0tr/t09iLhCETPK7XiE7Ta0iXJ2U+g7TRc6CMnCFl2s=;
 b=qn9QNWUzQ2XxtKuWyU+FA2LIAMLKoFYeq67dxMcV7rPsKLLLM8MJq2rmbkyCqkA9Av
 9RLJ8aobAa4l4medFlK7kYwGxVLpDro5P+Ssw4CjtielqaYtu+u5YF9bWj0arLPrlpod
 GEgfTGAFPaiSr0c/U0WFDVBTUNiwiGwm12CDxL5FkBgVG4zQhzdQ4XM4ywTvqvQYDIue
 Yrj5DPcZL6JxGY7jKbpabeNOpAy3ZTHPSVToujy+mN7aUxzQBVIYFl3I0Xqa339MK1CI
 ef0DMPL/gSlux6cC4dY6wxSv/pb6afu7odgcZ8Yd8gj1x6GFTYmXGF/QsBXdUqCcRa4K
 IAQg==
X-Forwarded-Encrypted: i=1;
 AL+hErG5MtJICLMNzO6IMTX/K0h0ATRFVpjgnyleiIhO3CsZF//j31EpHI/yANvxyOQgk+s9cnLYJGyf8Ik=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGuWu+L+9TfI5a+hqV6X8Exl8kvSlkt/ARlDHzd5p8QAvP1Dcf0
 +8lmTpl6hF0gtXXRmFG1ZnZY4mARHK9ZnWIP3J/XEXUcA3E9M6V/X2mpBWu2f/Rawi2/Sl13VSa
 RO+X+0GSsmDN15q8jyf0oqHZ5EscUFu+qRBZugcZx8l7FFAwXlQcRl9B71vzLR/q/qtvyp8c=
X-Gm-Gg: AZFdTZcbueFZuJ36hgFKCUpJ4Tb8R7BHsMXR86uJ1g43YmBd3akt0YFNrgt1rJLD4Gm
 IeguEQ5YWob7IADaCub84oq2QzKRJeqcPfKEjDSq++w0jugZvP9346DTY+zFx8o1LsPN331WEV6
 zS54Nar5ai6UYTvReDsEKCOEhRxWOGURde8mP1aozJi/F6Ffld2y4c5M/vu7y7hCIg83CVN79hq
 gcdXr0kcMCcIMIyhLQsVn0UHEJ4Z2I+RAzPiK/GkFV7TOo5qibgcBZttI4jgevv2vwDf12/80XX
 yBgxWju3wzFmfc/y9WBicyDRA2JCcymvEec+o4Qj6T+5/5kfrtZUHQLnNGe/sTDp/aZ1dXQADG+
 zVCqb3+YER/PaHom/HBsvxHiUW0Prm9GEbMcqswPo4zOkDMy6rmdJn6vB1jnjSwLIKXc2umc1ts
 hg5nGl1j7iOJQSlAIzu8R0ngWZhw3X6pv6DS+E2RkjveozK95fnb7+MCnyPXrnETTE5V57fx2n
X-Received: by 2002:a05:6102:918:b0:7cc:23e7:e74a with SMTP id
 ada2fe7eead31-7dd90891466mr66811137.14.1797635212039; 
 Fri, 18 Dec 2026 15:06:52 -0800 (PST)
X-Received: by 2002:a05:6102:918:b0:7cc:23e7:e74a with SMTP id
 ada2fe7eead31-7dd90891466mr66783137.14.1797635211574; 
 Fri, 18 Dec 2026 15:06:51 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 15:06:50 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:02 +0200
Subject: [PATCH v16 18/70] pmdomain: qcom: cpr: Constify the ACC register
 sequences
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-cpr3-gfx-v16-18-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1304;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=AUt2UEoNEQix6oYFzZtdhejVmuV5kTRhY8/GSO8ziPQ=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwnVlZ7gUGQzcOzF14NVy33apc56bPgSkLEt
 HOUbJ1eaAqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8JwAKCRCLPIo+Aiko
 1aOEB/0SLyr0M+mVObJJ5H8B3k1jwCVXLmLBIkydgyldoRf+iIrx8gkSa0TpDcWphB17jA5zNfh
 BiMz0c2KQH6Ob51jd5wsFX7R/JqyFLN+/9sIgvVBZiBsSV4nQaMxzA3UhMBKFRDC7v4tohCR3CS
 pek3MfcvZWl5THxl0xwz+h0wzANOmfozv4ZTwg3cOwHZc8ycCMHTyIEfQxUfUs8v0D7lnp3Fcbo
 NyQGkfSPqK3QMGwGA/rqlRJ7qzV0ZywtTxgOeyE+Y184kUjgMlF2hJ1OXWeMHLUZPQh3c2yjokp
 FSK/X0B/lWb9xnBMyHZ+pQ3K/wSagclkLp/tlFbdnTmJtyMc
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Q4JHcI2a c=1 sm=1 tr=0 ts=6b25bc8c cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=JQlAjZcjFW7O2yE0KxwA:9 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX17pCfd+B2VSh
 v5o6OIUi5AfNTL0rHFBV9asqlYwLDchAnQqM7kPmMaWwRI1Xe7oLWLOGEP42z+pCs/6+1vPDkM0
 YMIcN3Vs0orsa2fNEtw1/z+xWmgflrTDJ3wxKFDE0CxVz/vQFW2/u/rFdzXXhq0NJMwAq5U9PKL
 VmaS2mzN9prhV7Z1lNXVydAA7OrqAZ2xDwW/TvS7kXXzAHaJRUr4f9LI9fqI/0ZF9Cwyti45/bQ
 RgA6cAppV2WS461G4M2IHQKlHetQQSiurVogKMjD5qmB553sX6hjw6rcmBJUVcHJDEjLfnRNwbt
 l68CHvo4W3Hh1JfIZzz0zWD2kTzZBaSDlxYB5i2NYSP4YYBG2K0wvLMJtm8tiFQchfAlupu/C+y
 +xqmAdWtrim07aWjxGesbt8YWnY64HcqgSTPDMIm24Y0Yl0P+y/yzsWsJt9inxeGqd7IpqV9haY
 KNo51MqDQkQL1XulWuw==
X-Proofpoint-ORIG-GUID: Ec_hQ0-0ZoLuAHVyjl4j5i6mlfL2py8p
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX6TkcnMF3+82T
 PPnmtyYb1uJnJxrr3Xn4XwOEMULya3s5Dm0KBpHMRLdu+3vZC+0zPTXb4VkYEPnnQv7OGEgl5CI
 e3nzjlSRjzYNY2xG0Sm/IJgQfl/8ni8=
X-Proofpoint-GUID: Ec_hQ0-0ZoLuAHVyjl4j5i6mlfL2py8p
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 suspectscore=0
 priorityscore=1501 malwarescore=0 phishscore=0 bulkscore=0 impostorscore=0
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

The ACC settings are static configuration tables that are only ever
passed to regmap_multi_reg_write(); make them const.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr.c b/drivers/pmdomain/qcom/cpr.c
index 7a2559db2c7b..d49bb286d7c2 100644
--- a/drivers/pmdomain/qcom/cpr.c
+++ b/drivers/pmdomain/qcom/cpr.c
@@ -188,8 +188,8 @@ struct acc_desc {
 	unsigned int	enable_reg;
 	u32		enable_mask;
 
-	struct reg_sequence	*config;
-	struct reg_sequence	*settings;
+	const struct reg_sequence	*config;
+	const struct reg_sequence	*settings;
 	int			num_regs_per_fuse;
 };
 
@@ -1393,7 +1393,7 @@ static const struct cpr_desc qcs404_cpr_desc = {
 };
 
 static const struct acc_desc qcs404_acc_desc = {
-	.settings = (struct reg_sequence[]){
+	.settings = (const struct reg_sequence[]){
 		{ 0xb120, 0x1041040 },
 		{ 0xb124, 0x41 },
 		{ 0xb120, 0x0 },
@@ -1401,7 +1401,7 @@ static const struct acc_desc qcs404_acc_desc = {
 		{ 0xb120, 0x0 },
 		{ 0xb124, 0x0 },
 	},
-	.config = (struct reg_sequence[]){
+	.config = (const struct reg_sequence[]){
 		{ 0xb138, 0xff },
 		{ 0xb130, 0x5555 },
 	},

-- 
2.47.3

