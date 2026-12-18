Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2F16606A6AB
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 12:37:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WcIgQJIe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ReHkVKCQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3208111365F;
	Fri, 18 Dec 2026 12:37:02 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0EF0E113668
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:36:51 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBftbg2075176
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:36:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 SVtDNTUzKVEhsi4f14iTYXHiKPe1XPCcrQ3uPQafi4I=; b=WcIgQJIekjo8WEGB
 wg8OAQguBNhiTTuxKY2Byyc11AmUzIxpczLueOCC/Lzy/gLvFMcDtaHEvnTcXwFw
 DH07kzk5H9pWk0Q0q1Z3VIwOE8ePNpjZ0wBiQaAcCi04u4NP5GafFJQ3KM9wEtWt
 VmbKAC9HYCzyBqI6FQ5bZuuRp/nT0KgDWUzrenjXYA+mDCqGDc6avPRBhOZrBjOd
 8WqhG6Q3VOWsHVswsazV2iSJQHsV7/YNobSl+lH2GTgYsaTzQ3jjLWESU74lse8p
 XwzfAmh2UgcY5vzy9KL1Qlo+yKNbvqLDxo4booWn0uiwj8G+9HnTGsovVxD9oLV7
 GQgmlw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5abwn-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:36:50 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3b57ee0749fso1842049a91.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 04:36:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797597410; x=1798202210;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SVtDNTUzKVEhsi4f14iTYXHiKPe1XPCcrQ3uPQafi4I=;
 b=ReHkVKCQ7/ieEbC0VYFlwdZu9O5111lag3zgT+C/ZDRWUoH2ChdvwvHTwA/HRs1A3a
 nfnqvLCb1cC0jW6gGlfYoarlmA610hWGmnfgjTrDfElyU0ugb9tINtWQ8zsICOGXHnwx
 JyAQueE3+Qq/YMuPyXWA/yOaWjyIGJljj5ry3PIpFzUa33UxYEah71JgIzmDwAmbGtFF
 Ib0zMJFAgYpDmft1xyFeVpYYo7npUFHMLE8dm+DYoWsMx0rgsQez/l9YtNwYgKfduq+r
 8KJkqzt91VyATHGOX0l8w48UAshUHA3VatG6Ravef0hAswi+bp8cpuURdA48M0ybn/ta
 gS+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797597410; x=1798202210;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=SVtDNTUzKVEhsi4f14iTYXHiKPe1XPCcrQ3uPQafi4I=;
 b=UOL6S9Ip67ose8EdZZ7sqmcZaUS3uFCa+du3ZjrmH3A8FENmk9gYs9AzR2Cq0An9Nc
 HRYLo7IUAUE6LA6AYfpGwly/vAzexksMV3JsvXVTwO6a6OUYT3ukQfMNYvgVobqr9+gp
 mJhUETVKuxCOSIoXJinJ/UmnUXPRZdFiQPO5FYOUPUPH/6PSXppGEY+4dwe/SptBh16O
 2vaiKQ2c7LNiFeoGjF630tM9foBesO9/WX1nOS6zDzLJi0yzL4f9+NuMBaQVfpogTgFi
 INIJRA0cqb8+cFrGFoiP7h/1/lbVcSOBPfcbk4mdgdV/qRakkS20E8KO9JTMohK1B6jm
 /XZg==
X-Forwarded-Encrypted: i=1;
 AL+hErHlHgFjxavvzBATkGX0EEaSM/TXnP+E6WlnXU7k99dm7RGs+h74WXZnAUb/4S9mPEoRi6F6BINSnzs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEJrqznqJU+LhpRMF9kwYqv3/D9Tx/DiKEIB0l2Ig/T6dw1qsXr
 Pzh8MvTrPPoAxVRGtU6AyuQQaefphTzCSfbdXCJ9gx5KRHYv6E7DbRNnREnlVFynCPW14ObvY6q
 MCrlXF8nWO0LxqLCKAl1/86Lm0Asde+FL5y9N7lN5W3ngdAT51oDvUH28JX4h9fAdWy6aFV8=
X-Gm-Gg: AZFdTZdpigtOHUGqz4YE+cDO5WWt10g6Ekek8ujUkyeKHAfIoT+wSlKZ9cfDtaipKXr
 PvWy0JyVwUTup91XiHWtW8x0TNbF795vP0GvREm5qAOY45zOafHFbqkXTyR7CKoivlfVIYKjnvl
 6QVf8OX89cK1mQcd7HQFR2FfWunNuCjXM+emn1wCNWIXmOI85I2b85Qm6yZUJJGXMETO0sABrDZ
 /hU9edHoBg5jJoMDCCuUVc6UdAkdUim4x093culIyKjmG8liqM6Fz81qQs05c7EDEsUjEArFBpw
 7yM5lZiKH+V1b7wlNOwk7Qk+/0ScAwbIc2ldmwckfkYq+9jnXgaUxA7iaRzNRiBpaxygqhhVIgk
 1k3cD2My7vOAjLKngrNcB9ST173UV6AEBWEjySCL8/zr694uS1b+BW5fsjfrDiQcbUkET2afjaQ
 iZM+dYA2TRBcE=
X-Received: by 2002:a17:90b:2e41:b0:3ab:36c4:b4ff with SMTP id
 98e67ed59e1d1-3b970235c68mr4563093a91.24.1797597409707; 
 Fri, 18 Dec 2026 04:36:49 -0800 (PST)
X-Received: by 2002:a17:90b:2e41:b0:3ab:36c4:b4ff with SMTP id
 98e67ed59e1d1-3b970235c68mr4563053a91.24.1797597409242; 
 Fri, 18 Dec 2026 04:36:49 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9351d78dfsm21599067a91.5.2026.12.18.04.36.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 04:36:48 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:05:42 +0530
Subject: [PATCH v6 07/10] drm/msm: mdss: Add support for MDSS on Nord
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-nord-drv-dt-v6-7-ee40272a9c80@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
In-Reply-To: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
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
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797597341; l=1045;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=S2IQev/pwLj8ujwj5XozVkaYXQb5Pez+20V6ymVyKiY=;
 b=hoDINEdUJczjnDhJejAS/xBTyLxtb3K1XP7mkHxWp76iBIip2ije9scBcCMR1uZQolo40NHz3
 0GM86hQnP59A1xXtsuHAIKXIiIO/kEmhkUrCIyI25p7aKyxT8VaN3Eo
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfXzNyJI80LMWkO
 qL118b1TkF9YPE+m0drT9K/eqO5SI1w/xrHVwKN7vGgtkY4gHbmtpa2IgmQTkQ99AqeyrTuoVav
 qQPsrpQM8N4L/UMhWQ69AkblPS/kXna1DR0oFmiOg4LDhaS9Rn4ICF4+GsDo0NzfLZ9Zq1MwOXU
 A+63K4Ia0I/dLan15LJDF9v/K4P8WzDjbA7thISraXDJnXKA2cWaa6yV9z8T0tRqycx26j6HITe
 HXk4mmZddENnCUBal5sHtw/+vvpSF4fDN1ngEY397QC+31sz85z4/xm7L311+cYGpyCnDFyQuB6
 mVI6dxWkJNfAtsYpv+f+hizfjVuO9xqUq7/K37kRcEjOaVatVkisBDybCrobPJgfPA3F0iXllt7
 gXjLhi/NATxiHWLzuitZI9zsJxLKODH12SoQCeoHSk3PAigmTSeQt9OkyocK7D0ij0eDe5+rfOY
 ib7VSpGDy84L41WKZFg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX4omqxcSyHrrn
 o9gq3oWjWDQg/fnLmSwSp3UUmMsfMsKB6BwiJrDG1sejwY8yKFUs1QUJKaECGz+EAcHQPBVWOsb
 qNJULK9vMcNBZBsp7iMzjsAq6nF34c8=
X-Proofpoint-ORIG-GUID: IBSboUACMuRohkYMul1qusBHNY66V3yH
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b2528e2 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=ikCT10dxFQO67KJDykEA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: IBSboUACMuRohkYMul1qusBHNY66V3yH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180050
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

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Add Mobile Display Subsystem (MDSS) support for the Nord
platform.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_mdss.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/msm/msm_mdss.c b/drivers/gpu/drm/msm/msm_mdss.c
index 8097e8f9144e..9d8a274f7556 100644
--- a/drivers/gpu/drm/msm/msm_mdss.c
+++ b/drivers/gpu/drm/msm/msm_mdss.c
@@ -547,6 +547,7 @@ static const struct of_device_id mdss_dt_match[] = {
 	{ .compatible = "qcom,kaanapali-mdss", .data = &data_57k },
 	{ .compatible = "qcom,milos-mdss", .data = &data_14k },
 	{ .compatible = "qcom,msm8998-mdss", .data = &data_76k8 },
+	{ .compatible = "qcom,nord-mdss", .data = &data_57k },
 	{ .compatible = "qcom,qcm2290-mdss", .data = &data_76k8 },
 	{ .compatible = "qcom,qcs8300-mdss", .data = &data_74k },
 	{ .compatible = "qcom,sa8775p-mdss", .data = &data_74k },

-- 
2.34.1

