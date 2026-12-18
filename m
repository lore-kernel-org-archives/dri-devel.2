Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C97E606A338
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nTxOuAzm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JrzVplrf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C4F0F1136B3;
	Fri, 18 Dec 2026 13:09:58 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CE5971136B0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:09:47 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BICbGeb303322
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:09:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 SVtDNTUzKVEhsi4f14iTYXHiKPe1XPCcrQ3uPQafi4I=; b=nTxOuAzmBhwP3msm
 z9ebQIPTpdZbJE0M3vzREKazflgLl3SVXqBZnshsyw2ewigIpk6qgSEH7RV7iqrt
 r1Pv91ndHZa+jVynJ591uxoAXGxllw1qzt+L/mKFXZLv0SkFQTI79bIg3bEm4phE
 Te5w25qJEf/LdWK4J8k/0QTFeHXVu0FE2aXICkpfiHJkRMlBSUD2v+mOGqk5ikSU
 A+X89nrbDjB6LrmUw65w7y7vEuYtHjfVDsjYdhDOFCINORRCS1aboYx6+KtUGIa9
 Kd66izjnqkyn88mUezyWHseSSSdzTMJVXrJtpKDYSfCqzl15PfQqndvpHqwRZtyx
 a1SyJQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn50e04bu-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:09:47 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b9872d437fso1639897a91.2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 05:09:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797599387; x=1798204187;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SVtDNTUzKVEhsi4f14iTYXHiKPe1XPCcrQ3uPQafi4I=;
 b=JrzVplrfzz3QL09cDF8mLhrqMs0ZgIw+dHhW4Kc/GJad4Jsuv0DV20VeGSqqB5L8T+
 /151ogcWmR0A7uMKMRxzJFi7wH2QVZJ6Qsgy1ei0kY6+DIQgojULulbkKFK3/QqjUgoj
 J93oigdiWZEjEPhhHORQ3BMKXqjdyWT2Zc8whrOldDh47Smwr+wypPEBNRgs+5wuV0n+
 bi1bvoC9ghAzzEzhhhqhHLH7ppuCpQcePx1kq4YcFH/M3+/ueykrwR9Kwu7oCv5adtj5
 CVMy/Rz9g9DJGu8U2fEiL4wfpQ3plz5+MXu9fwukgze1ixjm9Ofe3fcmE3xX6IVFLRoN
 +Yrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797599387; x=1798204187;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=SVtDNTUzKVEhsi4f14iTYXHiKPe1XPCcrQ3uPQafi4I=;
 b=v+Wz/cz5QFrIKpX640sErl3ynJnA2EG0+j0OLPAH8mz0s6CAyo08uPE/NrXpw/4nRC
 wd1M6CI9uHeY3xbBsPnxKOir9BRFzpOu5rfbxsqQ+eOMQTpuqf9HlhN9F80iAhB7eL0O
 ASdQIC8JOMyCdQImmScTFnygA7xxBiNJcKOz2ps14dYgxNZ191OjujWHKhGk00DhQn1m
 lrZH53nstXALbEws4tN2H92WUHzRg60nD20Dy+BZbeEclayGavspZBNwFuqUJb552Ypv
 xNtoU3KxI1WWIXhFQVpfQ3ryqEfYHT7v6hL8a5RfZqyHbFclDkl+ph+g23N0cLXmaAsO
 etmQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEw4jfVU+pIf2SFY9OE4iCuVMgL1jsFVvbeRbO0+k3XJZuHEDvS/CiLv2ETanyH1kP0rwJqRWuz9Co=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEeJXRJW20883vi+z7l9ON72sH5dVADf/Ml2kUjmLtxolDKKERX
 XnqAUXVpeejLlan6uv8GwTswOHZ3Lj1cSQBLk5yeoq+F9OTdWLJ3KxMiIZ5EZGIjEqrg8Rk+90c
 SFR0o8Vo+AV6SRaaMPjnUHuUEM/5RXrBtDInD80mgkoO+G49yfC2NIlQmuO+7D2cu/dmquRw=
X-Gm-Gg: AZFdTZflVuECMhTqTX7haBhyZzrRTwaW8RByS0pi3UPPQkyRBP6unane1nLERpPTiy6
 tOc7SGpt401+SdJUJNqU2Euk2CysIjXldrAf2wV9CMlkPJUYmEBuwzOyj84jmAOYRrWzO1ot2YA
 6LxbbNtqt/xEX1Dki6Iv0SxOl1sldRTSpa3TRFnDbj/tSlIMH9HZ9YMZv3VfFqLzC3rWqPH6+3v
 hiV63RzoJAqd4HsnF2DMgSfo5akoYyQA9HZBB0YJuFzl2vQvk7m14S1GKTMqrX+WmVb92JVIe1I
 A31CPdUBuhkMbhjlfoVz3/qyJk5nsXE3+k1TfxiTEMPskhasD6pRLGhRUtC8IOBOyu4CCGJajeV
 o892ZQQioBiS8Dl9UY90VHgZeq62eNzmFi0s8QBoO5lsr7bbFZFUOXuz/e4s5deAXESkLFQY6nj
 MjVI17wtnGZDI=
X-Received: by 2002:a17:90b:3e87:b0:3b9:5cdf:e7ce with SMTP id
 98e67ed59e1d1-3b9702e051bmr4137997a91.64.1797599386620; 
 Fri, 18 Dec 2026 05:09:46 -0800 (PST)
X-Received: by 2002:a17:90b:3e87:b0:3b9:5cdf:e7ce with SMTP id
 98e67ed59e1d1-3b9702e051bmr4137946a91.64.1797599386063; 
 Fri, 18 Dec 2026 05:09:46 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7970363csm11031645b3a.10.2026.12.18.05.09.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 05:09:45 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:38:38 +0530
Subject: [PATCH v7 07/10] drm/msm: mdss: Add support for MDSS on Nord
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-nord-drv-dt-v7-7-4c8863a69d98@oss.qualcomm.com>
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
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797599316; l=1045;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=S2IQev/pwLj8ujwj5XozVkaYXQb5Pez+20V6ymVyKiY=;
 b=CrdCTINmJ7GhVO7PvJdC7OZeJSFAW/r2eJz3zFQh6jOREDarg2KPdIKJhPMfd3ZgKktm+RAmh
 QQK7oYWwNupDwW79SU7PS5l5rOzdWoLUV+dh9Wb6RSqhF8MAQyxTUou
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=DbaCOftW c=1 sm=1 tr=0 ts=6b25309b cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=ikCT10dxFQO67KJDykEA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: 8UjyzU9OvKSHR5-6kOOdZbCteMIrYjwF
X-Proofpoint-ORIG-GUID: 8UjyzU9OvKSHR5-6kOOdZbCteMIrYjwF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX85/CMhcJmz1v
 3GurWQcBpdCgZimqsaD4Z+bD6n0/cwmepnx/MqyvcweGL2jHhLkt3s7SCOyEkxvon5KQ0P9Xe+5
 Q2bY/cuuCkSXZIPFPJvJ8ncEVFA+Es/GoK39qtsI/nD16VRxo/T9jtHfLRwOOeJuefx9GYVN06n
 RPy6qDQEIGq/CRMz76iNq3+T1YmfNxAsTvT8FRehAJ/c48xgO0YGoPbk5iIO2A70mE6rshaYk7s
 K1hUIFdCqs8Xn/HVrQth/E1tP7TmVhJ2iTGtqHXp8DY1nKhVDsWtxWtxSaH2uvJIuY+Cxjs67oR
 utd4R7gPLynNa9ub7oGjZQTHK3sEoyrTBUCEmPcxTk4lI26ia2xZfKPZ8DaSCip/yUnwaTO/mtF
 T9Kj5BnXty1oYir5f+q3tTJjvev2ovaGmMRV3AVECJTuLxlX64bwa5CCGjvbDIugz0w2sYD4SBS
 EicL8evMByn4BI/Hpcw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX3/R3i/dgq+jl
 HSsazPAOucZSdWWN8xBWR1iNMYOzYzdEig7HhmDHpLfZObOlPBYNwxQxWspQU9xfY0jVtkJilOb
 q6BgJ5bTaIH0tpeAwQ2idpOKhhLi8WI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 phishscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180052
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

