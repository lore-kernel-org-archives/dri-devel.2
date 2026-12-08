Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 931B1606A33C
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:08:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dmSQI8H5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EsRdsfj5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C324310F996;
	Tue,  8 Dec 2026 11:08:01 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7951910F98A
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:07:44 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B88Gira136121
 for <dri-devel@lists.freedesktop.org>; Tue, 8 Dec 2026 11:07:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 8NEBYoDDydnNIWVOi5QWoaNaOPRZiLjuBxh1Pv5nzs0=; b=dmSQI8H50XaSDwSW
 kEW1uM8E2ZWLsAATuqK7tN5HQA1/vrigB2q6xnaE4LMQsxD8xWkZaVc3oHiYBjuw
 LAp5+sMpVbibYdQeh8NmqYFvr5nj6XM3vym8dbEL6CMRI6f5GCJirCH3ssthBnma
 RsjG3ENYUwrXBzG3rEfIBNgEIwjxXeOuepitk8NcDcDzz1ucIK009BgTxNdrcrH8
 Wx/zW0R+DZSqsZVGwUWCW9ipNE6qKwrNSqDAw9YRZJP4dIgbBYoeUBKR6zgh6mX4
 7V0rFQj49+bQrC1jWU5UT/So7tUNpGRDPhCFVZGR5CK4yWwUvhkOd+4k7iX0nxOj
 J9Kzrg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee890k9w-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 11:07:43 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-94a75bc3bf3so664007885a.0
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 03:07:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796728063; x=1797332863;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8NEBYoDDydnNIWVOi5QWoaNaOPRZiLjuBxh1Pv5nzs0=;
 b=EsRdsfj5tXHSlvHjmHsc5EwVkjVZ/NKJj4xU1BoG+iYw6KHpLS5LbsOnVn9t/dx6dJ
 m836cJPqexxK7rknbz6z3IXPHe0wUfZb7D8U6WskD5kpX9o+5429MjeqHQLpJR9QgBUp
 58zkoo6GiAyiIAJAD7zky2zx2/bHybQTizGd0dt1fGl+qMzUKsLQ3ipr/kcLyC3Xf8yD
 mCtulvvQs70RlQpWAVMyoeogUnXAwZokFmo11uxrj0ZuOZanQxUYLoyItLxiuYZe4Pym
 Vo6mlSflYOZVNzN+5AMeno7UffZO16wTt4GFASDehIQeqBwDV2i/MO6r75KIo0s8DwNW
 M9QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796728063; x=1797332863;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8NEBYoDDydnNIWVOi5QWoaNaOPRZiLjuBxh1Pv5nzs0=;
 b=Cnz0xRZAQLt+y4ztm1NQPfhWBdwFt2jJKScauqgWABosHFielC5ZV5+kpRp8gfw8UX
 D7LCrfvgfnecfjMRQu/mqJF2iFY7d+VQpb3a6PR4GXlFxrGUmqiIdRB6UsErnfq3AbQ4
 diMrUhmmpH2MXZ2YWbQScqC9CREPrn90tSPwVNAK6JWntODs3HAMMNsrDyl2sW5YyIbt
 G5IrMzUjulXvJ+G88K19xbQBnxjOuH6FkBXkFtst+MfBm9ctp6c6XAeNsN6DBMT6mE2p
 Of+nqZGfTg7L75d0vUL9heyfvvfzOrch9UIYIegziMycL63ES9jVkrt5Y62M0EwJ3Wxj
 4u2w==
X-Forwarded-Encrypted: i=1;
 AL+hErHyusn4wmPqV6ARk9QpIOM8X+hHMBa53YZ1E/cUYdUqnI94Le6uqP69GYQWcFyOGi+YlY1AznCgFr8=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+kY1nOiXw4MHHOla10moYR8XPtQDrx6LvBBcJFns2H+ZmakbM9
 0rI+mPlQw+8oJM0BABVsdUFs31ziN72iX9kOUJ5CqKHh6uJBjDhjarSlkEPKnLVXv0C4e7FZdle
 rJKm1SDEn4SZpAQnuQYz34DwYNHnxZ1AW9V33cdTB49uyXWFpIE1CUpw030llEmxKavdYZAE=
X-Gm-Gg: AZFdTZeqQQ0QxUrmfkty4KFioVCxiKGZs8NtcRnHG9tzsPC9E1eATiL9HHL5MYNrEsd
 iZsMa+PZYkR0b0WFZyqmfPqYqYxUO9U3s9bMWsgCc8kqRSLLEFA09rwFfetjj123HGJXwZUJGoK
 sNPVZ+x2YGv9fhTU0VRgmiVbQLn/yr1q0Fo9bqIaCGcfwaas5LYl8yK3mkhX9esfziD88ZVLjfk
 jJl8jsSAnuAIgA7QcdnWadIb2Y1WcA2e7ujRELjYTNxRl2k8jJQ+QcYTi3OoA578luzxCyK1DoY
 QEp/f2xS7Sei/T4Th6KryLJ0k21F1MQQmQTLykmX7rBqbP5mtYe4SrEprTgDrO31aZIIFBroG+A
 KGjAFaEz3ZQLz8y1blh1xAw0TelXhjEmxDfMj6OByfL74bgcKe3jMNjIaBz70ViQViYw5xAnsUW
 DyrXQa+WTxVwkrmMKc6CNDozhWNTvBSZhSUNck
X-Received: by 2002:a05:620a:458d:b0:949:6193:acd0 with SMTP id
 af79cd13be357-94a82f12e31mr2011117385a.81.1796728062833; 
 Tue, 08 Dec 2026 03:07:42 -0800 (PST)
X-Received: by 2002:a05:620a:458d:b0:949:6193:acd0 with SMTP id
 af79cd13be357-94a82f12e31mr2011114485a.81.1796728062398; 
 Tue, 08 Dec 2026 03:07:42 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com.
 [129.46.232.65]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.07.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 03:07:42 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:47 +0800
Subject: [PATCH v10 23/31] drm/msm/dp: mark the SST bridge disconnected
 when mst is active
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-msm-dp-mst-v10-23-22c4606f51ac@oss.qualcomm.com>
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
 Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
 Abhinav Kumar <quic_abhinavk@quicinc.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=1111;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=qqcOApmztugBxvVAeVnInPaZAko1cG+ANAr0DWi3F1A=;
 b=GiEdtZHYdEW4rnaidoIrP5SUiz7LdrfCxJGePucVy9mCMi+gvgV5O8pPS/W0UuHJffh6zBRJe
 HZpkyCumnqECWoxfPnOzUnZDqytCqdnKi37fODNUp+YUA84yW/3hIyQ
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-GUID: mjCZsnpwQGQp_eSFQ02g2FG0DVP-pB1s
X-Proofpoint-ORIG-GUID: mjCZsnpwQGQp_eSFQ02g2FG0DVP-pB1s
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX9jiTS9YzOXNB
 VzvEmgw4mSqW2Fweu6KL+SpSryOWjzWOb/IF9ZaizGVYr8r0hq2KgVzhP0eaEYQp4oOzl5kWDox
 B3D9n2Uf3FzW7Oy7aLtAdIsMnEuIarGaMMC8lAJle/D7fUrVT2osWnzVsLj8jnFnOVuVBvIivue
 F9cGG2EsOBDK/HqFN9OKUbM3ViQaZDbfz1i18AVZLVmWlFLCHRJ9zf5FdOi00pwll/QvsyFj/Wr
 2ETv9ou0eWyAeXmhlSqE1W2mvxtXzPky6BJh58NGGKKI1GTTzCUhwlvqV+lKZVpmmdMkwAl1axj
 OMwRYbnAv6C1YcoyQk/FgRU81wAbpqQK0tCV6k9FgMhQnyNg1m6Fz7q6txnCkz+gip8VpbiWum+
 T2NixHhP6MMEpflYCGsDGonejKam0Lq0Y25qH1M4VDrNkgmOaAKvLzl3A4Aa4uF7VtGxvY2bt5X
 +2WlIw/ZB2suCvMzoCg==
X-Authority-Analysis: v=2.4 cv=KIvPn1Fo c=1 sm=1 tr=0 ts=6b17e4ff cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=ao9NmXljvuVdf-BuN7wA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX+KOplWhSfp4Z
 LxhqueN5xh7jC03dnwEcViTckJeJnp3oLTjj2DjY2z0sec8g9HgFU6xKGSj6whTBqw6mLHQXGrP
 bO7l3sfeV7/3Lxtdks6aSTiiW9oHVRA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080037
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

From: Abhinav Kumar <quic_abhinavk@quicinc.com>

The bridge detect function is only applicable for SST. In MST mode,
connector detection is handled by MST bridges. Skip detection for the
SST bridge when MST is active, matching the behavior of other DP MST
implementations.

Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index bed5005e0ff7..7357f20ada69 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -977,7 +977,11 @@ enum drm_connector_status msm_dp_bridge_detect(struct drm_bridge *bridge,
 
 	priv = container_of(dp, struct msm_dp_display_private, msm_dp_display);
 
+	if (dp->mst_active)
+		return status;
+
 	guard(mutex)(&priv->plugged_lock);
+
 	ret = pm_runtime_resume_and_get(&dp->pdev->dev);
 	if (ret) {
 		DRM_ERROR("failed to pm_runtime_resume\n");

-- 
2.43.0

