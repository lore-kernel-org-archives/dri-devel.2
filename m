Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78EAB606A684
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:07:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PIPF88Oj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kAv1BC2e
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B94E910F988;
	Tue,  8 Dec 2026 11:07:35 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0C7E210F986
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:07:24 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B88G18R226119
 for <dri-devel@lists.freedesktop.org>; Tue, 8 Dec 2026 11:07:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 qJc9Znn4G8x+Zoi7aNRKBndnFMBRWJ1aN9587mIEFoM=; b=PIPF88OjnwUNGqNF
 Blu7gfBehpdO5QIRXWYPQNQPWh1IYP3xXpX73aVrcWQuzCUhmgkxW7+oAwOem8qe
 zm+VO+LhsrdKMQe6wPS4WZGKLkKnDrsD5h1SEGHiyTuobhG8CxnHTPS6v1u1xEfh
 3O4xhtFyRsamovt9pJbT+ZNYG9lDFboBZUXQeLufIRKgRlM1tIOSnnTHkh1xygeR
 8uzgMechPG2XRNNhifK0G1wTUZ8hR8HTz68AbUUm4J3dJ2TzFLu4O1r/9fXxBqV5
 Qt2yDCtYHz3Gn6cGXihewmiCzhAPldfpNOjMd1priQbJ8Y0YxYGJI1RXPCwONSse
 WbVfyg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee7ygjys-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 11:07:23 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-94961511b61so734277585a.3
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 03:07:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796728042; x=1797332842;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qJc9Znn4G8x+Zoi7aNRKBndnFMBRWJ1aN9587mIEFoM=;
 b=kAv1BC2ehsCBDpUQZMxn6HeWW3cM4vHDVDzbo6+Xxg0hFIv+WoKduVLgZbinZ9pJnV
 1kkQ3QyWw0fuEqew/sbshBnLaEoKQhRK5ZDkIfmZG8U3QHvS86ygcEfdoVQv0fYbY8l8
 01ee5ApJ/+GvLuzYyN3HjNtDhdt4LmvrE0NwfIClaBKZ6siM6KcmdXELTbj+m1TfPI1u
 m1KspYDwwdf+k3Phd5VCAnwXyYBtPJaUROMvtkjPAqoGKlFdvKksZRfr+1RsI5IOBdQ4
 /o+K1MCZ03vuTD9l3YCkWWvKjQmm7K32wTYFXHoblmCm8oMnw4v1o1wsMnqwDKnqn4x4
 35uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796728042; x=1797332842;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=qJc9Znn4G8x+Zoi7aNRKBndnFMBRWJ1aN9587mIEFoM=;
 b=J/39j2zFBugfXBZx6l5tqEZflf2rT782AR/GnIQyCoyWjSK9j5oLUtYkWH6KZza5gd
 7Ow72/aBRFvkueLKmE8Errmzq29sVn0hWZGsli+TvhdKaCJHnhyWMyJZOlbYVgesH4dI
 MYJ/S8OaSrp6+8Yq6F0DsiEl0jpStZejEiamlYxxhru15EKLHw0N4x2HN4SxTw0PSX4w
 mORC7KM5f/RtfF+bsVeI6Ki4qzXMnEkoCh4dwVkERL6mmPCbIP6+92GNG01Z5oS3PpEB
 QJxU32bhruVklYCnWX+fyfz+7G/xFB4hYWL7KzT4QraOoG0Ic9+Smy/5jg00H/YDGyba
 gljw==
X-Forwarded-Encrypted: i=1;
 AL+hErG9rObZTRBstryCDBk62DakGgmhfyoKH7WrwDuvhx10rzG+VPWo+1YI7ZaZFIeQWNyUntin5wuIJj4=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/ttGifd8Zs0ulV502I7pGXFcCFYGqc8kiMcP+JtuwlnpPnIxgq
 Fza8qQN4rGSXKh9a/LAw+RLA4p6QfpuZzq4jr8Um/HmO4aMKH4cJ8CZYVvO6x1Jr0plpq3mV//O
 e4eOuzJaQzrLJJJSHFSiRPSu1w02CLg+PDu8vgB3U58y9Ock0vXz9jW6+DXzaF9BoUzC8AXg=
X-Gm-Gg: AZFdTZf0sU3iChns3IUvj09ZEq0OIuNsvJMuSdmztTCtl/XJr0mn5d0YYkJcbCXwG39
 RJg1klrL02TpxO0RNTLs4OgSsEI7eO0SPH7cXiDoo8J6k3ugGzGAZ/SJV6MKraXVs1pM/OrSQFl
 o2N880PX3YRqwismLGT6RFvLZ6dQ9qP13hwcVlidhYFmemAjQBxaNeV0i6ZIKXLrCaNOUjOZzZ0
 HNUSa9VlN9+mq4Ag5mku5YbEaG0W3yqati83q65qa4uQmx8PO1P3LNgJuJT0nj6g3Xlsuqt4zry
 +akFa7Iw+/60Hc3kjS6p8SHhVZTdgNHpUx7gyd18i32/JcFwpsqjB6In52hgHpzvbYT3VL7Hyy2
 zTXKakhU2BW6KWlZqe7b4i1Ei6/yUuKaann+ANvex7NvoDaAnFyHajH4Shz2SFsP/SpNuZtYpaA
 L7R7nlPSnjLMg0iSFczfUgcpUI41iYPJanvkbr
X-Received: by 2002:a05:620a:4621:b0:949:648c:a5f2 with SMTP id
 af79cd13be357-94a82e068a4mr2035731785a.74.1796728042537; 
 Tue, 08 Dec 2026 03:07:22 -0800 (PST)
X-Received: by 2002:a05:620a:4621:b0:949:648c:a5f2 with SMTP id
 af79cd13be357-94a82e068a4mr2035728185a.74.1796728042026; 
 Tue, 08 Dec 2026 03:07:22 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com.
 [129.46.232.65]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.07.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 03:07:21 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:43 +0800
Subject: [PATCH v10 19/31] drm/bridge_connector: suppress hotplug for
 IRQ_HPD without status changes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-msm-dp-mst-v10-19-22c4606f51ac@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=2989;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=eDLJtH1w6hz1gmXRkIP7n099kzuAoscS45FTpGZN+yE=;
 b=P1Xv9yfhKuUifq/MAJTQH0/MLatDLrvJ41daqFIPfj3OK64iqfYFZvQ238iHANTWfYVhxG3+T
 3RDwvo56yl0A/4ufIAcgLD8L5myboLoEAkCHajQePaO3VrwxjttMyy4
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX6qZVbakHyi/N
 /bozmlYnJGFyBpnOead9MMRFULfv9kpepTE/UNIsfS/pE0PPPpJJRLcXXqwIDgJExtCs0bCWSA9
 8U8fPYdsG7ZSnPa8gjCm3wBS+Cm6oClXbIO/uhwqp4e4nEcGSZ/rBq3nnycLzeMIezRsjV0Rc1v
 fLio04CRKiy4LEw0h2GOVwQHsk1991vpvfAOE+YbtYS1+88Pb3KgLDlUGWhlJObqsqfS5A4N8O/
 p31GxvMUAkRC2rlk4xpQjHvS5GRbqX1Q97+r9WkK7vhPCT9g6Tx2Flu+1YUnl+iGAq8/lYJDaJD
 Ag4pLcU6VKX5FUFQwpyJ3owScbYiqbHhr+foZl4t1DlMkpv19AevDiS5BqRcGo5ROE7grpMyVAQ
 gb1Yv47lt0k9j4HKbHy3Lw4wMPflL6WHwjRgyOXnfJj9BVvP/j29pbz/75bQVXKidThEpwYbYpd
 GaZGK3dMcBzCr1eDzeg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX29X6jcv4ocxl
 fbotofVa7rKmoVwsYjO+agPQD5DFLa90sf0VXXZ1IysdutcE0EAksUcIQCYux3OyqZFq/Mtz6Eb
 yMMqvxw+5ifHb74fZVhigqQdV45Jj/g=
X-Proofpoint-GUID: Z7mv0sDXSgHtmp49QZ_DaBSkL5Wyu-s8
X-Proofpoint-ORIG-GUID: Z7mv0sDXSgHtmp49QZ_DaBSkL5Wyu-s8
X-Authority-Analysis: v=2.4 cv=OdcNnRTY c=1 sm=1 tr=0 ts=6b17e4eb cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=XU51oE-CMt0mn-qX91oA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 malwarescore=0 priorityscore=1501 suspectscore=0
 adultscore=0 spamscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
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

DP IRQ_HPD does not necessarily indicate a display connection change.
It can also signal link status changes or pending MST messages, which
need bridge-side handling but do not necessarily require userspace to
reprobe the connector.

Currently, the HPD handler sends a hotplug event for every notification,
without distinguishing ordinary HPD from IRQ_HPD. This causes IRQ_HPD
notifications with no connection change to trigger unnecessary connector
reprobes.

However, filtering out all IRQ_HPD notifications would also discard
hotplug events for downstream display connection changes on a DP branch,
where upstream HPD can remain asserted. The decision therefore needs to
use the actual connector status after handling the notification, rather
than the raw HPD status reported by the event.

Pass the event to the bridge chain first, then call the bridge .detect()
callback to update connector->status. Fall back to the reported status
when no .detect() callback is available. For IRQ_HPD, send a hotplug event
only when the connector status changes, suppressing IRQ-only notifications
while preserving notifications for downstream connection changes.

Keep hotplug events unconditional for ordinary HPD notifications. An
earlier detect may already have updated the connection status before
subsequent plug handling reads the EDID, so a reprobe is still needed.

Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/display/drm_bridge_connector.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/display/drm_bridge_connector.c b/drivers/gpu/drm/display/drm_bridge_connector.c
index c3db2fcc829a..ae76cc17f407 100644
--- a/drivers/gpu/drm/display/drm_bridge_connector.c
+++ b/drivers/gpu/drm/display/drm_bridge_connector.c
@@ -160,15 +160,25 @@ static void drm_bridge_connector_handle_hpd(struct drm_bridge_connector *drm_bri
 					    enum drm_connector_dp_event event)
 {
 	struct drm_connector *connector = &drm_bridge_connector->base;
+	struct drm_bridge *detect = drm_bridge_connector->bridge_detect;
 	struct drm_device *dev = connector->dev;
+	enum drm_connector_status old_status, new_status;
+	bool level_hpd;
+	bool changed;
 
-	mutex_lock(&dev->mode_config.mutex);
-	connector->status = status;
-	mutex_unlock(&dev->mode_config.mutex);
+	level_hpd = event == DRM_CONNECTOR_NO_EXTRA_STATUS;
 
 	drm_bridge_connector_hpd_notify(connector, status, event);
 
-	drm_kms_helper_connector_hotplug_event(connector);
+	mutex_lock(&dev->mode_config.mutex);
+	old_status = connector->status;
+	new_status = detect ? detect->funcs->detect(detect, connector) : status;
+	connector->status = new_status;
+	changed = new_status != old_status;
+	mutex_unlock(&dev->mode_config.mutex);
+
+	if (changed || level_hpd)
+		drm_kms_helper_connector_hotplug_event(connector);
 }
 
 static void drm_bridge_connector_hpd_cb(void *cb_data,

-- 
2.43.0

