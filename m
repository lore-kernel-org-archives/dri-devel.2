Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71C18606A333
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 14:04:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o3p2jMo/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CCgaydMf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C220710F67E;
	Mon, 21 Dec 2026 14:04:15 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C23CD10F66D
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 14:03:54 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLBVCjk1886795
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 14:03:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 xHNZmv481Xh3ballqJ0ajyMiwSFBpXQnur2olfNnzas=; b=o3p2jMo/iVELPyzG
 ELxLc9lxrd9ehD5NGdbwrbXvRpHKwYvPWFytO84zMKJBXQHXwJvSOAems4V862vA
 KCoHQP0guWfs8s3AG2sckU4yMU5H6ThysM2/VVfJayJ3BitMj9nV+iYAri8zLg+O
 tRoDKVkQZosEC8tO8hmEM0i1EKKBhiC8BN8a6OAMF4CbpVEY9HKFOf3Z5e9vzka1
 bAnsrvQvDi//ZU4Z1FnFRdIOm5MbOtdruVaClFiGAhbeafv6P6Z1nPSia7NMvVur
 ph2IIRYT38opvrg4LwkiALBLWz23vSTYbgdi1M1zyIgBhiOAXW/+MnvhZ6wADPEm
 LMO8Gw==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com
 [209.85.221.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq16xgxuc-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 14:03:53 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id
 71dfb90a1353d-5f1baa3f9aeso3901428e0c.3
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 06:03:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797861833; x=1798466633;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xHNZmv481Xh3ballqJ0ajyMiwSFBpXQnur2olfNnzas=;
 b=CCgaydMfudqMAZDe3XeRdqXeJDWESH6i6RU9beHLnKuepvVGJPgmGj2l3OedLlkSJ+
 jwjUDI546bGDfC9YwP1oow87BFIDgwJNpCCpj9hm5HbzNUUXpkxa/LZhZgcubCn86EiA
 LmR7LY++r1vJOMAySeHKGypT9CawcVcJe4yQOE8rj2ZBUmD36pSCZJfM5Fkowvi0uye1
 U+YbO0H5Rxp8VVyS90DlT0zGXmV7xMl1jAnesl49634X8MBpG1mJXihXY59xnv57tsJt
 8Det6rQM0i5CS7j53dQp5S7TtJXZxOUH2sxa21Y+9AZGeS0gGc3VDIFiElc4LOhiM9ON
 Xm/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797861833; x=1798466633;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xHNZmv481Xh3ballqJ0ajyMiwSFBpXQnur2olfNnzas=;
 b=GhM92J+81VfBImVlNqHPk4X/fz49dchTM669EoBh/jku9ElizsyWGQ1wTSGWrl5KD3
 KSElQaH9PMpE9xX64RFwt4qs1behjb28982dr9SQMn0XgyGmycXZOUvkcf6ocIwxVq7Z
 8RVVrAR3fV1h/pd0PvvvpW+ejPsAbnp4Agmt/NM3PPMxEieAq+HCvDN1pJC/tkyZpwBo
 waimw17h8kuD87xN37GCTnngho+wBs8yBU4XBbIgZ0TGcwMXeiYZmwEjFis/OSDZ+xfO
 z3+ypNPg0ahSwBhuZK3R9RNXuK/B0MgeBhYYq0RlKCrAmOQrL2wWSnBtkP6UBWMQrNsC
 WFhA==
X-Forwarded-Encrypted: i=1;
 AL+hErHfnSK5pPRHL64P6VYHESRh4rAu4V14klRoPFKDw5tyy7CE4AHEG21AGr+IQ9u8Z9TKHYwu7Xicsuw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE8VMCYOvyU93Kc8+IF7gtA5OW4wco4NyWMfAKYDa/exT0OEfSi
 DwgU8Cqyp8AOyE97Aw93u8DbJwNZyLUB+Vngyof3sE2KdgZ0sMPWTGD9SvRBzZwzKWDFuF/hbqr
 pakYYYAtsWQbJrRuo7igBQS247rYA6JxO/ICo0U4gYHBiVBr9FOPJ9DoqZ2btGHmZHkEzPXA=
X-Gm-Gg: AZFdTZfq0wJtGZzIVGGKepjt2PHfhJD25X4nZ0tbdkxQDkwayDwPqK9iacWFpTiwA4o
 q0GTRH2xYikkW6mK8U6J0z7xOlb+090uTELoEmIJgSZvHIBCl1uYcEvkVv9dOooTgC14ql9PzzK
 /KblqGUTcnn4Y7mLVu6r14WstJarIwioUXXGGjJ1X9SJcskQ0I1R4J5uFrnQBMoB1GdyOU0XGtM
 PLZa0ShAYvxk8xU+jAYytuUBsRkYH+j1LoDx8XzmMvQeshMYhcnFVwTHgLLGbA513VQxTmP7GEp
 YU7Z+U27EJvg22BAUKx9Y4tD6/RBvhs3je9u8xzyXN5y+K7F+GGOkRsfq1+/zBn6HXBSlhEmKZc
 gY5cp389WN7y73tGf4FSwz7GbTagsOgLkSb09yjQxybao6bu2Dfoso++R1JidHHti3sgEpcH5sw
 PICPSjcQ==
X-Received: by 2002:a05:6122:e22a:b0:5f0:464f:32dd with SMTP id
 71dfb90a1353d-5f1d9f308ffmr2350517e0c.15.1797861833196; 
 Mon, 21 Dec 2026 06:03:53 -0800 (PST)
X-Received: by 2002:a05:6122:e22a:b0:5f0:464f:32dd with SMTP id
 71dfb90a1353d-5f1d9f308ffmr2350469e0c.15.1797861832761; 
 Mon, 21 Dec 2026 06:03:52 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:de8f:de25:7769:b324])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5cb184sm171842166b.29.2026.12.21.06.03.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 06:03:51 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:03:30 +0100
Subject: [PATCH v3 5/9] drm/msm/hdmi: Add support for PM OPP table
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-drm-msm-hdmi-eliza-v3-5-cc003c7f5175@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2697;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=bGsGKP+7o5v6vleMy0ZzTbvDvoe9zJgpJdLOZfzhNz0=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKTHBfCJqM7OecOLp5tyA+pi9GWUDxFZHNK5Jk
 M5HbHD1LtyJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaykxwQAKCRDBN2bmhouD
 1yb8D/4ymaX6woIyngQx+TFzr+v+HbAqENpzKkL3+DQts1r0sj7VVXwPPVCCNYgUkFdd/YLnopO
 2WfbtJSNdRFbW6pNZYvZilawSMTvwnwAfhTV7vDXarAr0woeQNrcsXolEWHgi+6uLz/liz4oyd5
 hlmgZc/ljOd1LjR/GisAvswSrEL9jHwEi6Bn0kGSdbKixVZh9p3MJPkf2zMvu+GwGPaZzzP/eNj
 EXFkgRrKv3pOmFKCUrxV6i08vno9LS5BJ7MXKgO7UNzzx/XfIalksUV32814UjLc0FmgaG40aS9
 Qb11vCR7jAEHg/WKecltSgbBhYlGuobwS1zL/A8OVLkT43Xz9hvy3GWUnKHCSPrBjT1DlVK9HZe
 dhW0U02xCYxw/I7YCcmJQe40E44hjEemtrdpTzUDM9eHZk9QteNrwmvKGTRCX9GeNHFKzyEu6A8
 BjA37dVcmE0M9qjUlOeJ1smgqPDEX2twf8LbYt4Waq4gLBdo8DuF/iu1YQ7ao0zT/2djb3Pf50p
 uWmk/cQRsl/lbkgPgwF/1yq3tvFAHVFVng+IRrBYYVu6mf+7p2BagUEldPPQzupORmoCQ+qz8BP
 A7MdBXX86Y3BCP7Bjudg0ALN8HUE8z5MT81lrPYNS2InLCKnK3QUsOyIE0b8qSct1heOTc69+Hr
 qMhN8q92g5Tam3A==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Authority-Analysis: v=2.4 cv=NZ5zRGD4 c=1 sm=1 tr=0 ts=6b2931c9 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=okbY6iKQDyIq8oE6p24A:9 a=QEXdDO2ut3YA:10 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-ORIG-GUID: ZZAe4mUqwtGNd5gIZMqLkDPrPPNJxsuR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfXzCSFhOVz3qIB
 8jtB4KJeG7mGn30pggnwyCW4ZJXK/t0fWn+ml21GmG3pjy5xztpifoBOavInH8LwcMVBfS4lcPn
 Sb04dlgwucqwywbbR6m0NWtVC3OwxlUll8gFfdlfRqmp5fHwHgPw+gpfK6oHdYFsWOF9AR+/gLU
 eId+PwE9+2uoOnY+2P4zLeL3CfX7MaoU2OPhNQFnbgwkOdKcmuV0xU9qMbdJHxeLa3CrgYFItLi
 WZxLGf5HsM1O0RM0wzkOKy8VAPKE2mfgzdVk7GRHKYDXUvOq1aiGTcSpnUjXDC8mwqUR8FjUOMm
 KYr7+Tkf5q0v+fSNZqACmrMC5oMGSL8AaNb16NaFcbNJGxoiGhuAculfU4A9rs7hQATeyqS6k3e
 WIZZVRtVuOHWDCbq+d0gYZlU/e38aDqKbxYoK3hFxzZFyBwRVK57Ab22kvntBZj/RZTEu3D0Z+F
 jIZtxl+xSBwAnPUz56g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfXwtkUOkDc3Oj9
 MYkgu1hLI1qjwAzNbbwbK/y5WTYnLFp8Mdfq1BbaBBzv7/I+XIHJECEo2KrwdsNkzDObnEaNX73
 el6UIKyqDK3UstlwjxbaXiK7BtX0MJE=
X-Proofpoint-GUID: ZZAe4mUqwtGNd5gIZMqLkDPrPPNJxsuR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0 spamscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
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

Allow scaling the domain rails with PM OPP, which uses the pixclock
("extp").  This allows proper votes depending on requested HDMI pixel
rate.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/hdmi/hdmi.c        | 12 ++++++++++++
 drivers/gpu/drm/msm/hdmi/hdmi_bridge.c | 21 ++++++++++++++++-----
 2 files changed, 28 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/msm/hdmi/hdmi.c b/drivers/gpu/drm/msm/hdmi/hdmi.c
index 6c41d064b440..45815d59189b 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi.c
@@ -366,6 +366,18 @@ static int msm_hdmi_dev_probe(struct platform_device *pdev)
 		goto err_put_bridge;
 	}
 
+	if (hdmi->extp_clk) {
+		ret = devm_pm_opp_set_clkname(dev, "extp");
+		if (ret)
+			goto err_put_bridge;
+	}
+
+	ret = devm_pm_opp_of_add_table(dev);
+	if (ret && ret != -ENODEV) {
+		ret = dev_err_probe(dev, ret, "invalid OPP table in device tree\n");
+		goto err_put_bridge;
+	}
+
 	if (!hdmi->hpd_gpiod)
 		DBG("failed to get HPD gpio");
 
diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
index b5f31c9744c2..ac60afdad2e2 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
@@ -5,6 +5,7 @@
  */
 
 #include <linux/delay.h>
+#include <linux/pm_opp.h>
 #include <drm/drm_bridge_connector.h>
 #include <drm/drm_edid.h>
 #include <drm/display/drm_hdmi_helper.h>
@@ -30,18 +31,26 @@ static int msm_hdmi_clk_prepare(struct drm_bridge *bridge)
 
 	if (hdmi->extp_clk) {
 		DBG("pixclock: %lu", hdmi->pixclock);
-		ret = clk_set_rate(hdmi->extp_clk, hdmi->pixclock);
-		if (ret)
-			DRM_DEV_ERROR(dev->dev, "failed to set extp clk rate: %d\n", ret);
+
+		ret = dev_pm_opp_set_rate(&hdmi->pdev->dev, hdmi->pixclock);
+		if (ret) {
+			DRM_DEV_ERROR(dev->dev, "failed to set OPP rate: %d\n", ret);
+			return ret;
+		}
 
 		ret = clk_prepare_enable(hdmi->extp_clk);
 		if (ret) {
 			DRM_DEV_ERROR(dev->dev, "failed to enable extp clk: %d\n", ret);
-			return ret;
+			goto err_pm_opp;
 		}
 	}
 
 	return 0;
+
+err_pm_opp:
+	dev_pm_opp_set_opp(&hdmi->pdev->dev, NULL);
+
+	return ret;
 }
 
 static void power_off(struct drm_bridge *bridge)
@@ -62,8 +71,10 @@ static void msm_hdmi_clk_unprepare(struct drm_bridge *bridge)
 	struct hdmi_bridge *hdmi_bridge = to_hdmi_bridge(bridge);
 	struct hdmi *hdmi = hdmi_bridge->hdmi;
 
-	if (hdmi->extp_clk)
+	if (hdmi->extp_clk) {
 		clk_disable_unprepare(hdmi->extp_clk);
+		dev_pm_opp_set_opp(&hdmi->pdev->dev, NULL);
+	}
 }
 
 #define AVI_IFRAME_LINE_NUMBER 1

-- 
2.53.0

