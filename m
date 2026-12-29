Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5083606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:50:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OnchOCKW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ya7y7zL2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3B0E110F780;
	Tue, 29 Dec 2026 15:50:30 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B3D0010F752
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 15:50:06 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BTFV4VA2047393
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 15:50:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 pJB0FiFaBj3uhpP9eDy0c83DnYcxUYBWfToI2Yq4sYg=; b=OnchOCKWuEQvLCWK
 5Edu2/yiOhCukfffHF7m60THPxb+GCJ2z4nbwEmBf4DD2TgNgCsYHPVR3cwEuzQ/
 teIJkm9kTwn5+GLILSLwO+HDs664miTVABa+GvZAUNq91FGLiz+Yf1OPMj2y9T7q
 sSdGAEW9+kkXcKRSdnUZgvCTWVZVlBp4RM1f0AA/vwnQnapt0oa4GaW1CtL+1vwz
 RUkRUxgohgrRipnuif47U9nuR3LOsJbUwbHrRJvWZrxSJdJKEYRYgtFllgCxr1K+
 g2o6XcU2LtBqAfEr7UxZ993SRd0y74qARVy4iczLd0i5jAk6yJiEntjPNOjUXl9G
 v3bsxQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juwstu9p6-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 15:50:05 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3bc4d101c94so2391002a91.1
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 07:50:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798559405; x=1799164205;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pJB0FiFaBj3uhpP9eDy0c83DnYcxUYBWfToI2Yq4sYg=;
 b=Ya7y7zL2G3BMjB9mKMINAqRTHrNvqtLXsm9uktDtPLqoFDRMJbjcK9Onhy/eB3lCZI
 cN6avgE78rxF48HSVeKFkXhPy81wtG1rHNTXaDQx6S7W4kUK1dTSu6LE6ZxUTXrNM4qI
 DExy+51VGtL/ytEQQjNfnSzjcaETtFVje2aKOOM3G/9EEP7jeE2lcY/Lma/XVynAThap
 EGSvGQn5WudSW3+UT7S/NhKQ/GW++3TY6Kf1kmi/AFE3xplB+TE9nZOiacDRqrbIeri7
 CiD0+Cz/Wcex0+tVgry3nfMKEwLGapcM5kB8eoBTgMRQdhtQ1kOw+cYl9+hS5EnX80Jn
 gXTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798559405; x=1799164205;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=pJB0FiFaBj3uhpP9eDy0c83DnYcxUYBWfToI2Yq4sYg=;
 b=b7Kcc9kHdFCVn97OSThM3uIVcBmK5YVGehaZJRBttmgGLv5Ffx8PzQBPYBXO74FXDL
 npKauxZ8CW+c0juVOstZuVx/WCBwCpqGgtDbxNtSvmcZg+eGgiIhfDWpF9cjHwJF4ZZW
 kDf6m1yihhpWmxybRHgm38v8GZqMRcJR7iadh98RaCJ1GRu1PfsNCYEudGnqffkqlBbT
 hvT0ZE/QH97Y5wJCiVz272qTZO2As1RUJz/yRkPtlmydnMimKkLSnSdPZ1J2BXdCOW+x
 2GttLohINygrECR3i4wRs0U+HVmFiifGCSY0v+hjFX5PyB4KWPUrLiO4Ds4bfmbukIg7
 hyig==
X-Forwarded-Encrypted: i=1;
 AL+hErHEEf55BP2hjCQwAKSmN6dvH2ZfrXcTgjWPqL+MV5GC8VwiqRN9fIs89td88zyhvnMEG0I+SRu+6io=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGibXONQxiHBf8daT8kH38bI15C6FDJBQ7f2bClDx420MJElH9Y
 N6q0jW+em/daghnzZxVA5EY/4ha8sZBvAgMqpA5kzPV/ZeNHP9cQTucJ9vXuXi+PQa9xRb3TP0G
 nzQDZlIBX5Rlgn9MyCPsy5GEqm/hzL7lhWeJ4qifd0EfEqNPLtg91X9iZgeagY64efoXDSDZqtU
 /po84=
X-Gm-Gg: AZFdTZfA6rr6J97/H9nQR4banx+u4wVR4TDrckU9X/asOFz8vvfcTY5fy2iq3YlMplW
 oM4LenxpwsM7GC2ivsvwZyGLuDBYF2X1bNiFrJJsZJl0t1RQFL6XJ49F276mehADQRKWgzfR5lt
 kP7WNle1E3z+HZYHhecNsNaJSz8P3B45MCufZFi7WjynWrTyZLeOWYXThu2XcpccbF7Hi56L88Q
 O/rIjc10BaTnGEqXfi0PtsSNm8+ssRoFyfCZMQfJ9QzlzKE2o309fAm7/s9+9cfNegQ7+8g4MDA
 3V5haUVeeQ2ugijWGk+FXlITEge6iayxQ2CBnaKaHP9zw9bQJB+lNVH+YD/IjW7zv6nO+PxCgoT
 yBUN4ssbNBd8jWwSBlnD6YpfUjUw0GsomUZ/7F2J0Hc0ZPCZHlZLVc0UyXCeCRUKGh0w+rRanZX
 Uch4ZS9BZWFg==
X-Received: by 2002:a17:90b:1c09:b0:3bb:af05:8b5a with SMTP id
 98e67ed59e1d1-3bbbb7cceaemr18896851a91.37.1798559404699; 
 Tue, 29 Dec 2026 07:50:04 -0800 (PST)
X-Received: by 2002:a17:90b:1c09:b0:3bb:af05:8b5a with SMTP id
 98e67ed59e1d1-3bbbb7cceaemr18896823a91.37.1798559404004; 
 Tue, 29 Dec 2026 07:50:04 -0800 (PST)
Received: from hu-mahap-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7a433861sm49368658a91.17.2026.12.29.07.49.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 07:50:03 -0800 (PST)
From: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 21:19:24 +0530
Subject: [PATCH v5 5/6] drm/msm/dpu: filter writeback modes using writeback
 maxlinewidth
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-lm_fixes_final-v5-5-a8f2cdba78cd@oss.qualcomm.com>
References: <20261229-lm_fixes_final-v5-0-a8f2cdba78cd@oss.qualcomm.com>
In-Reply-To: <20261229-lm_fixes_final-v5-0-a8f2cdba78cd@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Xilin Wu <sophon@radxa.com>,
 Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Mahadevan P <mahadevan.p@oss.qualcomm.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Jessica Zhang <jesszhan0024@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798559372; l=1672;
 i=mahadevan.p@oss.qualcomm.com; s=20250923; h=from:subject:message-id;
 bh=zvEVmvSDJ9JGtMbzEHfewfgahKSa3TTN53UwJNkaaCs=;
 b=d07DKrzKlEMGgjhzXpDQaUlTs6BT/0FUAarS1MF6W4oUTswoGbURWNIoQuBAstlNAf+kX/SbH
 vaH9Y/KmL8SAPA8/3D/JIk5IRT6nluGUFjVAPJr5MJo4MslTtLueYVz
X-Developer-Key: i=mahadevan.p@oss.qualcomm.com; a=ed25519;
 pk=wed9wuAek0VbCYfkANx7ujIG4VY0XfCYrffFKPN2p0Y=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA2MiBTYWx0ZWRfXy5Yzpg/2vnO5
 b8hZH0wwwLoY1UiOC252yDIL7w2loFj45RHyZyAuLQs3jBo6fObJ825CWXGKrac1cAY03nTDFv/
 sbQrhebMZAWlsKrjjhs5T/rvG2J9hks=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA2MiBTYWx0ZWRfX0Zj0eMiet6fu
 B1ghVWIIy8NFZIvlqrXFRHla5VUfrSk+KKZa8c1UJG7fdacjZsUq4aOKhP8pCRG7os/pWUax1/7
 92HwOOg/MM7u+akl3pm7AYsnVyq5PpsHncsEAH0UTMiBFmk1phxGdNdyTCU0N8X8t3cFXWxDLRH
 T0sLth0xT1FrTu3/RrRvwX6AVIaY0C2usVlVuPDyffkrvfqug+Nlh7dvd+mAd1WJR51fKRMiTRq
 Ncd9VI//n6n0lZbVrnnMNQaVUhW8FuYpDbCcOanUTQncXjsq7bjbCnnjT6lEx1J/vj9a0i30Cri
 5AkJaJ0XEKBcjH1bDVd9xOGyyMwGWIhi5ASLO3FNeddNIzZ9mfBuuFvelmW0NRCSKS6nRQ+AfWd
 fRD6F/18WZwz+X7JBW3bNo2Aomg7ZlnP/w3VRiLB/3f19j19nV3RIyLabKkSjf7XwWOhAKoHc1J
 ILtMlh5uDZCQNfFS/+g==
X-Proofpoint-ORIG-GUID: YwWjEOyZMTr1MKrwkOi8oLlzdJZ3WEcJ
X-Proofpoint-GUID: YwWjEOyZMTr1MKrwkOi8oLlzdJZ3WEcJ
X-Authority-Analysis: v=2.4 cv=P9yvFSAu c=1 sm=1 tr=0 ts=6b33d6ad cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=K26iOwrG_T4ePdtMxkgA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-29_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290062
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jessica Zhang <jesszhan0024@gmail.com>

Maximum width of the writeback mode is limited by the hardware buffer in
the WB block rather than by the LM properties (LM doesn't have an actual
buffer). Use the actual hardware limit (the writeback maxlinewidth) to
filter modes.

Signed-off-by: Jessica Zhang <jessica.zhang@oss.qualcomm.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
[DB: fixed commit message]
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_writeback.c | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_writeback.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_writeback.c
index 44797c9443ac..25f8e47bc9d9 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_writeback.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_writeback.c
@@ -15,14 +15,7 @@ static int dpu_wb_conn_get_modes(struct drm_connector *connector)
 	struct msm_drm_private *priv = dev->dev_private;
 	struct dpu_kms *dpu_kms = to_dpu_kms(priv->kms);
 
-	/*
-	 * We should ideally be limiting the modes only to the maxlinewidth but
-	 * on some chipsets this will allow even 4k modes to be added which will
-	 * fail the per SSPP bandwidth checks. So, till we have dual-SSPP support
-	 * and source split support added lets limit the modes based on max_mixer_width
-	 * as 4K modes can then be supported.
-	 */
-	return drm_add_modes_noedid(connector, dpu_kms->catalog->caps->max_mixer_width,
+	return drm_add_modes_noedid(connector, dpu_kms->catalog->wb->maxlinewidth,
 			dev->mode_config.max_height);
 }
 

-- 
2.34.1

