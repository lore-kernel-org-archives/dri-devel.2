Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68A6F606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 05:01:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AKKZhKm2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hN0bosUk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9B4E210E8CE;
	Mon,  7 Dec 2026 05:01:05 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 54C9710EF4A
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 05:00:50 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B746I5L2916531
 for <dri-devel@lists.freedesktop.org>; Mon, 7 Dec 2026 05:00:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 3IuTIRjHD475rgbHMr3e3VgsKd3InWOrvdS81m/zuy8=; b=AKKZhKm2yB24GLjH
 TL1pIC3UUdIZdkl+YQ+RUzcXXX8l/ZJXGjO4iZNZC9F6wG+hcoCHQa8c4aIey9hf
 V8xCWw3Ho4WX8ukoxW3abGVIzOYSwugpWrLeXt0FlBSdK+JHngt1KN7cHyaVCuhH
 /B25ZajBNUJ/MFwm/TuXKBxXPXThclm7ZP4MtS8NMppIeEM8Vugct4hox7Wr75ox
 CTk+JP3zkv4Him5m7dzBlrxH4sJ6vvD4FMqHFBfrE0OlIuL+sPqJTx4wvm0XW4hy
 oKy6Yob7RCFj0qlauVuJ3zFsR5gsMyh0rGy5CuqmtYKykyGqQIySVYILROgsrrMS
 LombFg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com
 [209.85.210.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbn4wskn-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 05:00:49 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id
 d2e1a72fcca58-8b60129a46eso3024327b3a.1
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 21:00:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796619649; x=1797224449;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3IuTIRjHD475rgbHMr3e3VgsKd3InWOrvdS81m/zuy8=;
 b=hN0bosUk2zdTODGA2N0FMLHNnDKkE8+Vs8CqdIslrlJUQkO/I6UUchPmDEkq8dlvaG
 392zdL9lVzEtM5nH/y69D0mpwUCVLzsVyOSxraEdRdv304UeloLnajHdKe9r65GSqDW0
 leYZnGaThAoi22gq+OuVPZgaeK4aICMaqdghqKnruE6QwxNvdsdbgAg1NzNCW/3eiORi
 uNm9bLRgQhJIHdpZrlxyM6fI5zNqH1jY19qkCQobPlphwQuSN/+1oD0zxRh6ZmaOqb3Y
 hZ3zsRnNXjXl3nFoAmGfSziRcWGlSEUk0bZdNhYHI12qKIQsxT9bbDATP3w2+P4c17jv
 PuLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796619649; x=1797224449;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3IuTIRjHD475rgbHMr3e3VgsKd3InWOrvdS81m/zuy8=;
 b=DHbzcPqpgFipynTfXGwsG96g/4mv6ntp7Z+rx1b2fRUtIoo1GprCgZF1l1Zy2lAwDT
 tilNWi/o9gPFIT+OMfX43oNdHnjxXOCYNJP/ldafIfA4dmKMW1YgtNuSHvYfIjEGHsn9
 HTlDfl9m0+4urSH5jXtAkIR/L0fMYl/HIyUMm0qIurvkU8apU9pYtIPn4tLGVSABxnrD
 xxWA7RnacXQ5snXNxtJc9EYX0cNK7DclXwKzkK5GTb8ObKXyNk0Ajebc3df0YVZpT8PO
 Mc/dXXyHKdq7Q0k7gisg71uf4XGytJBYoRZj7ayBKQFRBzxM3leNsTFASIY8O5HeDBDJ
 eXZw==
X-Forwarded-Encrypted: i=1;
 AL+hErH1CtO5198UtjjeMfXX29UNvNExMpLkEUG8MYOIuw2u0qxTzwtBwUYk2qkVW70WONun65LSLI9Kki0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHq0mJXDunW0/oTds0gX+/DJTRtmOIM9HS7B+s1VkNMZd2pMw5l
 Y5ovA9KpMmTht4z5+XvjQcdW/DLcrz5mZLqO4x+fYMSOObTkU3WD9VSQh/q+8B0YxxGIPFHJuYK
 q+/GZhoXXP9bypZIIQGEjA9bidWeNT8TkMiiGgEH5Co+4jTgn94bxobt3XMUjniwoU0itTww=
X-Gm-Gg: AZFdTZf83kw0GGLZ1lWpyemY1XijWngh+YCouguuIrK/08YOG7fClERLFHu2dm+BBAi
 JKbfsC1XFwmdx/TIn2b/yTgvuzKmtS5TK1qZr93z8YaVRcc3XBGWT8UABZvV3BZVszXDt5DP6d6
 jkZQ+6xoTQut2YDKj9Kp44cQzOY1eJl1RSZPJZtb6uqcdXakfu4ly6G488HYlvuj46wSGrySo3l
 uM36tCCayEhFhN4LV6ddj3LbxP3mkc1CU4cc27drpIEV5BgU0K3Wc8bCE27GdjacMpBdNiK8A2O
 c4/WJGtFZPlusqCs1xdFNoiO4VeLtA4cJwiWAoIXKBLMIaw/0CdE9JELiQO0hagSKHAD5/m/RBV
 U/X4D/7k6L9IDpv+8JodANsSegYF44CfsKybRlQpdvqVJLsnL3ZIm2x9WleRilOxac8+s4/VgYx
 Bv6TiEc3e7k4rTpUSaYBOGfF6MmHb8
X-Received: by 2002:a17:90b:3d88:b0:3b4:1c0c:6863 with SMTP id
 98e67ed59e1d1-3b5e046a36cmr8218262a91.0.1796619648772; 
 Sun, 06 Dec 2026 21:00:48 -0800 (PST)
X-Received: by 2002:a17:90b:3d88:b0:3b4:1c0c:6863 with SMTP id
 98e67ed59e1d1-3b5e046a36cmr8218230a91.0.1796619648309; 
 Sun, 06 Dec 2026 21:00:48 -0800 (PST)
Received: from localhost (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168ca65bsm6563317a91.4.2026.12.06.21.00.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 21:00:35 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 06:00:21 +0100
Subject: [PATCH v2 4/8] drm/msm/hdmi: Add support for PM OPP table
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-drm-msm-hdmi-eliza-v2-4-844fad3d958d@oss.qualcomm.com>
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
In-Reply-To: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2365;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=zYRubnAELMYozriy8q4RaJAMtYOu9v/VXSi2ZIOht3g=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrFj1sNQGm8UCa42CcgGGfdEGzpEHYrLGxV0CHl
 /Cn7k/gXDyJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaxY9bAAKCRDBN2bmhouD
 1y1lD/0cOBiBFls1tYQRWHKqcAOjmm0y+YvDVTHWahxjVrm/Aroaj5V5PZsV9Sw0QjQMpAvPEXW
 AGyZ3DLbFdVW8MGQ9/ManHCsV+6ecvG+T0CfElzID0v37jhTxIS983vFqf9ITyJF/6l9ozgfpt4
 Z0js8I5XaJ8S3B3OZ6+fWC2VY4bpfqES+WyG44yK07TOf5pl+eOiAcAt3FaYp+qhWnW5jjbTkhe
 wO1sdkLxAdHMueKmQbMNDJxK+Iz/3xeStJ7yYhh5NWriacnVJcp4Uee0s7O7AuWIentJMNP1kKM
 uuBIb5ZY8or33aF+OeZAgaQKBlb0u16C2gOnMw3WJAtfc81SnJZROXFpofUNsNqQI7sWGpbg6bp
 UkYaH4U9uieKq4iW1en5ep0r6ZkO9csQEmYwThTPYop6S/cT0S07YRI3a2ZXWBrKZ8vxlt2WJHp
 EOLNofFRh6HE7xwZqY/htLMuUNs9ajJ6lrXWYzaQYPzOcqEXAJomK93dzkSAD/PwXHjdVxEcTxQ
 jXPU/OWgbWfdWrFcQStqtIP4Tm8V32osvnS4jrclRy0ACw8X8wOXxBiVcyk0IqybO7gFPK4JS7F
 PS78tacvlABYLCf7edbcZZJw/JrmvgGxITsgR7ZczW6iym8LMTDaQlK0vl4lFhJ7WxGrfAI8QjK
 HJFH08FvJUm5kAQ==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-ORIG-GUID: pcM2IzSRkRaErkizdn9lYKza1OedwZzP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX0/X/PJWi9FoA
 DxG6nCRnjyHrrCivqmStI8U/6npwDEV1aaZZth6TUY7norAL1kXKeiGB3zBZJ1Lf+Dh830I7h+3
 lYCcIQiXl5aVZvYgCef7LHzHzzb0Ql4=
X-Authority-Analysis: v=2.4 cv=QvLLTlyd c=1 sm=1 tr=0 ts=6b163d81 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=okbY6iKQDyIq8oE6p24A:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-GUID: pcM2IzSRkRaErkizdn9lYKza1OedwZzP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfXwZddXMB49Dx5
 28/4NZkrYjGD3DbbBjcFZDA3Axw4xlejeSVC1FZ831hutlHvgWfYEagYo5UvhIIOr9aXmrSyXpW
 DLjYXosLMDUKA6y2CPV0Ji6cFpLjSI77PDYPRN9+qLpCjMQwklIxW21AK26xSKDbXNDunZOe3Bu
 9oF6SxElMx0oE9TEKtgPXTgOPqqeeUwDygl55OEd+aI66ZfyU+P6cRpeDn0d1U1NClBmRYJdqb2
 5qsbZMaloL+YriEjWd86DVKxld1JCObD4RVLoqT/smYkQ1XnLLYqjk4YLa8NyoVLZoBL4IZ9KQP
 4IG7QhGYJpr9DZiN0EXxcvRGB2eZlLe/uumkzOBtnoNFz7i1iCyH6JsOJlglg5xRSs+Eb3WeAQ2
 PJNNTmiJWiVftM/tydizyNNeQdx//ZIPOZ4a3ojK7S5rHuytMRetlzM+SaHoQ2GDyc5w8r3KMgO
 i5eubQnjAh16RPB809w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0
 phishscore=0 spamscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070011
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
 drivers/gpu/drm/msm/hdmi/hdmi_bridge.c | 10 +++++++---
 2 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/msm/hdmi/hdmi.c b/drivers/gpu/drm/msm/hdmi/hdmi.c
index 6c41d064b440..ca3966b17a53 100644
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
+		dev_err_probe(dev, ret, "invalid OPP table in device tree\n");
+		goto err_put_bridge;
+	}
+
 	if (!hdmi->hpd_gpiod)
 		DBG("failed to get HPD gpio");
 
diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
index 760d4721b201..655ca0598eea 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
@@ -5,6 +5,7 @@
  */
 
 #include <linux/delay.h>
+#include <linux/pm_opp.h>
 #include <drm/drm_bridge_connector.h>
 #include <drm/drm_edid.h>
 #include <drm/display/drm_hdmi_helper.h>
@@ -30,9 +31,10 @@ static int msm_hdmi_clk_prepare(struct drm_bridge *bridge)
 
 	if (hdmi->extp_clk) {
 		DBG("pixclock: %lu", hdmi->pixclock);
-		ret = clk_set_rate(hdmi->extp_clk, hdmi->pixclock);
+
+		ret = dev_pm_opp_set_rate(&hdmi->pdev->dev, hdmi->pixclock);
 		if (ret)
-			DRM_DEV_ERROR(dev->dev, "failed to set extp clk rate: %d\n", ret);
+			DRM_DEV_ERROR(dev->dev, "failed to set OPP rate: %d\n", ret);
 
 		ret = clk_prepare_enable(hdmi->extp_clk);
 		if (ret) {
@@ -62,8 +64,10 @@ static void msm_hdmi_clk_unprepare(struct drm_bridge *bridge)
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

