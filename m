Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 234D0606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 14:04:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FsH7G9+l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gmJGYFk+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 51B4310F687;
	Mon, 21 Dec 2026 14:04:26 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8D34F10F676
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 14:03:55 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLBV0Ki3247028
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 14:03:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 2iv/z6Ny3ohd1ei635E760e0p/w5ahZ+31D1rfsAyKI=; b=FsH7G9+lsQSIxT9A
 v/ksW/vBpl6ZJoJsjsZEQAUKgY71BuabRlGbx1Z35w15abVidrT/SuhTBm977VGk
 rmOi0oFqvrmse87fZxtzoDsujKEZIPCeMy/dpruAn9iRvQL7I2Clalgp5mW/ry3a
 BJaWoDQB69zRXLEqGuWr/OzVBl3NUooMIp5rU3ARaEtRyvd1s7aYq+oSJyYzp4Q5
 3Ua0igK0WSRpppohWA9sDpktrX5uEBw/IkFkrXAwx06f0CAQURUGB84ki78iTlFY
 wGj1agdA3iJqtuGi1tuBrmxdmFOvyGhPYR+imsrJUo/r6nOWKZIJp2ae9vDDdDPb
 w4T5jg==
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com
 [209.85.167.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy189fsc-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 14:03:54 +0000 (GMT)
Received: by mail-oi1-f197.google.com with SMTP id
 5614622812f47-5735cd94235so4792358b6e.0
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 06:03:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797861834; x=1798466634;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2iv/z6Ny3ohd1ei635E760e0p/w5ahZ+31D1rfsAyKI=;
 b=gmJGYFk+kM9uN9oAlOTy4/9xhwYsMTc0y+bxHgt9ugvB5MEbRdM4exhcXdlo7EgfCt
 FuzU7H6bOiEvv1vu/NigEOK/9YRVxb8Jbk3lDpB4gftafSlQ3au2H9E9U5OQUdYsGlhg
 k0YTI243KbRq2LLA8AgK8it0CBnhrEkXCkxnIJvUhWwlOYjJqzLI+aCjf6LXt9sscBn0
 GwknL9DTvsjtu1X3+Sk0YuYyH1Vt7FZahrA2k7Zcq1CVhUeW07vz7/Tp9O7mutadwpey
 9KnDAA7ilEak0G4kK8Q3DmptKujcqIJtt0xFhQ5eVmJvm7jUhYdJSpks34Gyh46YFn+L
 PlEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797861834; x=1798466634;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2iv/z6Ny3ohd1ei635E760e0p/w5ahZ+31D1rfsAyKI=;
 b=CHAhsFGSQ/OAPAObwTYOfvpxhVMHeWDF5YtKi+/ubgfvnHV+JlMsJ3eppTFghukN8e
 TqaeAnIwQsCUnVE26ktN2weNE61TtOCDYGN3nAOkdZ1wx1ny2OTeyTD5KtjMzctbP1bR
 4Wm+LB7jT6TvZTB6ZoWD5ZUA1IfXkywukU4ryEZ4OHDA4AD9/qpEFmxLJDoluhN2ezx1
 TJCthzJ+K5L2ERasIbjSqoczz3xtOe+BMG8C2LKJ8aSbLPV4jBHjB5fhdu43rn2EJ7sH
 uBAuAnrrCiHyO/zG1lAScjHPbCHe4i+ScKJFrVPeO9+XXfsGYi21Y9ltTDnD0vsjdq5A
 tGdQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF7z6YBMrceW1vUwMXcCBeYbxicChFYNhHeq6ogZ/v1NQzwxwU1YLZyJUK79+oeThaPVgeUt0B2iAY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHLJZy2uKAUVfuvn5fOwe3M6O8COlqYpaCmPzwzbrP5WDhDun+t
 T/6rWHcFkWwv76FT+KWWD8nM4NU0jcQrt+vR8cSvGqeXlOFEdtWKIM6LPQrh8rpPMlTJtnBDoiK
 aydXw5gnmRu0Q6MouNJp/V6SsP+vZZI+fwTqkR5su7xTEL29yGkTev344UdD5STuGF5ZvNHU=
X-Gm-Gg: AZFdTZdckihlsCsYPyDzF/oTpCEavO8jhaNwcDPZasQ60u7FYTGpWRb8xXmDrq3fLaF
 BIaiwOl+AXk/xGg50gaxmLB5N3uW0znyvZXclJT4rx8uQ2hxsGRk/c4+Ksno/8dC6DShTQUCDR/
 0LuBbfdWjEq2sM+MNwR2Fie14fpSKjLzNodbYxUtwQnnpGqa/MaS2U+CFd35DF4VPJbHN2JXabK
 B6jR7WXZATmvGnolAikglUXX0d8xU5qVKBJARGjKw25O1R9lphCWkdjrSsRqlaJKfwIHzs+cnP0
 E+I1PTtSWKcDjYZ1wzCkDOUg9ydJrKyaKs/DfPpW1IwCmNf5Zwh1HJslc2ndVQ/PjvAdD50Dcwi
 BpHs9DooWidPQqEWIdBMmuCIwnWcopd6Dr+ZpXH9kKZhuoaibuAdMi1BdpvPCAQimq0FvFzCYHn
 BnEdlW5A==
X-Received: by 2002:a05:6808:5389:b0:588:840a:e3dd with SMTP id
 5614622812f47-588840ae5dbmr1068149b6e.2.1797861833172; 
 Mon, 21 Dec 2026 06:03:53 -0800 (PST)
X-Received: by 2002:a05:6808:5389:b0:588:840a:e3dd with SMTP id
 5614622812f47-588840ae5dbmr1068054b6e.2.1797861832393; 
 Mon, 21 Dec 2026 06:03:52 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:de8f:de25:7769:b324])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6ce43f60b14sm1998395a12.10.2026.12.21.06.03.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 06:03:51 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:03:32 +0100
Subject: [PATCH v3 7/9] drm/msm/hdmi_phy_eliza: Add support for
 Synopsys-based HDMI phy on Eliza
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-drm-msm-hdmi-eliza-v3-7-cc003c7f5175@oss.qualcomm.com>
References: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
In-Reply-To: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 devicetree@vger.kernel.org,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=40177;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=hxG8OQtk7F1MMmOWSuEAL9MRngS+guAACRNDkQf6FR0=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKTHDdxwqDXtvliZjrlocgwhaB+MSY1ZmdLGEB
 VSkIshL5LiJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaykxwwAKCRDBN2bmhouD
 189+D/9bJwtbljJYQXVKfYSpE0aQAyxdnmWJJD/A9Bux7YNIoSFdZPdJuVx+wUoxfFRcWmb7n4Q
 MTakgwjo8pMl4J08lJZn9MbZ37ykrJ7X1yd9a/DPecr6Qv1zAc6hO6mXvZ6bVTUtE2x0jDpzQjI
 sePKjwZp/mTZP2ALJBWfHyK4x1giowuQS+lKc9030pONAYtzxSL9K2Zzvo1IO2yuHNl835hI+YM
 LPslSfIDq2lOxzXZyyiSgnAOUV50fIKA65HB3tJUm9IcC4OHpWmN7i6BDUB6xVkU29zWprZ5oJe
 9NWyu2Fy1LcANTDZg8edn9jclNVvZkGu7b0EIIjeALIyPp00goaRQkUWZoqhULTOhtkZx2YHopX
 0gaeCCk1rb1WhJMd6a2Bn/6f7iQ8npn4/34mjNdJnGY7Wbcmucn9ZAImTgQi37LgPSLi9dgM++1
 t35pFx7Ej0YdBg9l14pY2Z3U5dWy0zxEQQGtWju8+w151M/qdeWIgV3eH5dS9AY6PSqVvezNHdt
 CM2A29HWJ8nj9Z2awowo5/3K9hMKlLTsiRrMWpmyRkUY0/ZjO656RxfiQr2M9kMI/7Bt3JwMpvn
 shwIBuYw7j8+EzoUwMkUg3gtdKyxoWhrwtCGP+fp1tbtLqWuN+pjT0ymqY73dUSYXSMyjKaW7a9
 RXQi5ovF25z2BmQ==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-GUID: vV2I2fZgcn1Au-K48NoJ0UXq59RV0j5t
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX1OufjkQTZqnq
 IQzocH3es5yO0MT8Zh/l5WQwg8cn6/LPrVdyw6mNcZFJuCuefJ51e3l19jcsU/aMw6Wgvwd2lRA
 oHZ1cI8EihhQMmndIRuypnoIlCK9cNA=
X-Authority-Analysis: v=2.4 cv=CK6/zhrD c=1 sm=1 tr=0 ts=6b2931ca cx=c_pps
 a=WJcna6AvsNCxL/DJwPP1KA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=e5mUnYsNAAAA:8
 a=EUspDBNiAAAA:8 a=ysn4XIukeyKc-E4U7BcA:9 a=QEXdDO2ut3YA:10
 a=_Y9Zt4tPzoBS9L09Snn2:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: vV2I2fZgcn1Au-K48NoJ0UXq59RV0j5t
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfXwnsOKnf9iZzf
 dPhqaNdH/OL6+53OYoM6+0EQX/kG6zDVdhBwyjJ5mgAWnxcm1nAFjGQr2COk65Dx3KxXIkNieXJ
 6I/s/yTLNdblVs9siHFMFc0WEXMhmbrbQYHqGAzn9CD37zicsg8xVNBgqTsOmxC8D24a/OXlSL7
 aZxe22yRHdDiuyz+R9JoPFKlZtSE86N50MsJctePbfcaMX5O2DUObZ3bcigCxIAyCrZJ6FKfje4
 sFowh3WmOCbjbviBeGYD2T2BnRfGwkgaLrRks4NEEfJYaA4lDJtAMIlr0qQOwMjqE4I1c0TYTyX
 2oG+fx2Z+9dSlK3nzIAUkTn8vyiGGpFhHdqJcp1yZ9q+shXQnNpDP42Ue2TVDZNPlG5AOPWioFk
 psJZ4jiXNWk11Xp8b+jJYzV3kINAaUAUF/XYl3Yroraw/bTokDfKFZGScgp7mZ8jUp0jroh9WqT
 s5x/ZU0x1iUSOBfq72Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210033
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

Add driver for HDMI phy block from Synopsys used on Eliza SoC.  There is
no similarity regarding older HDMI phys.

Core parts for handling HDMI phy is different than older variants,
because according to programming sequence:
1. The HDMI PHY should be initialized before preparing its PLL.  Eliza
   PHY driver is the first using introduced init() callback for this
   purpose.
2. Final power up - enabling the TX lanes - should be performed after
   PLL is prepared.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/Makefile                   |   1 +
 drivers/gpu/drm/msm/hdmi/hdmi.h                |  20 +
 drivers/gpu/drm/msm/hdmi/hdmi_phy.c            |  15 +-
 drivers/gpu/drm/msm/hdmi/hdmi_phy_8960.c       |   1 +
 drivers/gpu/drm/msm/hdmi/hdmi_phy_8996.c       |   1 +
 drivers/gpu/drm/msm/hdmi/hdmi_phy_8998.c       |   1 +
 drivers/gpu/drm/msm/hdmi/hdmi_phy_8x60.c       |   1 +
 drivers/gpu/drm/msm/hdmi/hdmi_phy_8x74.c       |   1 +
 drivers/gpu/drm/msm/hdmi/hdmi_phy_eliza.c      | 757 +++++++++++++++++++++++++
 drivers/gpu/drm/msm/registers/display/hdmi.xml | 140 +++++
 10 files changed, 935 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/msm/Makefile b/drivers/gpu/drm/msm/Makefile
index 042fd8fd3f57..0b9eafe64eea 100644
--- a/drivers/gpu/drm/msm/Makefile
+++ b/drivers/gpu/drm/msm/Makefile
@@ -47,6 +47,7 @@ msm-display-$(CONFIG_DRM_MSM_HDMI) += \
 	hdmi/hdmi_phy_8998.o \
 	hdmi/hdmi_phy_8x60.o \
 	hdmi/hdmi_phy_8x74.o \
+	hdmi/hdmi_phy_eliza.o \
 	hdmi/hdmi_pll_8960.o \
 
 msm-display-$(CONFIG_DRM_MSM_MDP4) += \
diff --git a/drivers/gpu/drm/msm/hdmi/hdmi.h b/drivers/gpu/drm/msm/hdmi/hdmi.h
index 95348eb21256..99a4fff1e286 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi.h
+++ b/drivers/gpu/drm/msm/hdmi/hdmi.h
@@ -149,6 +149,7 @@ enum hdmi_phy_type {
 	MSM_HDMI_PHY_8x74,
 	MSM_HDMI_PHY_8996,
 	MSM_HDMI_PHY_8998,
+	MSM_HDMI_PHY_ELIZA,
 	MSM_HDMI_PHY_MAX,
 };
 
@@ -162,6 +163,7 @@ struct hdmi_phy_cfg {
 	int num_regs;
 	const char * const *clk_names;
 	int num_clks;
+	int num_mmio;
 };
 
 extern const struct hdmi_phy_cfg msm_hdmi_phy_8x60_cfg;
@@ -169,6 +171,7 @@ extern const struct hdmi_phy_cfg msm_hdmi_phy_8960_cfg;
 extern const struct hdmi_phy_cfg msm_hdmi_phy_8x74_cfg;
 extern const struct hdmi_phy_cfg msm_hdmi_phy_8996_cfg;
 extern const struct hdmi_phy_cfg msm_hdmi_phy_8998_cfg;
+extern const struct hdmi_phy_cfg msm_hdmi_phy_eliza_cfg;
 
 struct hdmi_phy {
 	struct platform_device *pdev;
@@ -177,6 +180,7 @@ struct hdmi_phy {
 	const struct hdmi_phy_funcs *funcs;
 	struct regulator_bulk_data *regs;
 	struct clk **clks;
+	struct clk_hw *pll_hw;
 };
 
 static inline void hdmi_phy_write(struct hdmi_phy *phy, u32 reg, u32 data)
@@ -189,6 +193,16 @@ static inline u32 hdmi_phy_read(struct hdmi_phy *phy, u32 reg)
 	return readl(phy->mmio + reg);
 }
 
+static inline void hdmi_phy_update_bits(struct hdmi_phy *phy, u32 reg, u32 mask, u32 data)
+{
+	u32 val;
+
+	val = hdmi_phy_read(phy, reg);
+	val &= ~mask;
+	val |= data & mask;
+	hdmi_phy_write(phy, reg, val);
+}
+
 int msm_hdmi_phy_resource_enable(struct hdmi_phy *phy);
 void msm_hdmi_phy_resource_disable(struct hdmi_phy *phy);
 void msm_hdmi_phy_init(struct hdmi_phy *phy, unsigned long pixclock);
@@ -202,6 +216,7 @@ void __exit msm_hdmi_phy_driver_unregister(void);
 int msm_hdmi_pll_8960_init(struct platform_device *pdev);
 int msm_hdmi_pll_8996_init(struct platform_device *pdev);
 int msm_hdmi_pll_8998_init(struct platform_device *pdev);
+int msm_hdmi_pll_eliza_init(struct platform_device *pdev);
 #else
 static inline int msm_hdmi_pll_8960_init(struct platform_device *pdev)
 {
@@ -217,6 +232,11 @@ static inline int msm_hdmi_pll_8998_init(struct platform_device *pdev)
 {
 	return -ENODEV;
 }
+
+static inline int msm_hdmi_pll_eliza_init(struct platform_device *pdev)
+{
+	return -ENODEV;
+}
 #endif
 
 /*
diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_phy.c b/drivers/gpu/drm/msm/hdmi/hdmi_phy.c
index 416df0c11f0b..fc46f958c98b 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi_phy.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi_phy.c
@@ -151,6 +151,9 @@ static int msm_hdmi_phy_pll_init(struct platform_device *pdev,
 	case MSM_HDMI_PHY_8998:
 		ret = msm_hdmi_pll_8998_init(pdev);
 		break;
+	case MSM_HDMI_PHY_ELIZA:
+		ret = msm_hdmi_pll_eliza_init(pdev);
+		break;
 	/*
 	 * we don't have PLL support for these, don't report an error for now
 	 */
@@ -178,7 +181,10 @@ static int msm_hdmi_phy_probe(struct platform_device *pdev)
 	if (!phy->cfg)
 		return -ENODEV;
 
-	phy->mmio = msm_ioremap(pdev, "hdmi_phy");
+	if (phy->cfg->num_mmio > 1)
+		phy->mmio = msm_ioremap(pdev, "hdmi_phy");
+	else
+		phy->mmio = msm_ioremap(pdev, NULL);
 	if (IS_ERR(phy->mmio)) {
 		DRM_DEV_ERROR(dev, "%s: failed to map phy base\n", __func__);
 		return -ENOMEM;
@@ -197,6 +203,9 @@ static int msm_hdmi_phy_probe(struct platform_device *pdev)
 	if (ret)
 		goto err_pm_disable;
 
+	/* PLL clock ops need drvdata, including during clock registration */
+	platform_set_drvdata(pdev, phy);
+
 	ret = msm_hdmi_phy_pll_init(pdev, phy->cfg->type);
 	if (ret) {
 		DRM_DEV_ERROR(dev, "couldn't init PLL\n");
@@ -206,8 +215,6 @@ static int msm_hdmi_phy_probe(struct platform_device *pdev)
 
 	msm_hdmi_phy_resource_disable(phy);
 
-	platform_set_drvdata(pdev, phy);
-
 	return 0;
 
 err_pm_disable:
@@ -233,6 +240,8 @@ static const struct of_device_id msm_hdmi_phy_dt_match[] = {
 	  .data = &msm_hdmi_phy_8996_cfg },
 	{ .compatible = "qcom,hdmi-phy-8998",
 	  .data = &msm_hdmi_phy_8998_cfg },
+	{ .compatible = "qcom,eliza-hdmi-phy",
+	  .data = &msm_hdmi_phy_eliza_cfg },
 	{}
 };
 MODULE_DEVICE_TABLE(of, msm_hdmi_phy_dt_match);
diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_phy_8960.c b/drivers/gpu/drm/msm/hdmi/hdmi_phy_8960.c
index cfa8fc494199..10bd7d62df47 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi_phy_8960.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi_phy_8960.c
@@ -48,4 +48,5 @@ const struct hdmi_phy_cfg msm_hdmi_phy_8960_cfg = {
 	.num_regs = ARRAY_SIZE(hdmi_phy_8960_reg_names),
 	.clk_names = hdmi_phy_8960_clk_names,
 	.num_clks = ARRAY_SIZE(hdmi_phy_8960_clk_names),
+	.num_mmio = 2,
 };
diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_phy_8996.c b/drivers/gpu/drm/msm/hdmi/hdmi_phy_8996.c
index 44d509bf5db3..fad9c2e447bf 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi_phy_8996.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi_phy_8996.c
@@ -756,4 +756,5 @@ const struct hdmi_phy_cfg msm_hdmi_phy_8996_cfg = {
 	.num_regs = ARRAY_SIZE(hdmi_phy_8996_reg_names),
 	.clk_names = hdmi_phy_8996_clk_names,
 	.num_clks = ARRAY_SIZE(hdmi_phy_8996_clk_names),
+	.num_mmio = 6,
 };
diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_phy_8998.c b/drivers/gpu/drm/msm/hdmi/hdmi_phy_8998.c
index 19642e0dfc93..cafd8c530b89 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi_phy_8998.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi_phy_8998.c
@@ -760,4 +760,5 @@ const struct hdmi_phy_cfg msm_hdmi_phy_8998_cfg = {
 	.num_regs = ARRAY_SIZE(hdmi_phy_8998_reg_names),
 	.clk_names = hdmi_phy_8998_clk_names,
 	.num_clks = ARRAY_SIZE(hdmi_phy_8998_clk_names),
+	.num_mmio = 6,
 };
diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_phy_8x60.c b/drivers/gpu/drm/msm/hdmi/hdmi_phy_8x60.c
index 10ee91818364..5cf25af760a1 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi_phy_8x60.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi_phy_8x60.c
@@ -138,4 +138,5 @@ const struct hdmi_phy_cfg msm_hdmi_phy_8x60_cfg = {
 	.num_regs = ARRAY_SIZE(hdmi_phy_8x60_reg_names),
 	.clk_names = hdmi_phy_8x60_clk_names,
 	.num_clks = ARRAY_SIZE(hdmi_phy_8x60_clk_names),
+	.num_mmio = 2,
 };
diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_phy_8x74.c b/drivers/gpu/drm/msm/hdmi/hdmi_phy_8x74.c
index 6f40820d9071..a6ee354b441c 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi_phy_8x74.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi_phy_8x74.c
@@ -41,4 +41,5 @@ const struct hdmi_phy_cfg msm_hdmi_phy_8x74_cfg = {
 	.num_regs = ARRAY_SIZE(hdmi_phy_8x74_reg_names),
 	.clk_names = hdmi_phy_8x74_clk_names,
 	.num_clks = ARRAY_SIZE(hdmi_phy_8x74_clk_names),
+	.num_mmio = 2,
 };
diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_phy_eliza.c b/drivers/gpu/drm/msm/hdmi/hdmi_phy_eliza.c
new file mode 100644
index 000000000000..17a94d990d79
--- /dev/null
+++ b/drivers/gpu/drm/msm/hdmi/hdmi_phy_eliza.c
@@ -0,0 +1,757 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include <linux/array_size.h>
+#include <linux/bitfield.h>
+#include <linux/clk-provider.h>
+#include <linux/delay.h>
+#include <linux/device.h>
+#include <linux/gcd.h>
+#include <linux/iopoll.h>
+#include <linux/math.h>
+#include <linux/minmax.h>
+#include <linux/types.h>
+
+#include "hdmi.h"
+
+#define REF_CLK_HZ				38400000 /* 38.4 MHz */
+#define HDMI_PLL_MAX_FREQ			600000000 /* 600 MHz */
+/* Unscrambled clock freq threshold */
+#define HDMI_PLL_HIGH_FREQ			340000000 /* 340 Mhz */
+#define HDMI_PLL_MIN_FREQ			25000000
+
+#define HDMI_PHY_MAX_BIT_RATE			2500000000 /* 2.5 Gbps */
+
+/* Number of TX lanes */
+#define HDMI_PHY_TXN_CONTROL			4
+
+#define MPLL(mul, qut, rem, den, clkd, vcof, pat, rxv, in, prop) \
+	.multiplier = (mul), \
+	.quotient = (qut), \
+	.remainder = (rem), \
+	.denominator = (den), \
+	.tx_clk_div = (clkd), \
+	.vco_freq = (vcof), \
+	.clk_pat = (pat), \
+	.rxvcosel = (rxv), \
+	.cp_int_holder = (in), \
+	.cp_prop_holder = (prop)
+
+struct hdmi_eliza_phy_pll_reg_cfg {
+	u32 vco_freq;
+	u32 rxvcosel;
+	u32 tx_clk_div;
+	u32 cp_int_holder;
+	u32 cp_prop_holder;
+	u32 quotient;
+	u32 remainder;
+	u32 multiplier;
+	u32 denominator;
+	u32 clk_pat;
+};
+
+struct hdmi_pll_eliza {
+	struct device *dev;
+	struct clk_hw clk_hw;
+	unsigned long rate;
+};
+
+
+struct hdmi_pll_eliza_mpll {
+	unsigned long rate;
+	struct hdmi_eliza_phy_pll_reg_cfg cfg;
+};
+
+static const struct hdmi_pll_eliza_mpll mpll_lut[] = {
+	{ 25200000, { MPLL(0xb0, 0xe525, 0, 1, 5, 2, 0, 3, 0xc, 0x11) }, },
+	{ 27000000, { MPLL(0xc0, 0x8000, 0, 1, 5, 2, 0, 3, 0xc, 0x11) }, },
+	{ 27027000, { MPLL(0xc0, 0x9ccc, 4, 1, 5, 2, 0, 3, 0xb, 0x12) }, },
+	{ 54000000, { MPLL(0xc0, 0x8000, 0, 1, 4, 2, 0, 3, 0xb, 0x11) }, },
+	{ 59400000, { MPLL(0xd6, 0xc000, 0, 1, 4, 2, 0, 3, 0xb, 0x12) }, },
+	{ 72000000, { MPLL(0x76, 0x0000, 0, 1, 3, 3, 0, 4, 0xc, 0x10) }, },
+	{ 74250000, { MPLL(0x7a, 0x5800, 0, 1, 3, 3, 0, 4, 0xb, 0x12) }, },
+	{ 82500000, { MPLL(0x8a, 0xf000, 0, 1, 3, 3, 0, 4, 0xb, 0x11) }, },
+	{ 90000000, { MPLL(0x9a, 0xc000, 0, 1, 3, 2, 0, 4, 0xd, 0x11) }, },
+	{ 99000000, { MPLL(0xae, 0x2000, 0, 1, 3, 2, 0, 4, 0xc, 0x11) }, },
+	{ 108000000, { MPLL(0xc0, 0x8000, 0, 1, 3, 2, 0, 3, 0xb, 0x11) }, },
+	{ 118800000, { MPLL(0xd6, 0xc000, 0, 1, 3, 2, 0, 3, 0xb, 0x12) }, },
+	{ 148500000, { MPLL(0x7a, 0x5800, 0, 1, 2, 3, 0, 4, 0xc, 0x11) }, },
+	{ 165000000, { MPLL(0x8a, 0xf000, 0, 1, 2, 3, 0, 4, 0xb, 0x11) }, },
+	{ 185625000, { MPLL(0xa0, 0xae00, 0, 1, 2, 2, 0, 4, 0xc, 0x11) }, },
+	{ 198000000, { MPLL(0xae, 0x2000, 0, 1, 2, 2, 0, 4, 0xc, 0x11) }, },
+	{ 297000000, { MPLL(0x7a, 0x5800, 0, 1, 1, 3, 0, 4, 0xc, 0x11) }, },
+	{ 371250000, { MPLL(0xa0, 0xae00, 0, 1, 1, 2, 1, 4, 0xc, 0x11) }, },
+	{ 396000000, { MPLL(0xae, 0x2000, 0, 1, 1, 2, 1, 4, 0xc, 0x11) }, },
+	{ 495000000, { MPLL(0xe0, 0xe800, 0, 1, 1, 2, 1, 3, 0xb, 0x12) }, },
+	{ 594000000, { MPLL(0x7a, 0x5800, 0, 1, 0, 3, 1, 4, 0xc, 0x11) }, },
+};
+
+#define hw_clk_to_pll(x) container_of(x, struct hdmi_pll_eliza, clk_hw)
+
+static struct hdmi_phy *pll_get_phy(struct hdmi_pll_eliza *pll)
+{
+	return dev_get_drvdata(pll->dev);
+}
+
+static const struct hdmi_eliza_phy_pll_reg_cfg *
+hdmi_pll_eliza_mpll_lut_decoder(unsigned long rate)
+{
+	const struct hdmi_eliza_phy_pll_reg_cfg *cfg = NULL;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(mpll_lut); i++) {
+		if (rate == mpll_lut[i].rate) {
+			cfg = &mpll_lut[i].cfg;
+			break;
+		}
+	}
+
+	return cfg;
+}
+
+static int hdmi_eliza_pll_calculator(struct hdmi_pll_eliza *pll,
+				     unsigned long rate,
+				     unsigned long parent_rate,
+				     struct hdmi_eliza_phy_pll_reg_cfg *cfg)
+{
+	const s64 bit_rate_multiplier = 1000;
+	const s64 bit_rate_divider = 1000;
+	const s64 cp_int_param[3] = {4524, -679588, 30860643};
+	const s64 cp_prop_param[3] = {8023, -1160252, 51717042};
+	const u64 gmult = 1e4;
+	s64 expon, base_rate, bit_rate;
+	s64 ref_clk_int, ref_clk_div;
+	u64 aux0, aux1, aux2, vco_freq;
+	u64 utemp, utemp2, multiplier, f_rx_vco;
+	s64 stemp, stemp2, stemp3;
+	s32 choice1, ref_ana_mpll_div;
+	u32 precision3 = 1e3;
+	u32 precision6 = 1e6;
+
+	if (rate > HDMI_PLL_HIGH_FREQ)
+		cfg->clk_pat = 1;
+	else
+		cfg->clk_pat = 0;
+
+	/*
+	 * base_rate = clock_khz  * bit_rate_multiplier / 1000
+	 * Division by 1000, nullifies the conversion from KHz to Hz.
+	 */
+	base_rate = rate / 1000 * gmult;
+
+	/* bit_rate = clock_khz * bit_rate_multiplier/bit_rate_divider. */
+	utemp = DIV_ROUND_UP_ULL(bit_rate_multiplier, bit_rate_divider);
+
+	bit_rate = base_rate * utemp;
+
+	/*
+	 * REF_CLK_HZ: 38.4 MHz
+	 * min_ref_clk: 50
+	 * choice1 = floor(log2(REF_CLK_HZ/min_ref_clk))
+	 * choice1 = floor(-0.38)
+	 */
+	choice1 = -1;
+	ref_ana_mpll_div = max_t(s32, choice1, 0);
+
+	/* ref_clk_div = 2**ref_ana_mpll_div; */
+	ref_clk_div = 1UL << ref_ana_mpll_div;
+	ref_clk_int = DIV_ROUND_UP(REF_CLK_HZ, ref_clk_div);
+
+	/* expon = floor(log2(4.999999e9/base_rate)) */
+	utemp = 4.999999e9;
+
+	utemp = div64_u64(utemp, base_rate);
+	expon = fls64(utemp) - 1;
+	if (expon >= 0)
+		vco_freq = base_rate * (1UL << expon);
+	else
+		vco_freq = base_rate >> 1;
+
+	/* multiplier = 2*(floor(bit_rate * 2**expon / ref_clk_int) - 16) */
+	multiplier = div_u64(vco_freq, ref_clk_int);
+	multiplier = 2 * (multiplier - 16);
+	cfg->multiplier = multiplier;
+
+	/* f_rx_vco = bit_rate * 2**floor(log2(6e9/bit_rate)); */
+	utemp = 6e9;
+	f_rx_vco = DIV64_U64_ROUND_UP(utemp, bit_rate);
+	f_rx_vco = ilog2(f_rx_vco);
+	f_rx_vco = bit_rate * (1UL << f_rx_vco);
+
+	utemp = 4e9;
+	if (f_rx_vco < utemp)
+		f_rx_vco *= 2;
+
+	utemp = 5e9;
+	if (f_rx_vco > utemp)
+		cfg->rxvcosel = 4;
+	else
+		cfg->rxvcosel = 3;
+
+	/*
+	 * aux0 = (bit_rate * 2**expon / ref_clk_int - (multiplier/2 + 16);
+	 * aux0 = aux0 * 2** 16;
+	 */
+	if (expon >= 0)
+		utemp = bit_rate * (1UL << expon);
+	else
+		utemp = bit_rate >> 1;
+
+	/*
+	 * Need to store the floating-point values as they are
+	 * essential for precise computations; thus, increasing
+	 * the precision by 10^6.
+	 */
+
+	utemp *= precision6;
+	utemp = DIV_ROUND_UP_ULL(utemp, ref_clk_int);
+	aux0 = utemp - (((multiplier >> 1) + 16)) * precision6;
+	aux0 *= (1UL << 16);
+	do_div(aux0, precision6);
+	cfg->quotient = aux0;
+
+	/* aux1 = ref_clk_int * bit_rate_divider */
+	aux1 = ref_clk_int * bit_rate_divider;
+
+	/*
+	 * aux2 = bit_rate * bit_rate_divider * 2**expon;
+	 * aux2 = aux2 - ((multiplier/2 + 16) * aux1 * 2**16);
+	 * aux2 = aux2 - aux1 *aux0;
+	 */
+
+	if (expon >= 0)
+		aux2 = bit_rate * (1UL << expon);
+	else
+		aux2 = bit_rate >> 1;
+
+	aux2 *= bit_rate_divider;
+	utemp = ((multiplier >> 1) + 16) * aux1;
+	aux2 = ((aux2 - utemp) * (1UL << 16)) - (cfg->quotient * aux1);
+
+	if (aux2 == 0) {
+		cfg->remainder = 0;
+		cfg->denominator = 1;
+	} else {
+		cfg->remainder = DIV_ROUND_UP_ULL(aux2, gcd(aux1, aux2));
+		cfg->denominator = DIV_ROUND_UP_ULL(aux1, gcd(aux1, aux2));
+	}
+
+	/* tx_clk_div = log2(round(vco_freq/base_rate) * 2) */
+	utemp = DIV64_U64_ROUND_UP(vco_freq, base_rate);
+	cfg->tx_clk_div = ilog2(utemp * 2);
+
+	/*
+	 * FIXME: For rate 198000000, LUT has vco_freq 2 but calculator gives 3
+	 * FIXME: For rate 198000000 and many others, LUT has cp_prop_holder 11,
+	 * but calculator gives 12
+	 */
+	utemp = 3.389e9;
+	utemp2 = 5e9;
+	if (vco_freq <= utemp) {
+		cfg->vco_freq = 2;
+	} else if (vco_freq < utemp2) {
+		cfg->vco_freq = 3;
+	} else {
+		DRM_DEV_ERROR(pll->dev, "bit_rate and vco_freq combination not supported: %llu",
+			      vco_freq);
+		return -EINVAL;
+	}
+
+	/* stemp = (REF_CLK_MHZ/2**ref_ana_mpll_div) */
+	stemp = REF_CLK_HZ / (1000000 / precision3);
+	stemp = DIV_ROUND_CLOSEST(stemp, 1UL << ref_ana_mpll_div);
+
+	/* stemp2 = cp_int_param[0] * stemp**2; */
+	stemp2 = stemp * stemp * cp_int_param[0];
+	stemp2 = DIV_S64_ROUND_CLOSEST(stemp2, precision6);
+
+	/* stemp3 = cp_int_param[1] * stemp; */
+	stemp3 = div_s64(stemp * cp_int_param[1], precision3);
+
+	/*
+	 * cp_int_holder = floor(cp_int_param[0]*(stemp)**2
+	 *                      + cp_int_param[1] * stemp
+	 *                      + cp_int_param[2])
+	 */
+	stemp3 += cp_int_param[2];
+	stemp3 += stemp2;
+
+	cfg->cp_int_holder = DIV_S64_ROUND_CLOSEST(stemp3, precision6);
+
+	/* stemp2 = cp_prop_param[0] * stemp**2; */
+	stemp2 = stemp * stemp * cp_prop_param[0];
+	stemp2 = DIV_S64_ROUND_CLOSEST(stemp2, precision6);
+
+	/* stemp3 = cp_prop_param[1] * stemp; */
+	stemp3 = div_s64(stemp * cp_prop_param[1], precision3);
+
+	/*
+	 * cp_int_holder = floor(cp_prop_param[0]*(stemp)**2
+	 *                      + cp_prop_param[1] * stemp
+	 *                      + cp_prop_param[2])
+	 */
+	stemp3 += stemp2 + cp_prop_param[2];
+
+	cfg->cp_prop_holder = DIV_S64_ROUND_CLOSEST(stemp3, precision6) - 1;
+
+	return 0;
+}
+
+static int hdmi_eliza_pll_configure_pll(struct hdmi_pll_eliza *pll,
+					unsigned long rate,
+					unsigned long parent_rate)
+{
+	struct hdmi_phy *phy = pll_get_phy(pll);
+	const struct hdmi_eliza_phy_pll_reg_cfg *cfg;
+	struct hdmi_eliza_phy_pll_reg_cfg cfg_calc = {};
+	int ret;
+	u32 val;
+
+	cfg = hdmi_pll_eliza_mpll_lut_decoder(rate);
+	if (!cfg) {
+		DRM_INFO("no valid mpll entry fall back to calculator");
+
+		ret = hdmi_eliza_pll_calculator(pll, rate, parent_rate, &cfg_calc);
+		if (ret) {
+			DRM_ERROR("PLL calculation failed for rate %lu\n", rate);
+			return ret;
+		}
+		cfg = &cfg_calc;
+	}
+
+	hdmi_phy_update_bits(phy, REG_HDMI_ELIZA_PHY_CLOCK_PATTERN_CONFIG_0, BIT(0), cfg->clk_pat);
+
+	hdmi_phy_update_bits(phy, REG_HDMI_ELIZA_PHY_MISC_CONTROL_2, GENMASK(6, 4), cfg->rxvcosel << 4);
+	hdmi_phy_update_bits(phy, REG_HDMI_ELIZA_PHY_MISC_CONTROL_1, GENMASK(7, 2), 0x11 << 2);
+
+	hdmi_phy_write(phy, REG_HDMI_ELIZA_PHY_MISC_CONTROL_0, 0);
+	hdmi_phy_write(phy, REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_10,
+		       cfg->cp_int_holder & 0xff);
+	hdmi_phy_write(phy, REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_12,
+		       cfg->cp_prop_holder & 0xff);
+
+	hdmi_phy_update_bits(phy, REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_0, BIT(0), BIT(0));
+	hdmi_phy_write(phy, REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_2,
+		       cfg->multiplier & 0xff);
+	hdmi_phy_write(phy, REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_3,
+		       (cfg->multiplier >> 8) & 0xff);
+
+	hdmi_phy_update_bits(phy, REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_0, BIT(2), BIT(2));
+	hdmi_phy_write(phy, REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_6, cfg->quotient & 0xff);
+	hdmi_phy_write(phy, REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_7,
+		       (cfg->quotient >> 8) & 0xff);
+	hdmi_phy_write(phy, REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_8, cfg->remainder & 0xff);
+	hdmi_phy_write(phy, REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_9,
+		       (cfg->remainder >> 8) & 0xff);
+	hdmi_phy_write(phy, REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_4, cfg->denominator & 0xff);
+	hdmi_phy_write(phy, REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_5,
+		       (cfg->denominator >> 8) & 0xff);
+	hdmi_phy_write(phy, REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_1,
+		       cfg->tx_clk_div & 0x7);
+	hdmi_phy_write(phy, REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_14, 0x82);
+
+	val = hdmi_phy_read(phy, REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_0);
+	val &= ~BIT(6);
+	val &= ~(0x3 << 3);
+	val |= (cfg->vco_freq & 0x3) << 3;
+	hdmi_phy_write(phy, REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_0, val);
+
+	/*
+	 * Ensure that vco configuration gets flushed to hardware before
+	 * enabling the PLL
+	 */
+	wmb();
+
+	pll->rate = rate;
+
+	return 0;
+}
+
+static int hdmi_eliza_pll_set_clk_rate(struct clk_hw *hw, unsigned long rate,
+				       unsigned long parent_rate)
+{
+	struct hdmi_pll_eliza *pll = hw_clk_to_pll(hw);
+
+	return hdmi_eliza_pll_configure_pll(pll, rate, parent_rate);
+};
+
+static int hdmi_eliza_pll_prepare(struct clk_hw *hw)
+{
+	struct hdmi_pll_eliza *pll = hw_clk_to_pll(hw);
+	struct hdmi_phy *phy = pll_get_phy(pll);
+	unsigned long rate;
+	int ret;
+
+	/* PHY deinit/init resets the PLL registers and invalidates pll->rate */
+	if (!pll->rate) {
+		rate = clk_hw_get_rate(hw);
+		if (rate) {
+			ret = hdmi_eliza_pll_configure_pll(pll, rate,
+							   clk_hw_get_rate(clk_hw_get_parent(hw)));
+			if (ret)
+				return ret;
+		}
+	}
+
+	hdmi_phy_update_bits(phy, REG_HDMI_ELIZA_PHY_CLOCK_PATTERN_CONFIG_0, BIT(1), BIT(1));
+
+	/*
+	 * This Synopsys PLL does not have a PLL lock-like register, thus there
+	 * is no way to tell when the PLL actually locked.
+	 * Returning now, would lead to stuck pclk or iface RCG clocks at off
+	 * (disp_cc_mdss_hdmi_pclk_clk status stuck at 'off'),
+	 * thus obviously the professional solution is to delay.
+	 * 8 ms was figured out during tests, not based on any datasheet.
+	 */
+	msleep(8);
+
+	return 0;
+}
+
+static int hdmi_eliza_pll_determine_rate(struct clk_hw *hw,
+					struct clk_rate_request *req)
+{
+	req->rate = clamp_t(unsigned long, req->rate, HDMI_PLL_MIN_FREQ, HDMI_PLL_MAX_FREQ);
+
+	return 0;
+}
+
+static u64 hdmi_eliza_pll_vco_freq(u64 ref_clk_hz, u32 multiplier, u32 frac_quot,
+				   u32 frac_rem, u32 frac_den)
+{
+	u64 num;
+	u64 den;
+
+	num = 32ULL * 65536ULL * frac_den +
+		(u64)multiplier * 65536ULL * frac_den +
+		2ULL * ((u64)frac_quot * frac_den + frac_rem);
+
+	den = 2ULL * 65536ULL * frac_den;
+
+	return mul_u64_u64_div_u64(ref_clk_hz, num, den);
+}
+
+static u32 hdmi_eliza_pll_read_u16(struct hdmi_phy *phy, u32 reg_lsb, u32 reg_msb)
+{
+	return (hdmi_phy_read(phy, reg_msb) & 0xff) << 8 |
+	       (hdmi_phy_read(phy, reg_lsb) & 0xff);
+}
+
+static unsigned long hdmi_eliza_pll_recalc_rate(struct clk_hw *hw,
+					       unsigned long parent_rate)
+{
+	struct hdmi_pll_eliza *pll = hw_clk_to_pll(hw);
+	struct hdmi_phy *phy = pll_get_phy(pll);
+	u32 multiplier, quotient, remainder, denominator, tx_clk_div;
+	u64 rate;
+
+	multiplier = hdmi_eliza_pll_read_u16(phy, REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_2,
+					     REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_3);
+	quotient = hdmi_eliza_pll_read_u16(phy, REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_6,
+					   REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_7);
+	remainder = hdmi_eliza_pll_read_u16(phy, REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_8,
+					    REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_9);
+	denominator = hdmi_eliza_pll_read_u16(phy, REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_4,
+					      REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_5);
+	tx_clk_div = hdmi_phy_read(phy, REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_1) & 0x7;
+
+	if (!denominator)
+		return 0;
+
+	rate = hdmi_eliza_pll_vco_freq(REF_CLK_HZ, multiplier, quotient,
+				       remainder, denominator);
+
+	/* rate = vco_freq * 2 / (10 * 2^tx_clk_div) */
+	rate *= 2;
+	do_div(rate, 10);
+	rate >>= tx_clk_div;
+
+	return rate;
+}
+
+static void hdmi_eliza_pll_unprepare(struct clk_hw *hw)
+{
+	struct hdmi_pll_eliza *pll = hw_clk_to_pll(hw);
+	struct hdmi_phy *phy = pll_get_phy(pll);
+
+	hdmi_phy_update_bits(phy, REG_HDMI_ELIZA_PHY_CLOCK_PATTERN_CONFIG_0, BIT(1), 0);
+}
+
+static const struct clk_ops hdmi_eliza_pll_ops = {
+	.set_rate = hdmi_eliza_pll_set_clk_rate,
+	.determine_rate = hdmi_eliza_pll_determine_rate,
+	.recalc_rate = hdmi_eliza_pll_recalc_rate,
+	.prepare = hdmi_eliza_pll_prepare,
+	.unprepare = hdmi_eliza_pll_unprepare,
+};
+
+static const struct clk_init_data pll_init = {
+	.name = "hdmipll",
+	.ops = &hdmi_eliza_pll_ops,
+	.parent_data = (const struct clk_parent_data[]) {
+		{ .fw_name = "xo", .name = "xo_board" },
+	},
+	.num_parents = 1,
+};
+
+int msm_hdmi_pll_eliza_init(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct hdmi_phy *phy = platform_get_drvdata(pdev);
+	struct hdmi_pll_eliza *pll;
+	int ret;
+
+	pll = devm_kzalloc(dev, sizeof(*pll), GFP_KERNEL);
+	if (!pll)
+		return -ENOMEM;
+
+	pll->dev = dev;
+	pll->clk_hw.init = &pll_init;
+	phy->pll_hw = &pll->clk_hw;
+
+	ret = devm_clk_hw_register(dev, &pll->clk_hw);
+	if (ret) {
+		DRM_DEV_ERROR(dev, "failed to register pll clock\n");
+		return ret;
+	}
+
+	ret = devm_of_clk_add_hw_provider(dev, of_clk_hw_simple_get, &pll->clk_hw);
+	if (ret) {
+		DRM_DEV_ERROR(dev, "failed to register clk provider: %d\n", ret);
+		return ret;
+	}
+
+	return 0;
+}
+
+static const char * const hdmi_phy_eliza_clk_names[] = {
+	"iface",
+	"ref",
+	"xo",
+};
+
+static void hdmi_eliza_phy_txn_write(struct hdmi_phy *phy, u32 reg, u32 value)
+{
+	const int phy_txn_offset = REG_HDMI_ELIZA_PHY_TX1_CONTROL_0 - REG_HDMI_ELIZA_PHY_TX0_CONTROL_0;
+	int i;
+
+	for (i = 0; i < HDMI_PHY_TXN_CONTROL; i++)
+		hdmi_phy_write(phy, reg + i * phy_txn_offset, value);
+}
+
+static void hdmi_eliza_phy_txn_update(struct hdmi_phy *phy, u32 reg, u32 mask, u32 value)
+{
+	const int phy_txn_offset = REG_HDMI_ELIZA_PHY_TX1_CONTROL_0 - REG_HDMI_ELIZA_PHY_TX0_CONTROL_0;
+	int i;
+
+	for (i = 0; i < HDMI_PHY_TXN_CONTROL; i++)
+		hdmi_phy_update_bits(phy, reg + i * phy_txn_offset, mask, value);
+}
+
+static void hdmi_eliza_phy_configure(struct hdmi_phy *phy)
+{
+	hdmi_eliza_phy_txn_update(phy, REG_HDMI_ELIZA_PHY_TX0_CONTROL_8, BIT(2), BIT(2));
+	hdmi_phy_update_bits(phy, REG_HDMI_ELIZA_PHY_TX_COMMON_CONTROL_0, BIT(0), BIT(0));
+
+	usleep_range(5, 5000);
+
+	hdmi_phy_update_bits(phy, REG_HDMI_ELIZA_PHY_REFCLK_CONTROL_0, BIT(0), BIT(0));
+	hdmi_phy_update_bits(phy, REG_HDMI_ELIZA_PHY_REFCLK_CONTROL_1, GENMASK(2, 0), 0x1);
+	/* Select MPLLB */
+	hdmi_phy_update_bits(phy, REG_HDMI_ELIZA_PHY_MISC_CONTROL_3, BIT(0), 0);
+
+	hdmi_phy_write(phy, REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_11, 0x18);
+	/*
+	 * MPLLB_CONTROL_12: missing in programming sequence, but present in
+	 * downstream
+	 */
+	hdmi_phy_write(phy, REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_12, 0x12);
+	hdmi_phy_write(phy, REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_13, 0x18);
+	hdmi_phy_update_bits(phy, REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_16, BIT(1), BIT(1));
+	/*
+	 * MISC_CONTROL_2: missing in programming sequence, but present in
+	 * downstream
+	 */
+	hdmi_phy_write(phy, REG_HDMI_ELIZA_PHY_MISC_CONTROL_2, 0x4d);
+}
+
+static void hdmi_eliza_phy_tx_lane_config(struct hdmi_phy *phy,
+					  unsigned long pixclock)
+{
+	const unsigned int bpp = 24;
+
+	/* Set BIT(3) for MPLLB and clear BIT(0) */
+	hdmi_eliza_phy_txn_update(phy, REG_HDMI_ELIZA_PHY_TX0_CONTROL_8, BIT(0) | BIT(3), BIT(3));
+	hdmi_eliza_phy_txn_update(phy, REG_HDMI_ELIZA_PHY_TX0_CONTROL_9, BIT(0) | BIT(1) | BIT(2), 0);
+	hdmi_eliza_phy_txn_update(phy, REG_HDMI_ELIZA_PHY_TX0_CONTROL_10, BIT(4) | BIT(5), BIT(4) | BIT(5));
+
+	hdmi_eliza_phy_txn_write(phy, REG_HDMI_ELIZA_PHY_TX0_CONTROL_7, 0);
+	hdmi_eliza_phy_txn_write(phy, REG_HDMI_ELIZA_PHY_TX0_CONTROL_6, 0);
+	hdmi_eliza_phy_txn_write(phy, REG_HDMI_ELIZA_PHY_TX0_CONTROL_5, 0x3e);
+
+	hdmi_eliza_phy_txn_update(phy, REG_HDMI_ELIZA_PHY_TX0_CONTROL_10, BIT(3), 0);
+
+	if ((u64)pixclock * bpp >= HDMI_PHY_MAX_BIT_RATE)
+		hdmi_phy_update_bits(phy, REG_HDMI_ELIZA_PHY_TX_COMMON_CONTROL_0, BIT(2), 0);
+	else
+		hdmi_phy_update_bits(phy, REG_HDMI_ELIZA_PHY_TX_COMMON_CONTROL_0, BIT(2), BIT(2));
+
+	hdmi_eliza_phy_txn_update(phy, REG_HDMI_ELIZA_PHY_TX0_CONTROL_9, BIT(3) | BIT(4), BIT(3) | BIT(4));
+}
+
+static void hdmi_eliza_phy_disable_hstx_reset(struct hdmi_phy *phy)
+{
+	hdmi_eliza_phy_txn_write(phy, REG_HDMI_ELIZA_PHY_TX0_CONTROL_0, 0);
+
+	hdmi_phy_write(phy, REG_HDMI_ELIZA_PHY_RX1_CONFIG_15, 0);
+	hdmi_phy_write(phy, REG_HDMI_ELIZA_PHY_RX2_CONFIG_15, 0);
+	hdmi_phy_write(phy, REG_HDMI_ELIZA_PHY_REXT_CONTROL_2, 0);
+}
+
+static int hdmi_eliza_phy_ready_poll(struct hdmi_phy *phy, u32 reg, u32 mask, u32 val)
+{
+	u32 state;
+	const u32 sleep_us = 2000;
+	const u32 timeout_us = 3000000;
+
+	if (readl_poll_timeout((phy->mmio + reg), state, ((state & mask) == val),
+			       sleep_us, timeout_us)) {
+		DRM_ERROR("poll timeout, reg: 0x%x status=0x%x", reg, state);
+
+		return -ETIMEDOUT;
+	}
+
+	return 0;
+}
+
+static int hdmi_eliza_phy_tx_ready_poll(struct hdmi_phy *phy)
+{
+	const int phy_txn_offset = REG_HDMI_ELIZA_PHY_TX1_CONTROL_0 - REG_HDMI_ELIZA_PHY_TX0_CONTROL_0;
+	int ret = 0;
+
+	/* Poll until TXn_ACK==0, downstream is wrong here */
+	for (int i = 0; i < HDMI_PHY_TXN_CONTROL; i++) {
+		ret |= hdmi_eliza_phy_ready_poll(phy,
+						 REG_HDMI_ELIZA_PHY_TX0_CONTROL_2 + i * phy_txn_offset,
+						 BIT(0), 0x0);
+		if (ret)
+			break;
+	}
+
+	return ret;
+}
+
+static int hdmi_eliza_phy_sram_init(struct hdmi_phy *phy)
+{
+	int ret;
+
+	ret = hdmi_eliza_phy_ready_poll(phy, REG_HDMI_ELIZA_PHY_SRAM_CONTROL_1, BIT(0), BIT(0));
+	if (ret)
+		return ret;
+
+	hdmi_phy_write(phy, REG_HDMI_ELIZA_PHY_CR_ADDRESS_LSB, 0x3);
+	hdmi_phy_write(phy, REG_HDMI_ELIZA_PHY_CR_ADDRESS_MSB, 0xe0);
+	hdmi_phy_write(phy, REG_HDMI_ELIZA_PHY_CR_WRDATA_LSB, 0x18);
+	hdmi_phy_write(phy, REG_HDMI_ELIZA_PHY_CR_WRDATA_MSB, 0);
+	hdmi_phy_write(phy, REG_HDMI_ELIZA_PHY_CR_ACCESS_CMD, 0x3);
+	ndelay(400);
+	hdmi_phy_write(phy, REG_HDMI_ELIZA_PHY_CR_ACCESS_CMD, 0);
+	hdmi_phy_write(phy, REG_HDMI_ELIZA_PHY_CR_ADDRESS_LSB, 0x5);
+	hdmi_phy_write(phy, REG_HDMI_ELIZA_PHY_CR_ADDRESS_MSB, 0x90);
+	hdmi_phy_write(phy, REG_HDMI_ELIZA_PHY_CR_WRDATA_LSB, 0xc);
+	hdmi_phy_write(phy, REG_HDMI_ELIZA_PHY_CR_WRDATA_MSB, 0);
+	hdmi_phy_write(phy, REG_HDMI_ELIZA_PHY_CR_ACCESS_CMD, 0x3);
+	ndelay(400);
+	hdmi_phy_write(phy, REG_HDMI_ELIZA_PHY_CR_ACCESS_CMD, 0x0);
+	hdmi_phy_write(phy, REG_HDMI_ELIZA_PHY_MISC_CONTROL_0, 0x7);
+	hdmi_phy_write(phy, REG_HDMI_ELIZA_PHY_CR_ADDRESS_LSB, 0x1a);
+	hdmi_phy_write(phy, REG_HDMI_ELIZA_PHY_CR_ADDRESS_MSB, 0xe0);
+	hdmi_phy_write(phy, REG_HDMI_ELIZA_PHY_CR_WRDATA_LSB, 0xa0);
+	hdmi_phy_write(phy, REG_HDMI_ELIZA_PHY_CR_WRDATA_MSB, 0);
+	hdmi_phy_write(phy, REG_HDMI_ELIZA_PHY_CR_ACCESS_CMD, 0x3);
+	ndelay(400);
+	hdmi_phy_write(phy, REG_HDMI_ELIZA_PHY_CR_ACCESS_CMD, 0);
+
+	hdmi_phy_update_bits(phy, REG_HDMI_ELIZA_PHY_SRAM_CONTROL_0,
+			     BIT(1), BIT(1));
+
+	return 0;
+}
+
+static void hdmi_eliza_phy_init(struct hdmi_phy *phy,
+				   unsigned long pixclock)
+{
+
+	/* pa_iso_disable() */
+	hdmi_phy_update_bits(phy, REG_HDMI_ELIZA_PHY_MISC_CONTROL_3,
+			     BIT(1) | BIT(2) | BIT(3), 0);
+
+	/* sw_reset() */
+	hdmi_phy_write(phy, REG_HDMI_ELIZA_PHY_RESET_CONTROL_0, 0x1);
+
+	/* assert_tx_lane_reset() */
+	hdmi_eliza_phy_txn_update(phy, REG_HDMI_ELIZA_PHY_TX0_CONTROL_9, BIT(5), BIT(5));
+
+	/* phy_init_config() */
+	hdmi_eliza_phy_configure(phy);
+
+	hdmi_eliza_phy_tx_lane_config(phy, pixclock);
+
+	/* sram_mode() (with SRAM init) */
+	hdmi_phy_update_bits(phy, REG_HDMI_ELIZA_PHY_SRAM_CONTROL_0,
+			     BIT(0) | BIT(1), 0);
+	/* qcsram_init() */
+	hdmi_phy_write(phy, REG_HDMI_ELIZA_PHY_QCSRAM_CONFIG_3, BIT(0));
+	usleep_range(5, 5000);
+	hdmi_phy_write(phy, REG_HDMI_ELIZA_PHY_QCSRAM_CONFIG_3, 0);
+
+	/* deassert_tx_lane_reset() */
+	hdmi_eliza_phy_txn_update(phy, REG_HDMI_ELIZA_PHY_TX0_CONTROL_9, BIT(5), 0);
+
+	hdmi_eliza_phy_disable_hstx_reset(phy);
+	hdmi_phy_write(phy, REG_HDMI_ELIZA_PHY_RESET_CONTROL_0, 0);
+
+	if (hdmi_eliza_phy_sram_init(phy))
+		return;
+
+	if (hdmi_eliza_phy_tx_ready_poll(phy))
+		return;
+};
+
+static void hdmi_eliza_phy_powerup(struct hdmi_phy *phy,
+				   unsigned long pixclock)
+{
+	hdmi_phy_update_bits(phy, REG_HDMI_ELIZA_PHY_TX_COMMON_CONTROL_0, BIT(1), BIT(1));
+}
+
+static void hdmi_eliza_phy_deinit(struct hdmi_phy *phy)
+{
+	struct hdmi_pll_eliza *pll = hw_clk_to_pll(phy->pll_hw);
+
+	/* PLL registers will be lost, so force re-programming them in prepare */
+	pll->rate = 0;
+
+	/* sw_reset() */
+	hdmi_phy_write(phy, REG_HDMI_ELIZA_PHY_RESET_CONTROL_0, 1);
+	hdmi_eliza_phy_txn_write(phy, REG_HDMI_ELIZA_PHY_TX0_CONTROL_0, 1);
+	/* assert_tx_lane_reset() */
+	hdmi_eliza_phy_txn_update(phy, REG_HDMI_ELIZA_PHY_TX0_CONTROL_9, BIT(5), BIT(5));
+	/* pa_iso_enable() */
+	hdmi_phy_update_bits(phy, REG_HDMI_ELIZA_PHY_MISC_CONTROL_3,
+			     BIT(1) | BIT(2) | BIT(3), BIT(1) | BIT(2) | BIT(3));
+}
+
+static void hdmi_eliza_phy_powerdown(struct hdmi_phy *phy)
+{
+	hdmi_phy_update_bits(phy, REG_HDMI_ELIZA_PHY_TX_COMMON_CONTROL_0, BIT(1), 0);
+}
+
+const struct hdmi_phy_cfg msm_hdmi_phy_eliza_cfg = {
+	.type = MSM_HDMI_PHY_ELIZA,
+	.init = hdmi_eliza_phy_init,
+	.deinit = hdmi_eliza_phy_deinit,
+	.powerup = hdmi_eliza_phy_powerup,
+	.powerdown = hdmi_eliza_phy_powerdown,
+	.clk_names = hdmi_phy_eliza_clk_names,
+	.num_clks = ARRAY_SIZE(hdmi_phy_eliza_clk_names),
+	.num_mmio = 1,
+};
diff --git a/drivers/gpu/drm/msm/registers/display/hdmi.xml b/drivers/gpu/drm/msm/registers/display/hdmi.xml
index 0ebb96297dae..4afc36fef172 100644
--- a/drivers/gpu/drm/msm/registers/display/hdmi.xml
+++ b/drivers/gpu/drm/msm/registers/display/hdmi.xml
@@ -1101,4 +1101,144 @@ xsi:schemaLocation="https://gitlab.freedesktop.org/freedreno/ rules-fd.xsd">
 	<reg32 offset="0x002C" name="LANE_MODE"/>
 </domain>
 
+<domain name="HDMI_ELIZA_PHY" width="32">
+	<reg32 offset="0x0014" name="RESET_CONTROL_0"/>
+	<reg32 offset="0x0018" name="MISC_CONTROL_0"/>
+	<reg32 offset="0x001c" name="MISC_CONTROL_1"/>
+	<reg32 offset="0x0020" name="MISC_CONTROL_2"/>
+	<reg32 offset="0x0024" name="MISC_CONTROL_3"/>
+	<reg32 offset="0x0028" name="SRAM_CONTROL_0"/>
+	<reg32 offset="0x002c" name="SRAM_CONTROL_1"/>
+	<reg32 offset="0x0038" name="CR_ACCESS_CMD"/>
+	<reg32 offset="0x0040" name="CR_ADDRESS_LSB"/>
+	<reg32 offset="0x0044" name="CR_ADDRESS_MSB"/>
+	<reg32 offset="0x0048" name="CR_WRDATA_LSB"/>
+	<reg32 offset="0x004c" name="CR_WRDATA_MSB"/>
+
+	<reg32 offset="0x0060" name="REXT_CONTROL_2"/>
+	<reg32 offset="0x006c" name="REFCLK_CONTROL_0"/>
+	<reg32 offset="0x0070" name="REFCLK_CONTROL_1"/>
+	<reg32 offset="0x0074" name="REFCLK_CONTROL_2"/>
+
+	<reg32 offset="0x0078" name="MPLLA_CONTROL_0"/>
+	<reg32 offset="0x007c" name="MPLLA_CONTROL_1"/>
+	<reg32 offset="0x0080" name="MPLLA_CONTROL_2"/>
+	<reg32 offset="0x0084" name="MPLLA_CONTROL_3"/>
+	<reg32 offset="0x0088" name="MPLLA_CONTROL_4"/>
+	<reg32 offset="0x008c" name="MPLLA_CONTROL_5"/>
+	<reg32 offset="0x0090" name="MPLLA_CONTROL_6"/>
+	<reg32 offset="0x0094" name="MPLLA_CONTROL_7"/>
+	<reg32 offset="0x0098" name="MPLLA_CONTROL_8"/>
+	<reg32 offset="0x009c" name="MPLLA_CONTROL_9"/>
+	<reg32 offset="0x00a0" name="MPLLA_CONTROL_10"/>
+	<reg32 offset="0x00a4" name="MPLLA_CONTROL_11"/>
+	<reg32 offset="0x00a8" name="MPLLA_CONTROL_12"/>
+	<reg32 offset="0x00ac" name="MPLLA_CONTROL_13"/>
+	<reg32 offset="0x00b0" name="MPLLA_CONTROL_14"/>
+	<reg32 offset="0x00b4" name="MPLLA_CONTROL_15"/>
+	<reg32 offset="0x00b8" name="MPLLA_CONTROL_16"/>
+	<reg32 offset="0x00bc" name="MPLLA_CONTROL_17"/>
+	<reg32 offset="0x00c0" name="MPLLA_CONTROL_18"/>
+	<reg32 offset="0x00c4" name="MPLLA_CONTROL_19"/>
+	<reg32 offset="0x00c8" name="MPLLA_CONTROL_20"/>
+	<reg32 offset="0x00cc" name="MPLLA_CONTROL_21"/>
+	<reg32 offset="0x00d0" name="MPLLA_CONTROL_22"/>
+	<reg32 offset="0x00d4" name="MPLLA_CONTROL_23"/>
+	<reg32 offset="0x00d8" name="MPLLA_CONTROL_24"/>
+
+	<reg32 offset="0x00dc" name="MPLLB_CONTROL_0"/>
+	<reg32 offset="0x00e0" name="MPLLB_CONTROL_1"/>
+	<reg32 offset="0x00e4" name="MPLLB_CONTROL_2"/>
+	<reg32 offset="0x00e8" name="MPLLB_CONTROL_3"/>
+	<reg32 offset="0x00ec" name="MPLLB_CONTROL_4"/>
+	<reg32 offset="0x00f0" name="MPLLB_CONTROL_5"/>
+	<reg32 offset="0x00f4" name="MPLLB_CONTROL_6"/>
+	<reg32 offset="0x00f8" name="MPLLB_CONTROL_7"/>
+	<reg32 offset="0x00fc" name="MPLLB_CONTROL_8"/>
+	<reg32 offset="0x0100" name="MPLLB_CONTROL_9"/>
+	<reg32 offset="0x0104" name="MPLLB_CONTROL_10"/>
+	<reg32 offset="0x0108" name="MPLLB_CONTROL_11"/>
+	<reg32 offset="0x010c" name="MPLLB_CONTROL_12"/>
+	<reg32 offset="0x0110" name="MPLLB_CONTROL_13"/>
+	<reg32 offset="0x0114" name="MPLLB_CONTROL_14"/>
+	<reg32 offset="0x0118" name="MPLLB_CONTROL_15"/>
+	<reg32 offset="0x011c" name="MPLLB_CONTROL_16"/>
+	<reg32 offset="0x0120" name="MPLLB_CONTROL_17"/>
+	<reg32 offset="0x0124" name="MPLLB_CONTROL_18"/>
+	<reg32 offset="0x0128" name="MPLLB_CONTROL_19"/>
+	<reg32 offset="0x012c" name="MPLLB_CONTROL_20"/>
+	<reg32 offset="0x0130" name="MPLLB_CONTROL_21"/>
+	<reg32 offset="0x0134" name="MPLLB_CONTROL_22"/>
+	<reg32 offset="0x0138" name="MPLLB_CONTROL_23"/>
+	<reg32 offset="0x013c" name="MPLLB_CONTROL_24"/>
+
+	<reg32 offset="0x0140" name="TX_COMMON_CONTROL_0"/>
+	<reg32 offset="0x0144" name="TX_COMMON_CONTROL_1"/>
+
+	<reg32 offset="0x0148" name="TX0_CONTROL_0"/>
+	<reg32 offset="0x014c" name="TX0_CONTROL_1"/>
+	<reg32 offset="0x0150" name="TX0_CONTROL_2"/>
+	<reg32 offset="0x0154" name="TX0_CONTROL_3"/>
+	<reg32 offset="0x0158" name="TX0_CONTROL_4"/>
+	<reg32 offset="0x015c" name="TX0_CONTROL_5"/>
+	<reg32 offset="0x0160" name="TX0_CONTROL_6"/>
+	<reg32 offset="0x0164" name="TX0_CONTROL_7"/>
+	<reg32 offset="0x0168" name="TX0_CONTROL_8"/>
+	<reg32 offset="0x016c" name="TX0_CONTROL_9"/>
+	<reg32 offset="0x0170" name="TX0_CONTROL_10"/>
+	<reg32 offset="0x0174" name="TX0_CONTROL_11"/>
+	<reg32 offset="0x0178" name="TX0_CONTROL_12"/>
+
+	<reg32 offset="0x017c" name="TX1_CONTROL_0"/>
+	<reg32 offset="0x0180" name="TX1_CONTROL_1"/>
+	<reg32 offset="0x0184" name="TX1_CONTROL_2"/>
+	<reg32 offset="0x0188" name="TX1_CONTROL_3"/>
+	<reg32 offset="0x018c" name="TX1_CONTROL_4"/>
+	<reg32 offset="0x0190" name="TX1_CONTROL_5"/>
+	<reg32 offset="0x0194" name="TX1_CONTROL_6"/>
+	<reg32 offset="0x0198" name="TX1_CONTROL_7"/>
+	<reg32 offset="0x019c" name="TX1_CONTROL_8"/>
+	<reg32 offset="0x01a0" name="TX1_CONTROL_9"/>
+	<reg32 offset="0x01a4" name="TX1_CONTROL_10"/>
+	<reg32 offset="0x01a8" name="TX1_CONTROL_11"/>
+	<reg32 offset="0x01ac" name="TX1_CONTROL_12"/>
+
+	<reg32 offset="0x01b0" name="TX2_CONTROL_0"/>
+	<reg32 offset="0x01b4" name="TX2_CONTROL_1"/>
+	<reg32 offset="0x01b8" name="TX2_CONTROL_2"/>
+	<reg32 offset="0x01bc" name="TX2_CONTROL_3"/>
+	<reg32 offset="0x01c0" name="TX2_CONTROL_4"/>
+	<reg32 offset="0x01c4" name="TX2_CONTROL_5"/>
+	<reg32 offset="0x01c8" name="TX2_CONTROL_6"/>
+	<reg32 offset="0x01cc" name="TX2_CONTROL_7"/>
+	<reg32 offset="0x01d0" name="TX2_CONTROL_8"/>
+	<reg32 offset="0x01d4" name="TX2_CONTROL_9"/>
+	<reg32 offset="0x01d8" name="TX2_CONTROL_10"/>
+	<reg32 offset="0x01dc" name="TX2_CONTROL_11"/>
+	<reg32 offset="0x01e0" name="TX2_CONTROL_12"/>
+
+	<reg32 offset="0x01e4" name="TX3_CONTROL_0"/>
+	<reg32 offset="0x01e8" name="TX3_CONTROL_1"/>
+	<reg32 offset="0x01ec" name="TX3_CONTROL_2"/>
+	<reg32 offset="0x01f0" name="TX3_CONTROL_3"/>
+	<reg32 offset="0x01f4" name="TX3_CONTROL_4"/>
+	<reg32 offset="0x01f8" name="TX3_CONTROL_5"/>
+	<reg32 offset="0x01fc" name="TX3_CONTROL_6"/>
+	<reg32 offset="0x0200" name="TX3_CONTROL_7"/>
+	<reg32 offset="0x0204" name="TX3_CONTROL_8"/>
+	<reg32 offset="0x0208" name="TX3_CONTROL_9"/>
+	<reg32 offset="0x020c" name="TX3_CONTROL_10"/>
+	<reg32 offset="0x0210" name="TX3_CONTROL_11"/>
+	<reg32 offset="0x0214" name="TX3_CONTROL_12"/>
+
+	<reg32 offset="0x0218" name="QCSRAM_CONFIG_0"/>
+	<reg32 offset="0x021c" name="QCSRAM_CONFIG_1"/>
+	<reg32 offset="0x0220" name="QCSRAM_CONFIG_2"/>
+	<reg32 offset="0x0224" name="QCSRAM_CONFIG_3"/>
+	<reg32 offset="0x0228" name="CLOCK_PATTERN_CONFIG_0"/>
+
+	<reg32 offset="0x0270" name="RX1_CONFIG_15"/>
+	<reg32 offset="0x02b4" name="RX2_CONFIG_15"/>
+</domain>
+
 </database>

-- 
2.53.0

