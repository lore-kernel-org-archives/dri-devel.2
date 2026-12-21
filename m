Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAE7D606A33C
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 14:04:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jMT9XF1R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WzP3mE/K
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 30A5010F684;
	Mon, 21 Dec 2026 14:04:18 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 866AF10F670
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 14:03:55 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLBV2qj3247259
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 14:03:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 /ZZk8BqadcVRAzetqjUKFWDH2Ne/syEJ7SW/bUz2gq0=; b=jMT9XF1R5egcbibR
 2KXkBSwwBTPsnm8e27tA8NKwn4ku4Y9NLgXR58gXhJsFpcFTJyn2iOBlvD1JRoiD
 H81peotQZk50SyakCRlYSso10K53r79t4GsiKfjGCtOWzXrea6pErT61FM3vhMqj
 GHhqRiok5P8mYmpJWpvJZH5KDP3Bfll5RfWX0u/GnX2wUM6Ac4pjLaZ6LsCxtPrn
 JoTe9jcdA9Nkr2t/klPMzwrLGrfToZG7tbvfu3AEOdJJIXWD8sgTdU2iH2qOQtUa
 +SsEdZ2GxKS6Sa5HeUToJSKno00aRoEAEmJDalvL/lkKQKIjgPPb8b3EeZ8Qkgik
 fkezIg==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com
 [209.85.221.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy189fsf-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 14:03:54 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id
 71dfb90a1353d-5f1d8210653so471779e0c.2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 06:03:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797861834; x=1798466634;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/ZZk8BqadcVRAzetqjUKFWDH2Ne/syEJ7SW/bUz2gq0=;
 b=WzP3mE/KKBc8QpqNQnmNv3/sLLdIIwa+g5+p3IyLtZOlzEhJizIUspms8TjnaUM2AA
 z8HxoeNJatoaucOPJM6bniFWbjPrFmUOADrQSiMpwnm54o+SgBU2C6KkS2B5bF2crnQB
 /FWZ9QJx80nV7e/H4iySo2B4datcDU/7tErAxnJA4sfkaIJ8TyWt2VMncfsZC7yhGI0K
 /3pL6bZ52/NYoyKuqFXOVII1GWDqTlLt8GNglB6bKf1hofwllQbbDEEVPusfOXMQkIoL
 WHt22vHmFD0rWWhVvTOYB6RZVtxZkPhSqJjh8W4AGqjB4G9CSKBDJcIdn0A/IBU2dxop
 HWDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797861834; x=1798466634;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/ZZk8BqadcVRAzetqjUKFWDH2Ne/syEJ7SW/bUz2gq0=;
 b=ZNRiL29d7RSEEKIK8kMuUKHYrCyXhxYVN4ilrgHsPDtdMKBsiHSQ3Xz2C6D6GxiE0K
 Wr7NbxpR/XXzf4DfeqABslo70kRHpzpUBVccueiwznqXmf+OGAziph+4ZxXKWG1yl/ii
 mbjFS2dBdB7TQGixvy+qXYZTEA3GhFkHNPDDYUEiOgB10FHbZwUW8ok95bbjqRpbmqTO
 FZ4yBLmJkHPrzSJ5XENARHXKnezhC6D5E7w1sibkbMydmbAg1a2jtKI2CXkMtZMRwCWJ
 g8RU/vr1S/oqAMAFtFH6XVja8OtBUv4BAGXfN8DWAfynW4Ir/6n3DpiNPuIYZLAsnqnJ
 pGTA==
X-Forwarded-Encrypted: i=1;
 AL+hErHmgYgRKS6SlkkAQTiea23I9xLCwL5cSQ9Bwh/GBhh1qyAe8kMcGlgzlTeHp/UjhqMMOqV9/o1g9mo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHPIAlVi7ZaxVOE0ZX6LU8N+ap+tjFOw8n02UE2DKgZn4mFchTp
 2N17Vu1uBKm2qH7OALO1sSvbRSXuptmZpFR1l63BnoHxt2rkhiUgH5jAYDRprKqkfNe8y2SkMPw
 UOfT+juoMl9QwGd4Z1rujEKp+j7T5WZmvEPdCHVrJygG4K23n/kA4MuLQ2Q/p06HT6b6+vPA=
X-Gm-Gg: AZFdTZcJ6H8FA5qW/tTMuMtUrhKOiM8BdPz+o0OdjGGO95R3w/b2k6IsaxsWXgSXmQz
 yNYkPxFCytCLI6I3G7WdhNN6k0WMHko35M2YLBTcAXgw/P+fqVrZxFHxOpkmfKVJvaP6AvJE4JC
 wLx++mfa28+W1NhJwd1dGe01V5DzpUz5k8eZuGwNh5XZqVqcXV+ogX7jogscZBt9swkrIVoN1zn
 FB9qa6OIeiXbJ71W0nXVODyPxLe0rUL87g8VQ2Qte3DnRw3e/L+lZRo17JsCE1PpVSwfkTUgA0A
 CczzGtAydxnrLKzxrsR75QB5kfVF3dbWXRJCmn837w5MKWh06fRig8Vz1KOs/a18+dvU/Pg+yXJ
 2eFbrZnDIaYldjNx/9+djEjNwjHdkwVAvUWiwMPY+j8N7PaFKwc1AYae1fgTWbQGTjBxXIALoW4
 myBE0rxw==
X-Received: by 2002:a05:6122:490d:b0:5f1:c90c:6d08 with SMTP id
 71dfb90a1353d-5f1d8879808mr1866506e0c.2.1797861833691; 
 Mon, 21 Dec 2026 06:03:53 -0800 (PST)
X-Received: by 2002:a05:6122:490d:b0:5f1:c90c:6d08 with SMTP id
 71dfb90a1353d-5f1d8879808mr1866463e0c.2.1797861833067; 
 Mon, 21 Dec 2026 06:03:53 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:de8f:de25:7769:b324])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5cb184sm171842066b.29.2026.12.21.06.03.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 06:03:51 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:03:29 +0100
Subject: [PATCH v3 4/9] drm/msm/hdmi: Split PHY init from power up
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-drm-msm-hdmi-eliza-v3-4-cc003c7f5175@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5774;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=h/Qzod2oISo3eMFyUEVjUWuSk5Bal2UK1RQct++sfC0=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKTHApWehI2pxIowDLcM6wYHqBTqMLWOeCUAlJ
 cl1J62aPxiJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaykxwAAKCRDBN2bmhouD
 1xp3EACEDAcWQP9PlpUemeF7XZdniRx2srT2AuOi4qY/Ij6cKGH3FdPbbvZPTgT7rzau8iG7TBf
 GF/07YIsDTsGyuckdv/Tt55PypmsTUqJFPUHAGZ1Ll632xZM0nX+UhlctqMIjTPEstCDiu6DPgh
 SqdHmNyQEgUQK8yH6a25r4cli+U0ocMtUD43NnuBFlGHRyHNNGdFHC3NPN//api+MBWLUs1OWCt
 7nlXMF6Ub/mmW8ETxr+kp2OSEBWmWKqkCZMs/LzWOEanfVvQgkmA9Szg/wZ2a9JqKnVnrTQ9+FB
 JEa8xu8NRYz4jdEKKCDlERt72igDBQLVsv2rdkhAKhBYx1Mwf3MLlRF2/OVunIq5lHMkxuDX4A5
 9KnhGKMerTGY90oy+HquhooPEIL3vwWzKEwdFEnrOxFnUfHgq5LE2oJLBZhkx5wRpxuvoEyJHEI
 8l/vlgW2Ju8OJUj31jhyIg7aBFaInW0CTkm2j3sWCB9BVJIwAU9spUJO7jUQBtEpDhPfU1TNEvt
 rew297HUk+alp0KMvUrkTeAlWmZGbKwDLcHOo9gjQRRqm5nnsc6Nvn2tRhupzQ8OxDeeSJ9DE8p
 G3zTxiBJzOKJ8F1t/uCDsBqyxVW5OJq3BWAci444WYCQusY4uCAXlQGjj17x9XGkUO94fgtCxss
 ASBARMD3waTgJ1w==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-GUID: 0oZ_kdh9iS5rYX6U9RHM8q2vxwIBc7PU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX7qQbD9cLkwdm
 PSWLyS45E3Q6Pm+QPYM8C80Hr6RETiwBFKwnMpZlElYT85U6Mxvaxr0+2Fwu9yNib2n2klkiJmC
 1fI7ivJYrkod1PGBzcQBHuYP7jOU4s0=
X-Authority-Analysis: v=2.4 cv=CK6/zhrD c=1 sm=1 tr=0 ts=6b2931cb cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=05d6VaHTnKNHruZ_zX4A:9 a=QEXdDO2ut3YA:10 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-ORIG-GUID: 0oZ_kdh9iS5rYX6U9RHM8q2vxwIBc7PU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX+Jl1zxx3nG8M
 FC9jw5X1FyLpukCXGKAdS+hum34tcpHSl0XARb22Dxz+jTtLLwWiKo/6zGLVH+SXln9LO7TKKFP
 ahMZMJhBeTo3N9kYqgV/jwNVtulxU0iQxg2TcYonSAqttfw6JUIN2YUzOEBA6D9CB32fYmsnSzA
 K813QDSTwwXIeEKL7KckNXtK5N7Qvx2yeIO3CpPNjFEPNek3qwSw14Ur8s4I2MbTw6RyVOZmiFZ
 +N3PkAtU/b4pz/TOxmskJFnc7pv4YvxUN+oVh/2kWD31epMgFKE9yeTOx1pRRdjRgS8dzYQhube
 HuxWZniCiw1DjQl8svI7wK1DKnCDm6OW3LhPftYGhSgvHfVbO4A/KURNuuTTyHxfWtEz9Hmj0Un
 u4s2Q1zBcvqaZ1KCyI1VJru7E1BYSYbU0ydrgv1gzR9sIcCFTh0cu4GpnQML02towEf6c/qb14V
 efwxxh/QyNfm4TzFB6w==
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

Future Eliza SoC HDMI PHY and HDMI block require certain clock
operations, like reparenting pixclok to HDMI PHY PLL, once PHY is
initialized.  Similarly to what is happening on Qualcomm MSM DSI blocks
since SM8750.

Rework and split the HDMI msm_hdmi_power_on() into smaller steps:

1. Leave untouched logic related to runtime PM (power on the domain).
   This is done only once, guarded by "if (hdmi->power_on) {" condition,

2. During every msm_hdmi_bridge_atomic_pre_enable(), initialize the HDMI
   PHY with new msm_hdmi_phy_init() as it was previously powered down.
   Currently no-op for all the PHYs,

3. Similarly, for every enable prepare and set rate of HDMI pixclock
   (extp_clk).  This will also reparent the pixclock to HDMI PHY PLL
   later and should happen after the HDMI PHY is initialized (point 2
   above).

Commit should have no practical impact on existing devices.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/hdmi/hdmi.h        |  4 ++++
 drivers/gpu/drm/msm/hdmi/hdmi_bridge.c | 43 +++++++++++++++++++++++++++-------
 drivers/gpu/drm/msm/hdmi/hdmi_phy.c    | 16 +++++++++++++
 3 files changed, 54 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/msm/hdmi/hdmi.h b/drivers/gpu/drm/msm/hdmi/hdmi.h
index 436d4f9fe346..306b988bca72 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi.h
+++ b/drivers/gpu/drm/msm/hdmi/hdmi.h
@@ -151,6 +151,8 @@ enum hdmi_phy_type {
 
 struct hdmi_phy_cfg {
 	enum hdmi_phy_type type;
+	void (*init)(struct hdmi_phy *phy, unsigned long pixclock);
+	void (*deinit)(struct hdmi_phy *phy);
 	void (*powerup)(struct hdmi_phy *phy, unsigned long pixclock);
 	void (*powerdown)(struct hdmi_phy *phy);
 	const char * const *reg_names;
@@ -186,6 +188,8 @@ static inline u32 hdmi_phy_read(struct hdmi_phy *phy, u32 reg)
 
 int msm_hdmi_phy_resource_enable(struct hdmi_phy *phy);
 void msm_hdmi_phy_resource_disable(struct hdmi_phy *phy);
+void msm_hdmi_phy_init(struct hdmi_phy *phy, unsigned long pixclock);
+void msm_hdmi_phy_deinit(struct hdmi_phy *phy);
 void msm_hdmi_phy_powerup(struct hdmi_phy *phy, unsigned long pixclock);
 void msm_hdmi_phy_powerdown(struct hdmi_phy *phy);
 void __init msm_hdmi_phy_driver_register(void);
diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
index 49587927e8a5..b5f31c9744c2 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
@@ -14,16 +14,20 @@
 #include "hdmi.h"
 
 static int msm_hdmi_power_on(struct drm_bridge *bridge)
+{
+	struct hdmi_bridge *hdmi_bridge = to_hdmi_bridge(bridge);
+	struct hdmi *hdmi = hdmi_bridge->hdmi;
+
+	return pm_runtime_resume_and_get(&hdmi->pdev->dev);
+}
+
+static int msm_hdmi_clk_prepare(struct drm_bridge *bridge)
 {
 	struct drm_device *dev = bridge->dev;
 	struct hdmi_bridge *hdmi_bridge = to_hdmi_bridge(bridge);
 	struct hdmi *hdmi = hdmi_bridge->hdmi;
 	int ret;
 
-	ret = pm_runtime_resume_and_get(&hdmi->pdev->dev);
-	if (ret)
-		return ret;
-
 	if (hdmi->extp_clk) {
 		DBG("pixclock: %lu", hdmi->pixclock);
 		ret = clk_set_rate(hdmi->extp_clk, hdmi->pixclock);
@@ -33,7 +37,6 @@ static int msm_hdmi_power_on(struct drm_bridge *bridge)
 		ret = clk_prepare_enable(hdmi->extp_clk);
 		if (ret) {
 			DRM_DEV_ERROR(dev->dev, "failed to enable extp clk: %d\n", ret);
-			pm_runtime_put(&hdmi->pdev->dev);
 			return ret;
 		}
 	}
@@ -51,10 +54,16 @@ static void power_off(struct drm_bridge *bridge)
 	 */
 	mdelay(16 + 4);
 
+	pm_runtime_put(&hdmi->pdev->dev);
+}
+
+static void msm_hdmi_clk_unprepare(struct drm_bridge *bridge)
+{
+	struct hdmi_bridge *hdmi_bridge = to_hdmi_bridge(bridge);
+	struct hdmi *hdmi = hdmi_bridge->hdmi;
+
 	if (hdmi->extp_clk)
 		clk_disable_unprepare(hdmi->extp_clk);
-
-	pm_runtime_put(&hdmi->pdev->dev);
 }
 
 #define AVI_IFRAME_LINE_NUMBER 1
@@ -303,6 +312,20 @@ static void msm_hdmi_bridge_atomic_pre_enable(struct drm_bridge *bridge,
 				msm_hdmi_phy_resource_disable(phy);
 				return;
 			}
+
+			msm_hdmi_phy_init(phy, hdmi->pixclock);
+			/*
+			 * Re-parent clocks and set rates once phy is properly
+			 * initialized.  OTOH, TX DATA on the phy should not be
+			 * enabled before clocks are configured.
+			 */
+			if (msm_hdmi_clk_prepare(bridge)) {
+				msm_hdmi_phy_deinit(phy);
+				pm_runtime_put(&hdmi->pdev->dev);
+				msm_hdmi_phy_resource_disable(phy);
+				return;
+			}
+
 			hdmi->power_on = true;
 		}
 	}
@@ -336,9 +359,11 @@ static void msm_hdmi_bridge_atomic_post_disable(struct drm_bridge *bridge,
 	mutex_lock(&hdmi->state_mutex);
 	msm_hdmi_set_mode(hdmi, hdmi->hpd_enabled);
 
-	msm_hdmi_phy_powerdown(phy);
-
 	if (hdmi->power_on) {
+		msm_hdmi_phy_powerdown(phy);
+		msm_hdmi_clk_unprepare(bridge);
+		msm_hdmi_phy_deinit(phy);
+
 		hdmi->power_on = false;
 		if (hdmi->connector->display_info.is_hdmi)
 			msm_hdmi_audio_update(hdmi);
diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_phy.c b/drivers/gpu/drm/msm/hdmi/hdmi_phy.c
index c805724dfda7..9a91151d7e4e 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi_phy.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi_phy.c
@@ -104,6 +104,22 @@ void msm_hdmi_phy_resource_disable(struct hdmi_phy *phy)
 	pm_runtime_put_sync(dev);
 }
 
+void msm_hdmi_phy_init(struct hdmi_phy *phy, unsigned long pixclock)
+{
+	if (!phy || !phy->cfg->init)
+		return;
+
+	phy->cfg->init(phy, pixclock);
+}
+
+void msm_hdmi_phy_deinit(struct hdmi_phy *phy)
+{
+	if (!phy || !phy->cfg->deinit)
+		return;
+
+	phy->cfg->deinit(phy);
+}
+
 void msm_hdmi_phy_powerup(struct hdmi_phy *phy, unsigned long pixclock)
 {
 	if (!phy || !phy->cfg->powerup)

-- 
2.53.0

