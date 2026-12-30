Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A683606A68C
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 18:34:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cg1/9W2t;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fl4NQuK5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9550610EB29;
	Wed, 30 Dec 2026 18:34:11 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E64A710E984
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:33:59 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BUIQMrv2880444
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:33:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 eHp83BQ9qkJbm0MgBDht3Ui21CuJqmCDN5uRJNK+a/Y=; b=cg1/9W2tOJHxzCbh
 T3UZb+vUaw8PhmqZJq5bESfkKQ0ogQPFt64c+a/ph37ia5vQZmXRpa3s51TNeNdv
 6LpaU0/zeRx+H70BvfO3FKehfOb7QJ8S6CVXpJ+HyzU1maNXwWIZlLTU7ZxpRVvR
 BD7pjWMldeT9GbZf5HdYvNeFkFMkBPDRb3BU6j1bcdT3NluvSPh/pigYrlKH7FHu
 +Bma2nIAbxHW+tbvIgKxF0+5aFRWtZbcxZC/B5sil0uOTAcegfCZDSd9my3e5+6s
 SQv7oK/jaA4NyPgfa04nVebgRc3RU2GSt+IH8ekqWLPQN8CdMCGDnszvC0haWJca
 l5CCow==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com
 [209.85.214.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnm3pye-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:33:58 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id
 d9443c01a7336-2f7316bfdd6so72806015ad.3
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 10:33:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798655638; x=1799260438;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eHp83BQ9qkJbm0MgBDht3Ui21CuJqmCDN5uRJNK+a/Y=;
 b=Fl4NQuK5CvK+FxL+d0b+avfR8p1WiC80Cmdd8/cPbJ4LEEGszcs6Wn73DeCTJxU57t
 LFGKmswAPcM4ksFhrbwLJUZ4yyizMbYbuh9jreuUImChKGMclsdgEsPdjpsXC4EHsY1A
 73q/gLBmpqDb2fXGeyvvHq4L0T++eGI+to2gGesY5CiIp63Hz4Ilrg6HDiPGgUT/0Joc
 HxtfUOcjtOFr4f5EYZd0AJesxF9olqS7iLg0WebS8jKv+YVk+Q0bFQ0jw+PCRRzUXmnO
 NZWos6cUCpV9zY/kbIg25Hwwpm9/M+ROv+s6T7ybX7wXbyHgiqrYTZzU/gQzXtevtLQn
 n8hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798655638; x=1799260438;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=eHp83BQ9qkJbm0MgBDht3Ui21CuJqmCDN5uRJNK+a/Y=;
 b=P0k50cSWktOzFwT8zWL76Rf/A9cjFg9npJzo2kEtEzC9JQ5gN+kAY+t0tEeCxt3oYV
 kSv7/ycvFIutH4lDCz8DqgtK1Br2JbD2g78B01nurPmModROPmoo+WugV0PyE/XV+QEO
 tVB7vjbahmZc4/zACk2tYYh0XwAxWH/DUpUK1NcMcFki7CSQz64uLyhfvMQuOMeqg5B9
 Eq1qIy+SoPReMDOlW4yoaSHnyGhAY3LMcAyehlE0HBAMvjJoMaFZ12a3MakpI8XccCbv
 mDmwFQJNiaOeqYm6QcbGiFKLcRhRFB+kysiPOtOa7ElGLrKJ+RrzQFq+f6TXPbqGyDi0
 3a1w==
X-Forwarded-Encrypted: i=1;
 AL+hErEdmyh9WK79xbVZyktWhOWZBKMOpOBHisNYkoqjbNZzaYq5QWztuCF4jGf+3qaNgbA/BvBh80s1XyA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGk/GJVmtb37GKfdLKnREs8P5pw1+ow7phtS+CWdr4HUu4FX3OA
 dgaGarZZQgi10+ANJIWuoW0E+YxLmAuMW59PbZhv3eU3G4cA/DNhodVTBEsqfF/pWjYbEwxK8O/
 NTGcU777ooG0Y+Jr2Rk/uqIACN2blwJn8+0BHo3tp+pa+SxWhvhmjC3kzGHatNXUEQ0yUxvQ=
X-Gm-Gg: AZFdTZfqGwJVcHRoxNJ5YcW0lEKHei176QRZKEEYdEdNgK94YOTCuVP/pNy2P6U3ALK
 lxAGPc2OtjVYIm9giuAlrJwqHemEjj7cAQPE8VunSGifd4QVfH6FSztzHcGl3UhisoUEz2TEr2q
 a3cMwL5KCDSPPCarDIDo0TwhmpUaI6uTbovS60HhBS2jjeFZze1DOw6deOi4ocrduzsTMof1lwd
 rRCvMI68HDtyvxa04gkdJr24zdixYrnNfh4EqSxuFYxEVXaCWehg2dHefZq72gcRUdvMSYJk07S
 et5HGqzBE7hcQMFQ/BSmuFrDdCO/sidpmgRbhnOqrWCMhKgW/jcoYUaerWuEhbjenqfoQlJ0uK5
 J8sQgn8fHbbPCzB6pAK9U7PR1fgIzNgrp1SNDD/zhtcW6iMjYTJe+fu9+axyaA0+mDNVmEl0CFE
 9tTjZovd8uAedUjnxUjLnP
X-Received: by 2002:a17:903:ac7:b0:2f5:7bd4:c728 with SMTP id
 d9443c01a7336-2f772387711mr205812195ad.61.1798655637902; 
 Wed, 30 Dec 2026 10:33:57 -0800 (PST)
X-Received: by 2002:a17:903:ac7:b0:2f5:7bd4:c728 with SMTP id
 d9443c01a7336-2f772387711mr205811965ad.61.1798655637410; 
 Wed, 30 Dec 2026 10:33:57 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f5a1a9c691sm224339825ad.28.2026.12.30.10.33.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 10:33:57 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 00:03:38 +0530
Subject: [PATCH v3 02/15] drm/msm/dp: read the sink FEC capability
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-dp-dsc-v2-on-mst-v10-v3-2-3fb43c2cd6d8@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798655622; l=1817;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=+rdDPymy6XVa6NZeP6aTym35v+Fy656CwV8rgZnIiYE=;
 b=1PNMUp/4ROfB6lLYOexA9fb8/UsYW+k2W20DnpMkajqaQwxKuuWQXLAKhG8yKMNsZ4xopFfye
 TSvL1LmssczCTX7Yzy7wRk3DU/3GmiP4QY30Ctk7dzn0+wrrY1FCmla
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX/VLG58FssEo5
 ZDC0tlWHjKCo5goAJAoWDjpAtDj13VcCSHXtLqFt83OxbdOMOvkEqGML/Q6Ue441MERdNd+57EN
 tpZr6eeLvr5oRE5mShHQOoSI4biDZuQ=
X-Proofpoint-ORIG-GUID: -NJ1JPMMUwzD4aNngrvoJQsIDuFkIlXC
X-Authority-Analysis: v=2.4 cv=WNDqzXsR c=1 sm=1 tr=0 ts=6b354e96 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=Eivfrg3jw7WDYLyS7HMA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: -NJ1JPMMUwzD4aNngrvoJQsIDuFkIlXC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX6ZK+MhxKersW
 HmGUqbnugUFHHAOcEklrcXQUYyFLtCKSofYAA2xMVKDxfB/rfx6C0pY+Unn5qKbLd4VQMfYpNW4
 bK/bJQbTvnF+ffazbiD9XO9u+M2ICK2ZWar3iVZLY+FeXY8Ga4pa/euaAtLLoTMlsaT5jy+1q6Z
 se1gmS8ZeHaM8rt//qf9yK6yw9ilVPUccBz+3ah1VyRR8PbFHl7JqC/mFU98vf9H6g8gCygVguq
 QbXnyqg6RJZr8ONp16ArYW40K30AFxULGmYZiklVuyGnK4LBGGE5kVM+E8cVNwfzFuD2j8oJV1Y
 Pgobk2RbRND9D5smCcPGeUudnxHUgX8dXrye5/d4fXx7e4WG/gbF9U23lf88r3AUWgzXwZJ4X9n
 CGxspUjiaRXaObR+ColcfVwi6lMVOqRvMp3d8J7UAaopEH6y0yuqblohR5AEfsGnzBhzm4nM5q4
 ErNpjhpY/YBlXVQ5RHg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 priorityscore=1501 suspectscore=0 impostorscore=0
 phishscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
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

FEC is pre-requirement of DSC. Therefore FEC has to be enabled
before DSC enabled.

Read the sink's FEC capability DPCD and cache it in the DP panel
state so later DSC/FEC sequencing can check whether the sink supports
FEC.

Signed-off-by: Kuogee Hsieh <quic_khsieh@quicinc.com>
Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_panel.c | 10 ++++++++++
 drivers/gpu/drm/msm/dp/dp_panel.h |  1 +
 2 files changed, 11 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_panel.c b/drivers/gpu/drm/msm/dp/dp_panel.c
index 260deb56a3ea..9205a5a59ee9 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.c
+++ b/drivers/gpu/drm/msm/dp/dp_panel.c
@@ -195,6 +195,16 @@ static int msm_dp_panel_read_dpcd(struct msm_dp_panel *msm_dp_panel)
 
 	link = panel->link;
 	link->vsc_sdp_supported = drm_dp_vsc_sdp_supported(panel->aux, dpcd);
+	msm_dp_panel->fec_capability = 0;
+	if (dpcd[DP_DPCD_REV] >= DP_DPCD_REV_14) {
+		u8 fec_capability;
+
+		if (!drm_dp_dpcd_read_byte(panel->aux, DP_FEC_CAPABILITY,
+					   &fec_capability))
+			msm_dp_panel->fec_capability = fec_capability;
+		else
+			drm_dbg_dp(panel->drm_dev, "Failed to read FEC capability\n");
+	}
 	link_info = &link->link_caps;
 	memset(link_info, 0, sizeof(*link_info));
 	link_info->revision = dpcd[DP_DPCD_REV];
diff --git a/drivers/gpu/drm/msm/dp/dp_panel.h b/drivers/gpu/drm/msm/dp/dp_panel.h
index 7cb9eaeb34c7..365159feb3af 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.h
+++ b/drivers/gpu/drm/msm/dp/dp_panel.h
@@ -46,6 +46,7 @@ struct msm_dp_panel {
 	/* dpcd raw data */
 	u8 dpcd[DP_RECEIVER_CAP_SIZE];
 	u8 downstream_ports[DP_MAX_DOWNSTREAM_PORTS];
+	u8 fec_capability;
 
 	struct drm_connector *connector;
 	struct msm_dp_display_mode msm_dp_mode;

-- 
2.34.1

