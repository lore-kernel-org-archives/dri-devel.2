Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D0AF606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:38:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BwiKMoHR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h5QjtqoO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E743110E5F1;
	Thu,  3 Dec 2026 10:37:51 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8A0A810E5B7
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 10:37:40 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3AGRwm2692216
 for <dri-devel@lists.freedesktop.org>; Thu, 3 Dec 2026 10:37:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 eiucA+wtjzHIfQz9RvwaXxBQzP8Dhf3ByqiqoY+aurM=; b=BwiKMoHR6Gw09zrw
 qM60vFB48z2INA9+N4NSIBfoFZiDX+J1VC0WRdfiCkIQray9wHN6Yda1/SuTmaev
 2YXSfAUs4pbB06FGG+mVAUwVJTHurPIExI+JT53YWFV6bEZKddWBpCSolW1SYkCW
 Koy1bJP/XH1HgvJacr8Af5kOQaI3ZuQiXXxnkGO948xdRwTyiXr7Da1fDxMeGCvm
 KEPv1V1kGq6cyUrDirC70TQPHDJ0oGfDbZZv7f0bBFGfK6pNn9ZgdJ4XyDwIDMLq
 Dj+HRMUCUHW9kizBwv2GQRD9XLMX9eEVbqBnx+9lgoSQsheeYZRQ5XG9yZgv697a
 gHmazA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com
 [209.85.215.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28g9axp-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 10:37:40 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id
 41be03b00d2f7-cddc4bde4adso8418065a12.2
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 02:37:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796294259; x=1796899059;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eiucA+wtjzHIfQz9RvwaXxBQzP8Dhf3ByqiqoY+aurM=;
 b=h5QjtqoOP08HW4x+L3oX+6MCreYyRX12PlE0awxXLrRlwjywa6QDpkb8NBReD2IaZn
 +ALQU4YfZSujiNyn7J2wXZ7x8IEK3eSiiOsHtBltHbgHSg9pZfzmTkJ5Dlu24hLHj2dQ
 IS5clMI+FqLdSOiEpGxhrBqQbB6g2HNpF0vgJiRmx3pVziItIt8P6eF1wnvr1YzGHb0H
 hGWFQsUYEabFkqeqLf/8cjVljB/2bFTNoFLz4qJstmMKtVhiBTk/V2OGeU07dbLf+z2v
 1tw09U+/0m5BMUIBGYMETWlMhY5xSyS81e0BlY+uUz/JcNztLJDL2cazRtoNsaqPguld
 9Lgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796294259; x=1796899059;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=eiucA+wtjzHIfQz9RvwaXxBQzP8Dhf3ByqiqoY+aurM=;
 b=kYYnxwyIbGsFSHXc5GfzK/W10qc19fOwLGsPGLeQ9wy0o+AehZ7TmvQqp6lQIBltnE
 Jl0JZ9KkwXFaGYEndq+dwZ+Mg/7ZmzvR9By5mRjh7422Nj8B+zHZ4VyNx1uChTP7kJlO
 Ed3txEhCUOiHPfDv9YBhoN7X6a2xvPVbmAREvGTuIpRw6wfLgkpmXALUURdMEQoqu5uA
 bLIhTlOwQMbY/LVn8J9KPhTrI6aLNcCX86j1msRg6ZXAph7W6WFo88cH4kqRew3OZiNR
 o3nDomZXBWzwIKvdI3to4lBxreH3hFbR4Q+/gaUDfkN+zlmYey0FoHE/OV/ZUGewAufr
 UtwA==
X-Forwarded-Encrypted: i=1;
 AL+hErFxGPVl0mh5LxA7IZEiQVaqqgU1+dUo1SFTEGL7Tkz+5FGKy7Nz9x+hABSPq82FH7sRQsrZ27rcG6E=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z903m/Qz2PBALnOnIG622f/UL1DlZ5OyAuPMmprPKlAmcPFbTKF
 3zy+GVEHNL/MvsuU+P12ktODgljGSqbaKwYWaS9y7O3DVXQWotQiayO3D9erHMOpHWnb5jE2Ya3
 jFuqTGVv2EmTiid4i/jG6kJG4CvSEWQuM8SaB69AqAi4fzAHA3hGcWd0g1xGMVLjGfiJsvrI=
X-Gm-Gg: AZFdTZfYOUDnoWf8Wq1EM6OW//LtqvusOLIgJu8rAsywVXClJgJSWVzHKTRuapJkMoS
 ykWqDieblkFvrp7Z7jlj5d05YrQMYnqNI1zj8mK6S4JSwUesBrgUI52AA+g+0S0AOJTgR5J3abV
 j5GU2oVNvVP1SQX5COfabr/hMOlQW6OOU20khokugsW+JHXqjQihJAinEaP7jrv17HEu9DiwhOp
 WfFscwDrwTRTQAMHxuXdTjNMkLnn8svCykaHey9slM8D2+CpZNS3g1N7ygXe/JzulJOfvVTgU6U
 4ISEf3JfHPiH/29XD+/8Uu+94opU+UkCuWKl9fay3y4tj8uTn0LClI1ygkD+M7IvSNpv3SwDDr6
 GDSmCSsa57AwSuMbr502m0Pr8fwGdEWeDtyLFp+Az6PxSe4kXNOfFShFJfGyN9HCrnCoJ0tUjen
 Mj
X-Received: by 2002:a05:6a20:6a08:b0:3f9:3f64:9b9f with SMTP id
 adf61e73a8af0-4014d2549c0mr51207309637.25.1796294259262; 
 Thu, 03 Dec 2026 02:37:39 -0800 (PST)
X-Received: by 2002:a05:6a20:6a08:b0:3f9:3f64:9b9f with SMTP id
 adf61e73a8af0-4014d2549c0mr51207273637.25.1796294258765; 
 Thu, 03 Dec 2026 02:37:38 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872951febsm23361403b3a.14.2026.12.03.02.37.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 02:37:38 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 16:06:17 +0530
Subject: [PATCH v4 07/10] drm/msm: mdss: Add support for MDSS on Nord
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-nord-drv-dt-v4-7-a899d23af07a@oss.qualcomm.com>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
In-Reply-To: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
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
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796294189; l=978;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=cUv9ygkqVGKsKi0AqbVOUesQJiSTwCdwgeTcXPt+zc0=;
 b=NQHFvP1IG1bFL0Vvtib/Hu8YSzOKENdvRKzrL+EiVtZj18pcHaMi82ycIvTfqbKfkczC6nND/
 KOiJcNn4qJiAYydK24cxL4zjbOqvpYVPGAXhfSIUz+Zirf79bXXxmg7
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-ORIG-GUID: l66VvRATCf3VjBM8KDE0IGufO9VKTPrx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX7tbg1Ggi/pyP
 8tg3KdjAS3Qz2oE9cAEuYlnRLuUqHN3ukKjAGfeIGve42PVvgldNx7uCDzLc9h3n0k4xz2V5Zvh
 ZEVpbsOPk/IVesBaS/2bEmslipKJMsFYcdXaZFTDhLkacj5Pug87je7BRS5Wrjd55Qkvtxqhffs
 6XfumU0LjcfZduHxhQJz9N/bYT+VWFNPAcQnce5rMsRGMnjH/hBJHd8D3Zkev1dLT9vTDfPHbc3
 v6QeWO5MDwuQFvzdmrVJBy8e2jy7cyb7w4jfDIQfFHWywjtlHXI0sE0UNmJPvTCa+BJK3T6XkU7
 qNnZesSE8892A+3+uLxo4FWbp2oklYCdWaMT5CTFny7afY+yzrPXvqAoJ94vKke5UrPA9Tts5tK
 5SG74+r6nTRnHieaLOUlUVyr8+VPP54Ddcd6qHB7Zf9WoJ5LFH9T0tX2h8PMERmehqlv4FskHpB
 zN1sTdxDA56TfPw7R9Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX/YBM3foDeAyf
 a5Kq+IiwqJLf0mK2SThgrFc41pxnA2oYgr0X+GVK/ZSC9w9cLe28tkvGc4DVmHMJKch+UqPZy6W
 V3QZvlrmZqPAedDMi5HFVr6Z9w3+awk=
X-Proofpoint-GUID: l66VvRATCf3VjBM8KDE0IGufO9VKTPrx
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b114674 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=ikCT10dxFQO67KJDykEA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030042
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Add Mobile Display Subsystem (MDSS) support for the Nord
platform.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_mdss.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/msm/msm_mdss.c b/drivers/gpu/drm/msm/msm_mdss.c
index 9087c4b290db..90bcc8c28dc2 100644
--- a/drivers/gpu/drm/msm/msm_mdss.c
+++ b/drivers/gpu/drm/msm/msm_mdss.c
@@ -531,6 +531,7 @@ static const struct of_device_id mdss_dt_match[] = {
 	{ .compatible = "qcom,kaanapali-mdss", .data = &data_57k },
 	{ .compatible = "qcom,milos-mdss", .data = &data_14k },
 	{ .compatible = "qcom,msm8998-mdss", .data = &data_76k8 },
+	{ .compatible = "qcom,nord-mdss", .data = &data_57k },
 	{ .compatible = "qcom,qcm2290-mdss", .data = &data_76k8 },
 	{ .compatible = "qcom,qcs8300-mdss", .data = &data_74k },
 	{ .compatible = "qcom,sa8775p-mdss", .data = &data_74k },

-- 
2.34.1

