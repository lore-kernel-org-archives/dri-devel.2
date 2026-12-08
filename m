Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89AB9606A685
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:07:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fTm1VWfW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GjuNs9NB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C4FA410F97C;
	Tue,  8 Dec 2026 11:07:41 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0B7FD10F97C
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:07:29 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8A7Nck1189270
 for <dri-devel@lists.freedesktop.org>; Tue, 8 Dec 2026 11:07:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 xWeeAvzEiI0dYWT4+SCAfXAQrLpXAohPi4IigJ2qBH8=; b=fTm1VWfW94FZNpq7
 5aQoN/QBg+1+GRT/Q+iNBdF5Q8JyN1ohkXvtFMyzfpdbsu+cBiRXcRq5cOtLqy1Y
 NYiEo7XA/6ZmygLN34/pjmjLLV+9oJ78E3+WqIbooiCfFjWKhrnZ1reB1NMpBuLS
 QyFdhPiQ8NCgLl8Bim5c3s6L4J6w5kmqmAxxXrMk7WUhEUkO6hfDrGPfbHDjMa4n
 VIKUgz6PlQw5FWN1Kqb5/bkLLewue6/l3LaTB/spoBDIW9+KRrzY4EpThCdDtlKK
 95L5+leEhgB/Z4vSuJfMvHTuyXue/4qNjlyMolshuM3Ez7Ar740TXIHJyNWsO4Q7
 okKwBw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jebea99q3-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 11:07:29 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-93f5844e383so735693685a.1
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 03:07:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796728047; x=1797332847;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xWeeAvzEiI0dYWT4+SCAfXAQrLpXAohPi4IigJ2qBH8=;
 b=GjuNs9NBkKs6pNUmUSID4pFdTXkxGC8C0pPFnZYtvBs/9MdvVUDUtjyN8UwxM6LDUt
 uby57kgeOJEpC9dCY1lSTsShhWZp7SGWIwXNLCtY6vpNC5R6PHTvobIhY4bJPlw1Ecyb
 iIki2SMIrO2VX50KQr+9T36X74jbzc9pQymbIUarfdDvSm+H8fkG1Cx32rAlQtUdY4QC
 Qoj4jMo1tp5gJvF3yCKknIoSeNBC+lMc03GSqdEFFkd/uJRL6i5glWCWQV9kP08q46ih
 Tbqiwp6cNeNEd825dZOzaSyMnuga5rH+N9k3LBw5wLw5jcLnjSbPyh02rNEfBUsJ4tv+
 mUGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796728047; x=1797332847;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xWeeAvzEiI0dYWT4+SCAfXAQrLpXAohPi4IigJ2qBH8=;
 b=ULyCPnTZa1DnuLkFPcS6dVmENLhDgChol6i5HzIOcLw5dhNZjBJ7yJOedXO7sOvliR
 a1TnV14CivEEzD2mPVZ2g80roM/lznHWxIte9CwZsv0Gk56Ewcb8h6D8Mcs7Fec7qODo
 +AbOdWUaq4kqvsdKwlv/OmevQtlyJmh5kpe47Nh3GQ4QeIyFzwGavD8tc3RN2agJ27a0
 C7lCLRFo7RXQ5WuKqoPBj/IWB1YO9UM37RrgeaxoLlWO7TCzPZYm0YNAbAE9hNI3QtPv
 /9RBzZW4yXSxkjOlEw07F6R9RefadQRBQIfItWajbgXJdXxAG1UEUcDBAzLT8r61l8wM
 Gcgw==
X-Forwarded-Encrypted: i=1;
 AL+hErHKQ9Iea6dAbIqMrUWdugKsmsYDErfyhNabYvIm+Z3W60YT0ltpOyQmURJq3FRs3AS0AdClNLoVYIY=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z90FE7wTxkd3aBThZ59yN8mBeOhLA2sC2h6yAtE4iwGmEtQMVoZ
 i0vImDzYvlu/ikyqigJLy/vQOIE7WSLncBwzlTQ19Tby61AjeZ2A4IRRNbfFQw+5CYDKAbCGBZ3
 HVg1bpjS01YYWZQZbXswlDf3Sh0xobL22n1zpgm7advUVWO7TMcyke48H1UUJrhIJA+ie6jc=
X-Gm-Gg: AZFdTZfRe0rH4v/+vHdGXx8nLdDw/KW/wTwzg9W+Ub+V+lJWXNLgtFzfGln9Ks9tn+f
 wVfP5QeYb++O1fdl9tUkP+NCFDlPDJZsscheqnSO/89/pCbqdc64mHHLS4Pe0BNhw+5dUWJUrci
 WTzL7sevLYhJRAoBD7Db6HCdApYs3Be0vErw+owUPEh/r0q0XNttqQr07zu6lcd0cwlNVJpzgoa
 nW4Lj9RH0gBAEbrdGOD1M+QVoD9uybCxW/i+erDEIPTnvPP7N2ZuJ2nXcGNUHgieiMZhL9BllCt
 z6m7VtdcShl+8qRndnF26+aO40r2x/FJALGdJyMx/23BKsmhWuD2xeJdGeOHq9tBfmIVs+FFsBU
 QfHHVpepl8SiOV56AcuoxG8wJwiqMEiJgDJiayI8PL23bCqgDBpnYxOOZdq/1ioBLAAWkholbla
 D20gS7uic0SFyNsAJ7VLoh/0haD0t2+1m3d8PJ
X-Received: by 2002:a05:620a:4104:b0:93e:6a4b:3ea6 with SMTP id
 af79cd13be357-94a8279b6a6mr2071876985a.24.1796728047315; 
 Tue, 08 Dec 2026 03:07:27 -0800 (PST)
X-Received: by 2002:a05:620a:4104:b0:93e:6a4b:3ea6 with SMTP id
 af79cd13be357-94a8279b6a6mr2071873785a.24.1796728046778; 
 Tue, 08 Dec 2026 03:07:26 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com.
 [129.46.232.65]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.07.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 03:07:26 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:44 +0800
Subject: [PATCH v10 20/31] drm/bridge_connector: avoid detect-based HPD
 notifications for DisplayPort
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-msm-dp-mst-v10-20-22c4606f51ac@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=1626;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=HJBJMFbxmaK84GQc2GjYqTBTu1O4XjsZ+qruyYOvmEQ=;
 b=SdIKVRkT2VTtXkfiST6yuIO5KjZCGZSRbzTTRn1nUXXYk9wvu9SfOAxICd8CKRoYCmE/oAVFp
 Qw7ApQdWnTDDE+xPT3vC7fjUXgSXctqDp8sQiM40njHy2sj0IZW2QpL
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX/CYXfE9E6rRZ
 aR1glNzstCdJuGeMfEyOx4iyQVZkpZqKbYKHteuMoXUuinzp784yQMIJjUJ6DbVC1nLF9hWV67g
 l9zQDQh/qhn88/FqvysbShh/83TqtoRJa7C5ozgAYSbCxI+De/VEc5Gtfqmyh6Uzs1Qvm0oxQIq
 XiQHbmN5Y+3u4bJFOd/x7bPXeG8ENEKF9nXDh17pKU46AUqjxLLA0SDwj8ZWlt5iawJlzzIcFA5
 8sT4O5SqG4mxZC8Yhk0olWGMkLGxmX/nnXEVxYtbbXmEkEK3FlzE6XLrIwseZuycj69gGOVxfpa
 o6TiJpy+B1Lmb7O+QgPDEv9egOqvMLoKy0nJgO38MC7M5tswGzjlaB8SuVFJNEXlcE+3ORImgBC
 nY7qT0Uy9STjsuvCT7jElZiGEHGlBdQrjb9/QkIzAI9GnN/+3qWOSIqJ4Ym0mgBRaeiKFQM/R8A
 GZ/WF7mkpotFuaUqw2g==
X-Authority-Analysis: v=2.4 cv=UePE26SN c=1 sm=1 tr=0 ts=6b17e4f1 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=c5AeteMbgwRpADRefSEA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX77xqJCqBWuGZ
 gXhI680FFBe0vpNh9Lo6F7XjFBt/dHZowKLdS7gG0S7C6OOsdOxLeSHs2Yy8Rfi0CsL4CTnFGpN
 /jtkA/vxQg1fdT8TBUuU+7s3K9Ui9k0=
X-Proofpoint-ORIG-GUID: R9JVPoQUL1vr8htWt5W7EcbpqYoAD03o
X-Proofpoint-GUID: R9JVPoQUL1vr8htWt5W7EcbpqYoAD03o
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 spamscore=0 malwarescore=0
 priorityscore=1501 phishscore=0 impostorscore=0 suspectscore=0 clxscore=1015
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

When MST is active, the SST connector reports disconnected even though
the physical DP link is still connected. drm_bridge_connector_detect()
forwards this result to the bridge chain as an HPD notification.

On MSM DP, this notification invokes unplug handling and tears down the
active link and MST topology while the cable is still plugged in.

For DisplayPort connectors with an HPD source, stop notifying the bridge
chain from the detect path. Plug, unplug and IRQ_HPD notifications remain
handled through the existing HPD event path.

Preserve detect-based notifications for other connector types and for
DisplayPort connectors without an HPD source.

Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/display/drm_bridge_connector.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/display/drm_bridge_connector.c b/drivers/gpu/drm/display/drm_bridge_connector.c
index ae76cc17f407..ec2a332cdfdc 100644
--- a/drivers/gpu/drm/display/drm_bridge_connector.c
+++ b/drivers/gpu/drm/display/drm_bridge_connector.c
@@ -315,7 +315,10 @@ static int drm_bridge_connector_detect_ctx(struct drm_connector *connector,
 				return ret;
 		}
 
-		drm_bridge_connector_hpd_notify(connector, status, DRM_CONNECTOR_NO_EXTRA_STATUS);
+		if (connector->connector_type != DRM_MODE_CONNECTOR_DisplayPort ||
+		    !bridge_connector->bridge_hpd)
+			drm_bridge_connector_hpd_notify(connector, status,
+							DRM_CONNECTOR_NO_EXTRA_STATUS);
 	} else {
 		switch (connector->connector_type) {
 		case DRM_MODE_CONNECTOR_DPI:

-- 
2.43.0

