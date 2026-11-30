Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67214606A320
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 06:57:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F9UPNLsg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d3hD1Mus
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A599B10E6A1;
	Mon, 30 Nov 2026 06:57:17 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3423510E64E
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 06:57:00 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AU5Gdbw1152472
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 06:56:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 7EI3+DKE/NaGqDuFvXztfJsPIeA5VMU+12yJ2qg6aAE=; b=F9UPNLsgoUpeq1Hr
 sLZMCkRsS3rImThuzUyhlChTbUbIQmaYltYoI9TOl22cPpuUKFHLXsb/5gD/79W3
 u3SS9TxS++M+CaWpXFRwmVKeyaJRj+lpIkxVSSvCy7GrScBMypXq5Add/T4FITVk
 8t2VNFWccEWMAKZFzRq6Mq0omV+0Wm7B0WW/Q/X8jOt6mMJeONrTaEHvFVwJ4Vza
 D6FFktHH0VXqWYXloun+fJN4GbQIdGBXlkd0r+V1coMkuVtiASuv1W5MqA5ZAPXH
 Ujv7vB18hvXBoC4hubjjkZWX1neUPTra2eVvGFlNJqcIDwf0Y2pMvS2IeFlIvYkL
 NCcARw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qqen0sb-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 06:56:59 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b58410c467so604458a91.1
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 22:56:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796021819; x=1796626619;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=7EI3+DKE/NaGqDuFvXztfJsPIeA5VMU+12yJ2qg6aAE=;
 b=d3hD1MusFdgqGgrAIB/mLsfMakpIiYvHMWNflvyMetLijRT6OBrvsGamvufNz4H05t
 v1ouIHwhgAYfEEcRv1IiYcDWD7QtSQoTwE6N67gaihmEgkrPso5MC6LP8UpWp8zi6431
 pgM0CzY0YGgLQKpYniaHBbDkDpRQ818lEQmT1uZiN3j+Dylg51EoLH3o+xqnCETsWg6J
 YHhd1a6rsGxIhJWaBPF5RpqjFKeus7J5dRd7Q0ueNT6OId6f/5FcFdA9w6Ll6QId2XSt
 J1I7SsrF/foLSq2Rw/bAjlPsH+WL38ScjKCO7kWJaeTC5d2NVY3DMWSgHQnJAJGFnypl
 plpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796021819; x=1796626619;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7EI3+DKE/NaGqDuFvXztfJsPIeA5VMU+12yJ2qg6aAE=;
 b=HeJ7JdVUgZ5ndLHGl4vysOAKRrVmoi6MhPN2OcCqfNATtkDlA2y00Emi3vGk8fyj8i
 6/crsMiclb7MFeeEz0DEIECmkAUiOZXQzKPosDWx/7Xfh310GIvockNiIUnNGYY+OKPr
 vUlHBmvm5SE1767IHkbgKx/VwEgFdu2ZLYNM/D0wZlO8koapxtQfZQj7dtQHj0HGVmCm
 fVDek1jEeCI0EN6UUqd5hVXLK4hU7Sv1yQsuDZKhgVdv5Uh8RuCBW275aOL0DJWR03Sg
 o1Pqe6IRCBwq95jaHEdPol5ay9T/AwIVUTD6C02nyuiFwhaHNFPJEhZ5HMAOkv0tpmUf
 eDLw==
X-Forwarded-Encrypted: i=1;
 AL+hErENzN4Miyco20D8cILGvG8NjyLqxvLx79fpSeoF6sMqXu1gndoD0V4qB7FepepDHloscGhPFD91S24=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/UWN7/3YxkV5yJfVV9SGEka3XBtzw2Uc4NmEECRuOLYuQPD0pV
 2RaWZKfpW1wOv580G11ZM4OeN/gDYNPq38wJI+stCPL14ou4hxxmVMffXqo/stGs7hCGQRSZCuV
 HRg5NzOOiUEyiKhbNGfRbVflhqTnWufuVfNhbUU7zN6CBNS9OBGq5S9KC7Uzh2b6By3BRCa4=
X-Gm-Gg: AZFdTZd6oSuouP0cbiKMGVjf8pme2oSdmU02eoq/jAdymufkl58Y/4TtBiKmVKF/f2g
 R3wg+fdUJhq9XlluSPNVxmT6+mOEMOwmhKl+Yxj1FK8bSLQ2QZo7hNj9gcCnswuYYAikSVhyYm1
 gFnDJDCGdZ8nJcfaTYJA1VJYDYo5Zq1F/YHnXViP9xplJuW2iyZP/zNvnI0hLy4H6TQQFqwqBjn
 0gryYlyKQSX9qqGmHk7DINDBZGiGpvlSP0xta0ZqVfwC+bJpzK0AisXR4siXMrF3m5rmC//AjOU
 C53EnAk4VHUhKGWVL1mQeTYnVdKSFl7OhEaGvpSLcPflpLsu4x1ezcgebmO276Gchs/YXHgIvz3
 ssvAmiokvcrKe2bG7yJzX2dtj4EnsaxebCick4yr86Ccnu9OYi5P3yEMfMBPucKQF7NRJSIxaQc
 MqVjw272989nnhInc4zwKrtzTO
X-Received: by 2002:a17:90b:2e8c:b0:3b3:b373:6a6a with SMTP id
 98e67ed59e1d1-3b41c9e45c3mr33283254a91.28.1796021818953; 
 Sun, 29 Nov 2026 22:56:58 -0800 (PST)
X-Received: by 2002:a17:90b:2e8c:b0:3b3:b373:6a6a with SMTP id
 98e67ed59e1d1-3b41c9e45c3mr33283240a91.28.1796021818503; 
 Sun, 29 Nov 2026 22:56:58 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com.
 [199.106.103.254]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5639e13f7sm8537270a91.12.2026.11.29.22.56.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 22:56:58 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
 jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
 airlied@gmail.com, simona@ffwll.ch, quic_kalyant@quicinc.com,
 quic_vpolimer@quicinc.com, quic_khsieh@quicinc.com,
 jordan@cosmicpenguin.net, konradybcio@kernel.org,
 akhilpo@oss.qualcomm.com, antomani103@gmail.com, smasetty@codeaurora.org
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, yuanjie.yang@oss.qualcomm.com,
 tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org
Subject: [PATCH 2/9] drm/msm/dp: don't depopulate the eDP AUX bus on component
 unbind
Date: Mon, 30 Nov 2026 14:55:05 +0800
Message-ID: <20261130-dpu_unbind_rebind_display-v1-2-c335387de1bb@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com>
References: <20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: gzKRgZdKAinq1P51fhRdrpQDbULcwe0u
X-Authority-Analysis: v=2.4 cv=Uv/2pOwB c=1 sm=1 tr=0 ts=6b0d1e3b cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=3kUChtqXPeFD7WSI_4IA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: gzKRgZdKAinq1P51fhRdrpQDbULcwe0u
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfX47YaZy1FbX6t
 XYmqr62ueIOHiEEmjzpchavMkoGHyRu8lRSLv2HFgjvcQoPhcPW04n6eb+YjrJ0SOXWf1zyFBDv
 C5p6UxWwQDMi4vmalSl16GYnYFzxNG6qYxUQLzMVNJ4ZB/kBTFBjKH9gm7xgXtKL0qJuKXoDRBu
 Hv4qkfruSE1/qVc9dm0uDrCkOjvpvSbeZeM+Ai6xGyiNZcKQEPUUMC1h7uC+bk/e3tLUMKM+9NG
 tefX3FHeA7sJz3UdPhhuiyR7QO+0PDeIrYC0nmE1USCKRDiAJiPzG9lmaa1VdmqiiwcpPioW1tz
 ySqoW88hxjs0yO/T8wPq+oYa3tmrKOuyM/FQuD+Q5FGsuDpj4mHQoZKNtIWyDWg/pMgOoi/QVwB
 VvUwq3rAImTjK0PsBbvBu72kg3Pwrhi3AD9s9EWN/OM4ZfaQmCzwnQtf19RVGkR5y7Ry2ZSNpRW
 YTuLv+Z2bfgZrQiqY8A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfX7uSMXdpYLrm0
 njpg0FCk07NLHzye0GsbIjXgZ/I6wbqZ88Fvd1un49FnXkOd3B3hqIhoNsBwRf2Zk8fP9MXyQYO
 6ZlnU9gjnQa1NU86HdaEK++t8Ni5OKI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 clxscore=1011 malwarescore=0 bulkscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300027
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit e2969ee30252 ("drm/msm/dp: move of_dp_aux_populate_bus() to
eDP probe()") the eDP AUX bus is populated at probe time with
devm_of_dp_aux_populate_bus(), but msm_dp_display_unbind() still
depopulates it. This frees the panel while dp->next_bridge keeps
pointing at it, and the first connector probe after a rebind crashes:

  Unable to handle kernel paging request at virtual address
  0000000800000000
  Workqueue: events output_poll_execute
   panel_edp_get_modes+0x1b8/0x480 [panel_edp]

Drop the depopulate and leave it to the devm action registered at probe
time.

Fixes: e2969ee30252 ("drm/msm/dp: move of_dp_aux_populate_bus() to eDP probe()")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index c0c150e2c575..895174e04731 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -239,8 +239,6 @@ static void msm_dp_display_unbind(struct device *dev, struct device *master,
 	struct msm_dp_display_private *dp = dev_get_dp_display_private(dev);
 	struct msm_drm_private *priv = dev_get_drvdata(master);
 
-	of_dp_aux_depopulate_bus(dp->aux);
-
 	msm_dp_aux_unregister(dp->aux);
 	dp->drm_dev = NULL;
 	dp->aux->drm_dev = NULL;

-- 
2.43.0
