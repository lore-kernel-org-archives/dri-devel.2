Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB39E606A33E
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:08:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LbvtJkgj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a6RlIBIT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0E1D210F99D;
	Tue,  8 Dec 2026 11:08:17 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 11ABC10F99A
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:08:05 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B88R0Bj2100393
 for <dri-devel@lists.freedesktop.org>; Tue, 8 Dec 2026 11:08:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Cwe3IAwN0l0Yem0ZiSob2DjKTLXUug46GQdyfrec8hU=; b=LbvtJkgjrFnw2YKr
 4XXSjssF+84Y0ZcuksKlisKTwd5Z0SxUL9ulZMklrqKwXTQaQludaoXYa2Xhog7b
 7iRW/+livXTl7kIpuvX08bI4W/q6izSY1O8YhBRlG+TqBFQddcaaK7w2rspfD/P/
 Y6UXDmga6xmfspnFrA/NG7L1IJ72fmwxLgIDe1cgoBb7J4OgFq4rSRQyFdVASg5P
 brPW7THpicnmb7uDOTHo1WAnruE/XWK5uRjgawbyUJeFyzS9hHBLHeV4f3O32pkw
 hUsqOovPNzAHt45fOwTFpBhLKi/0OKtzBIMGx93Q0Bh8ASawbveWAMEZ5EVVNjMZ
 tqp3pA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeed4gj7t-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 11:08:04 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-949dc497896so477474785a.0
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 03:08:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796728083; x=1797332883;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Cwe3IAwN0l0Yem0ZiSob2DjKTLXUug46GQdyfrec8hU=;
 b=a6RlIBITf947rICZ2/utPue+0xdkxTXiFC/lGTFMZsWgX+FHCVMd1U545r6Lx1bsIA
 ceuKomM4O4DX6CGot2rKgmUeQHuVzULKpMD1epREcDbSQkBEbMPhgCLjmxPUJ81XeJLQ
 yrJvyFn+QISckrvU7NVTTiKcmZYDDDaJjnf4ltfb3SsfacofJk6nWQYd5n+M6Gmh+Rgu
 ZsQpJkOxYaOYQoqpujaVSy39nS8HbyulXEvfUJCk0ePW7L9tJoYHchLYIZtJmJI+uRhi
 WrlnNqAPBTGmxweyh2oh8Gg9W8Kt75mBqyOLMAnIwKyGerfw3FLth0dN5KHc/6Ysvjkp
 0Q9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796728083; x=1797332883;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Cwe3IAwN0l0Yem0ZiSob2DjKTLXUug46GQdyfrec8hU=;
 b=dso3W//cK8HgIiTeRoms9TKo6wXovj9zi83okUPO+CKsZB5SE7DesroKmUHeCSlUSv
 UR8Bl/nDFTiWJkM7d9wq44W/g2psfd/kA7i+VZveHNoqt0VPEM7UBHsdOYEFpGUPfnx/
 10khZJT9grVlZRRrhUwTVkoigx75X87ebuQ2270RIeA72bWY1R4wemBGfjaTVPnaFjuK
 0GchN7fl/bum9pkT8/QGenu+6Z2A6lgsuHHwi2UcAknWOX7x+J32ah87kIbCXQs0JOw6
 ZxJfbnBKua84+DhSy2p1YvUPeXbXoohD4CQZm/cK2wuCm9gKiHrRGa/Pyod9CJfPqg2S
 a0Yw==
X-Forwarded-Encrypted: i=1;
 AL+hErEpiCRKh5Laok4usKYe+rwINtsx/FCirj8BzfnB48AA45cWEV3lrI6DJC5ear7+UIfnOUBt05+t6gw=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+wruH8ZTpKaopbXJSPCeIicNHmOKH0LMDIvyEE/bNPLFrL0a/7
 elxXVCDWHsnVo3oTJFc0mdIBX6/Mp2w+ryIFRa48iJb2UJGA0ZfQHsOdoNZgRdleTlZVZbNZ1j5
 nS3lludsgNpLf/eUGCcahhw0nRR4ysaXudoSjeRySXaGjZCYo1q9bPBaZz3xTmDW9bMhpeHU=
X-Gm-Gg: AZFdTZd9WH9ZNy6H7HfS208cuPwQ8PvXzAAUO5htvsRfwRbfrMGa46kjzVZc8kpmiur
 jYuDu7M1NAjwq9muaDGAJ84IZ3rrEBg+pfMzZnVQQN+bVEYwd+EZ3CvhzleXuqWMsSzT2ccVfiZ
 XNkhYnWBLRCRJJhsaR/NaUSojCOYj4tVE5yYN7XDt0ckGbMOJnt9b0Kqk4qzTW9tgzwLPGNs7kx
 fd5mobd2z3NyMXLf5Wwoi2N9wsddxOPy6t8/iVvAumA2rz+puwL9FywRb65k6dO2ZMvkRLV3crC
 Ls9aN2aJcZKqKgWGXFaD9UD/eQFSUY8uNY2BxDXwVrjzurSQl9nU6xpdbQPglHS5npBTWB8V/nl
 2kWMxj5CsYLqDFcB28aJlXKZ3qT/i38MJKkyRDtCzg5QFrvEZzO4xIALH1RFg456gVcsoW6+Ofq
 rNVVlvkCFXjWqjcVRzT9bBeTtghVFJgK6ZXhEk
X-Received: by 2002:a05:620a:3944:b0:949:7427:5e7c with SMTP id
 af79cd13be357-94a82e1811bmr1907364785a.81.1796728083399; 
 Tue, 08 Dec 2026 03:08:03 -0800 (PST)
X-Received: by 2002:a05:620a:3944:b0:949:7427:5e7c with SMTP id
 af79cd13be357-94a82e1811bmr1907360685a.81.1796728082861; 
 Tue, 08 Dec 2026 03:08:02 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com.
 [129.46.232.65]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.07.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 03:08:02 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:51 +0800
Subject: [PATCH v10 27/31] drm/msm/dp: ignore IRQ HPD latched together with
 an unplug
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-msm-dp-mst-v10-27-22c4606f51ac@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
In-Reply-To: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jessica Zhang <jesszhan0024@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Yongxing Mou <yongxing.mou@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=1164;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=V6/ORxM6kpu7+T/vCVMZjZw/mcm/aebZZOdlXyJtbTA=;
 b=m+gKniGtpUTFNRMNd3vyOojvLlP6r16vUtJiG3Afvpr85nE233qYLj+WeHJyJclwq6uLUpbVv
 S4HL80UmUKiDcbKy0QU97+hGiuZr1NhXif6Wf817m9jScZgPrIXf1AN
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXx6uUjKvZdfrx
 gVPrnE7FFruumqsBEs59cs1i5TsrS9q7Q1aImE8+qU1IM4UcGaqmooh616OR6McNAgC1S94GEB+
 zs8AMdWZ9SxdS1C/px1oRVInGMF5h3o=
X-Proofpoint-ORIG-GUID: s_B2iL1ZMuOjreb94zknsdSjRrpsYKlx
X-Authority-Analysis: v=2.4 cv=e7yT2qp/ c=1 sm=1 tr=0 ts=6b17e514 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=GWmhsmQFvB3G8ctGRoAA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: s_B2iL1ZMuOjreb94zknsdSjRrpsYKlx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXwi1lPwA5GldG
 t7jhb3sLbSbqWyXr8v6Kx3uNRTGOnK6XoACrAqDBKXgKTkYRZncgwrqEAr/6wT+zjUfknVHAmEm
 LOJmaYEgliaf1st8lez9LTye+E6BPQBZq5Ta7RI84H4VBe/rVEDxTJNF6W5zlB6UoP6F87/V08t
 1Oq7s9uQslA9zhJSRR4W/3qTrD9ZBOotNj9zXDQOFZMs+zv5xjDuT9Pkdz7KsOW0mqHNveIzPvA
 LyGDlimrFD6zwMzaqRWRcsjWOgSrHTxGeTaPyzctuiWmLquCVLE86TGGdcukMsKxzRkyxASJxrK
 UIiFpewRlZ2KT1PfG6mcaENbI7V+dNZAne7F4dUBfSscpyaJ1gKJNulYPfm//3lcdBF0IT/uLtc
 HcYB84rvf2YyvgspXQt6O1/0Jph+xav4zSd0JRE9zgp4OslCCUDUN1Efg5p/BIgghVKjGR31tFU
 Uknk+cwlb1uur7eP8Wg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 malwarescore=0 phishscore=0 impostorscore=0
 suspectscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037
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

IRQ HPD can be reported with a plug or unplug event.

For unplug + IRQ HPD, ignore the IRQ because the link is being torn
down and the IRQ may be stale.

Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index ab6f4ed239c8..30a4ddceba4a 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -1135,7 +1135,10 @@ static irqreturn_t msm_dp_display_irq_thread(int irq, void *dev_id)
 		drm_bridge_hpd_notify(dp->msm_dp_display.bridge,
 				      connector_status_connected);
 
-	if (hpd_isr_status & DP_DP_IRQ_HPD_INT_MASK)
+	/* Do not access a link torn down by an unplug latched after an IRQ. */
+	if ((hpd_isr_status & DP_DP_IRQ_HPD_INT_MASK) &&
+	    (!(hpd_isr_status & DP_DP_HPD_UNPLUG_INT_MASK) ||
+	     (hpd_isr_status & DP_DP_HPD_PLUG_INT_MASK)))
 		drm_bridge_hpd_notify_extra(dp->msm_dp_display.bridge,
 					    connector_status_connected,
 					    DRM_CONNECTOR_DP_IRQ_HPD);

-- 
2.43.0

