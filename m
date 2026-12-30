Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 587AA606A68D
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 18:34:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EyNEStdh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q0qRJcn6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BE44E10ECA8;
	Wed, 30 Dec 2026 18:34:35 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A4BD410E8FC
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:34:03 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BUIQ3Nn2759924
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:34:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 F/YHgLgNj3ENT8HV7cG4U3H0KNf+4LbJCdwqlxMy+mE=; b=EyNEStdhjBO+xoCb
 548JFkw1pWbix7lcU8AN9GmA3S37kHhEPrRQeHukr5cmC2arMzKyRckqVLGNhObC
 JpNAEhNbA41ZhtPTvIQdMFNx8sFXbuxh4PdKENEW8HHrHiXbUwX3+JxednGq15+G
 VYAoXpjQmYJ0CerIZ+cDmLkrDPQGassUVoyvySE7/AOMebU680U4W+uVVisckGD3
 cVQ4mOV2Y0IBg4xEOm/IDKMQC8A7LCDc0zoK5Q4dwpQGW/U8P1H8DIhT2CUmA18g
 tQcENyCPt0jwxdQmYK4tqMfAm+xd9N57QypGqU9ljWbqG4u3J5ARww+UpVYzhRbp
 u9F83A==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com
 [209.85.214.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjn8bq0q-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:34:03 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id
 d9443c01a7336-2f59742e5d1so69246685ad.0
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 10:34:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798655642; x=1799260442;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=F/YHgLgNj3ENT8HV7cG4U3H0KNf+4LbJCdwqlxMy+mE=;
 b=Q0qRJcn6MbPUud70dGmd5zj8+iKauDld50ExAdpHFnvYT42nPNh8zIhlbNGaZSKf2x
 BGcBHmXiwHxv4kMxfTmPcCoGOBZO/pDmlIRx6xQVc7Nb7KY6GSHhMH9OIp0B5d3V5avG
 GdAqGsKGsLmImBptjmx0mp1miaF3s+5pxQICHWKKS7Z1kgaaBPT9TiXvs3zdp3H5v+F/
 KnLlHhai6DVJZRw+RxItRrdvaVRR1lMh1XYKKNZdLYtx5+8A6XR7r6yxB05ZnE23KOk+
 nR0cszVdu19zzC+2yeRwH0rqXmvqeLTM1QeK+EV9pWfcq6EGOPLTZVx7rallk1/O2Lf/
 nHMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798655642; x=1799260442;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=F/YHgLgNj3ENT8HV7cG4U3H0KNf+4LbJCdwqlxMy+mE=;
 b=KXw78Vgd87437cKY00K+1PFjk1d8BthVogfbfZlnkvqq1BTnbUpFkLdhjx6Q8moSM4
 sD7aW7gNQsEMeje6vimjs5fQ5fRr5O8oIo+UR6h9TSjcnwvv/EK5oEk4CHM6GwlxzOsZ
 5CpYosHa5fGAVYJqwqGZhGoZRlfExMKGxzV+vLxIY85R5j9BrE5JheprSHRoLZ7h0fuU
 dhshtkmvupFU3t6D2Sld2nhy3aivNMrahC7+OqOjncq0J2GI2xBJCJGAs90uLyCkJinL
 S3vrG6z81F3fnSPsDXUcMWny3HxoDEK0lauA+rtweVAdtCKT1D8NMav3Oqo0IotD1snR
 aIaA==
X-Forwarded-Encrypted: i=1;
 AL+hErEyhWlwcDsy61s0ESO80WMCvp9WR8KAWy3RsBfg2YaW1WQYg8azGTMA3PKiki77N9Ws6bme1nH2/GI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFoBpogxhV1LG04iJteLulQZRvJqaEkz/F/zPD2590HhajXgToH
 JwdWarDcEwwfNsO/IsiNIVbUyasDggLhNoJIF9cZkauO/krhQmABl3sDXP6mflZ8rHsPaoKZ5DA
 jb9dCJ3hVDP9hjdBF635HBgsA3gB5il+LCuAuLSO9gX11DH4StE57RP0z5SbZfsQ6VRUq83U=
X-Gm-Gg: AZFdTZdk/Jc1tvoy3SNZZuBhb4NPo2fDjITlG/zt50eewSQwi4o4vTRuN7GDgiqup/r
 HDRrJbNHjlEzxmwhQXkgXmsl1Fa42MPsUBYgzYpWMIZwPmQLkqGVCsBBJuMRyburZ2yiezuo4Yc
 t1oHTeZUohN5Y7FBU/wBL1s324bNME//wbBhfuDYtUQ45gL6GVhBeEbQpVM4PyuyL6dQQ/NmcnK
 mnlHfsoFHfK6xrR/5rmns8n63I4oKsGUfD1S95ynuJ4mQha61vqyWumINfxrwNNJifUGewry3vy
 lYAoU1ODN1aHP9xd/fXMQQJCCA8l17HkKioDfTZR5M7smh0V2V0BlzmhBexGVGE2CXrbzFlSZEE
 sQrYHi1s2IQIOAIhFIPBaWSL1gEtCJHO46UxfkgHQnBAC5YHc4UXPvcJ4RpxtL11dTUAF2mPoVd
 J0xI9wk457mQnPfz7S5NZH
X-Received: by 2002:a17:902:e5c3:b0:2f7:3c06:465e with SMTP id
 d9443c01a7336-2f7722eac7amr216216625ad.44.1798655642461; 
 Wed, 30 Dec 2026 10:34:02 -0800 (PST)
X-Received: by 2002:a17:902:e5c3:b0:2f7:3c06:465e with SMTP id
 d9443c01a7336-2f7722eac7amr216216395ad.44.1798655641987; 
 Wed, 30 Dec 2026 10:34:01 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f5a1a9c691sm224339825ad.28.2026.12.30.10.33.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 10:34:01 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 00:03:39 +0530
Subject: [PATCH v3 03/15] drm/msm/dp: cache the sink DSC capability block
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-dp-dsc-v2-on-mst-v10-v3-3-3fb43c2cd6d8@oss.qualcomm.com>
References: <20261231-dp-dsc-v2-on-mst-v10-v3-0-3fb43c2cd6d8@oss.qualcomm.com>
In-Reply-To: <20261231-dp-dsc-v2-on-mst-v10-v3-0-3fb43c2cd6d8@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Mahadevan P <mahadevan.p@oss.qualcomm.com>,
 Kuogee Hsieh <quic_khsieh@quicinc.com>
Cc: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798655622; l=1894;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=0jEEJyHTa49q1062jNx2fV2S3RnWOpm56pOQAeb7aUY=;
 b=dg6slSp/P+RbZg0VgDpmdgsXqdef4MgvwdD3P21soU0QHjzkBdSkbcXo5pxuPlVc7nKDHGPws
 yEU9FuyC3S8DvCjPQolt7oomx0HBGSFLCMiHAyt30YXfKs9M1euqBzG
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX9f5bdi6xHkHT
 nrhajqX8FpKGjLGarWglODfEWuIa08wH6bYdGCY/GueGK2zw5S/0GepqKV6PwNABciZf7ZsdMq6
 Ikw3zF8ORTbEx808II3mYzyyvKhn/p6roxg21eNuHGd8PvP0Z7s5UFdeCNMOJIIweGuPthMU5bn
 J8aRMGfjBnQBmC48VC4DLHrl00sOhbDFnN/063CotYPOQgdp0ywZeRT58HPEzVzl2BRN6AQhsBU
 aGAUw1KLwv61t5L10Z8JQYXojetASWb2Vfghi6ITIg42TU4BCqRdQjusVY3y79cnyKVo2FrNQCr
 jGd58ibKOAmNO847v1gpYsG7AFkUSXImycGyQvxbqJfLc9szo24Fu1/lna2UggjjRpcpgP/ht0m
 8cnSVzUTL/monb5W4V+c9CracHfAKnZHqFEN5r5GQrWGqzHgqfU7L9dN0ujMWDBVTMA8OlHd3v3
 NL0Fcvcu/qdU5genI/w==
X-Proofpoint-ORIG-GUID: zLzjY17GLJeoiKmzBe0S1VheKg_Qmy_s
X-Authority-Analysis: v=2.4 cv=Vru2kO2n c=1 sm=1 tr=0 ts=6b354e9b cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=Eivfrg3jw7WDYLyS7HMA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: zLzjY17GLJeoiKmzBe0S1VheKg_Qmy_s
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfXzfvmNHBZGi8Z
 gcECOcsg3j2jt7VFs5RdVFafSWZ7V17Gj4w8I7Pn0QtJE1HsKzzynjuit+VMWQdGjIdgGfxvgOi
 D+jTPH7+QYHn5ZbUnaFmCfDWI2Msq+0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300071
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

From: Kuogee Hsieh <quic_khsieh@quicinc.com>

DSC mode validation needs the sink's DSC receiver capability block.

Read the sink's DSC capability DPCD and cache the raw block in the DP
panel state so later mode validation can use the standard DSC DPCD
layout directly.

Signed-off-by: Kuogee Hsieh <quic_khsieh@quicinc.com>
Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_panel.c | 10 ++++++++++
 drivers/gpu/drm/msm/dp/dp_panel.h |  1 +
 2 files changed, 11 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_panel.c b/drivers/gpu/drm/msm/dp/dp_panel.c
index 9205a5a59ee9..dde2b0a2fe72 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.c
+++ b/drivers/gpu/drm/msm/dp/dp_panel.c
@@ -195,6 +195,16 @@ static int msm_dp_panel_read_dpcd(struct msm_dp_panel *msm_dp_panel)
 
 	link = panel->link;
 	link->vsc_sdp_supported = drm_dp_vsc_sdp_supported(panel->aux, dpcd);
+	memset(msm_dp_panel->dsc_dpcd, 0, sizeof(msm_dp_panel->dsc_dpcd));
+	if (dpcd[DP_DPCD_REV] >= DP_DPCD_REV_14) {
+		u8 dsc_dpcd[DP_DSC_RECEIVER_CAP_SIZE];
+
+		if (!drm_dp_dpcd_read_data(panel->aux, DP_DSC_SUPPORT, dsc_dpcd,
+					   sizeof(dsc_dpcd)))
+			memcpy(msm_dp_panel->dsc_dpcd, dsc_dpcd, sizeof(dsc_dpcd));
+		else
+			drm_dbg_dp(panel->drm_dev, "Failed to read DSC capabilities\n");
+	}
 	msm_dp_panel->fec_capability = 0;
 	if (dpcd[DP_DPCD_REV] >= DP_DPCD_REV_14) {
 		u8 fec_capability;
diff --git a/drivers/gpu/drm/msm/dp/dp_panel.h b/drivers/gpu/drm/msm/dp/dp_panel.h
index 365159feb3af..38b08a157565 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.h
+++ b/drivers/gpu/drm/msm/dp/dp_panel.h
@@ -47,6 +47,7 @@ struct msm_dp_panel {
 	u8 dpcd[DP_RECEIVER_CAP_SIZE];
 	u8 downstream_ports[DP_MAX_DOWNSTREAM_PORTS];
 	u8 fec_capability;
+	u8 dsc_dpcd[DP_DSC_RECEIVER_CAP_SIZE];
 
 	struct drm_connector *connector;
 	struct msm_dp_display_mode msm_dp_mode;

-- 
2.34.1

