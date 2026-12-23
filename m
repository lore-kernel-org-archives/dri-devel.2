Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0149606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 07:36:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tx574ffS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Aide1Uwt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 60FED10E9B0;
	Wed, 23 Dec 2026 07:36:43 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D128E10E30E
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 07:36:31 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN41HZj3123032
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 07:36:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=HweQq4DtpR10YWFSorIYdJ
 oceNON+GRrD2a1J+ySHSI=; b=Tx574ffSBs4S0dfwfVqHzGAT1kJ3UB2WGMKi18
 rIgN7+VshitQO7hIVsVt0jimVDJrJGDsB/LotO1X4U0cCcVE894D4sppHJDaNzye
 T8ERq41VqyW2cXAsMBvhmuTVan8K5NYrIuTtCsLihaBr149zo6r8Qx2IKU7eflgO
 3u6PV3SKwC+rBWq9IpjeAroN2wRWw0KMPxN6kCtq5JNTTmcYpXZpGJMzz471p2f1
 idW5+LTRiH+mkJ1Q0dPa0y8wPJgSclG8dOb86GDl6Pl45+UgJ1jAODJwng8qEcQ7
 xHjQgCwH7FImgHCpraRxBMKnr6iyTbJrSqYDS9LqkcNGrqEg==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr3jp1br4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 07:36:30 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-924912a7277so34139256d6.3
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 23:36:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798011390; x=1798616190;
 darn=lists.freedesktop.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=HweQq4DtpR10YWFSorIYdJoceNON+GRrD2a1J+ySHSI=;
 b=Aide1Uwt3g0cCBVk3bUwB6Hjyah6Jc+OXlnrtD3A0kST5tS8oX6/9CaliGQMiwAlbp
 ve6hKO4J1nLqdHmThrXzr643ykBfV8ynQCQD5v6ipao2Wen+hltp3DHSddGNNOJLMVy/
 f5ggFO6ZgfuI1nltxHuyCaoNtcb2hJJabpUtHKPIrKb5dL2N0+R/OxIU4xJf0QmMeW8V
 rjAbx1clrFQr5oaJPTSaJnBXGNLvnUNlTR50MZBEbWeJXmVKKaklAiM+M4DWZDRYzEg/
 HFPfkyegM6fzRiUk8ix930i2gbybRdwkLwXO9xo7zwbAws2AEoVBuLy03G9GZ67/dA/0
 XBGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798011390; x=1798616190;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=HweQq4DtpR10YWFSorIYdJoceNON+GRrD2a1J+ySHSI=;
 b=RshAP/llsqM/wI9c/lXVfRS8s+7sVBsqzv0pn1us0DBN+SFzTyrRHWE9sF7TC6r2V/
 TGUXVdkfFFmvNJRk7S5itFahU4VP/6Cdqnb8jUubnQIMD6wXRP7fyXvP7VYt28VMJsXH
 PK7muqAZU8pvHDp/KGHiW7SRgmAotH/ZDwmrB8XPtrf7ba1r0N9ei5aiSWZbGkI02Uuw
 l6LZhCaiGsVYIMAwPHY2bL5snUZMXGGeNrgl5Ia20Q9VVyWqB8VqguFIspQaelUDFO7i
 zUQSTiGWU+4ubJUQ7jgkT1Fin0gieaXc3c7afjjhWz9zggTuPc/Km1VWILE5qrtF+6fU
 fpoQ==
X-Forwarded-Encrypted: i=1;
 AL+hErH6WUkmXQsX1NYrEqK6JA8tNZDLygJxD7z4B2tsyh+gAiVH7wfJgZZaHfDc8L9unt8qV/CLmqXo8ko=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE/s7sKaiZTNDrnI/Il2VUsDFyIhzAmSdVPySH3e6Nb0oPwjIyB
 2HQ6+BLTK0lKfCyGxwcimCxJ62Vy/P870eEnV1XWigstFnEmmmJjC/sTQd9R1K7FHpXlyqQbQoK
 vKoBAP8QdCunB/o7qz9f95nSQIn5jImeYzeCAoOjWsEmPU8Aeddv5sxHnEUqu5cM9pCAkp2s=
X-Gm-Gg: AZFdTZed4OMl3YILuTRCqYX6T2u7Lcqvo0jqF4goffN5cTAVP63FWDLRKIxP8XPpOAC
 9U4fJ7D1e7SRd10mSWpH2IzQ+GABNvyEmgLwfuaKYYq/HmQF+0vybmeBinWrNMFeZunf4U/Mx3q
 Qdy2J5dLhdtTgCNZS+PnLxjGcLaHSXK057pujUbM+biarAqCpLhnZ8Coqp+2naVGFFwwS2P9wit
 dQmDNlEGwRqTzDM39V3S2zBAq2TzlHFIMfHjOXkz30LrkKvhIJQ/MGN42jUkwy0eleC1uR9LtSQ
 ZHpOLcK1y6P4fh9p3DEnRQtN+uV5VTTBZnIoi7PKm4XeZcCjPC/52hon67AlL9yR2kiihnzQiRP
 IYKIa9jNdDvNpdG5yaFpXFySm0r2jimqpYSMAg4GAwcM0ni+/j0hUxZ4R6nNgyO2h+O9jdAbJyt
 fIBIuNMKPW4OTuiO1YkZ2oNUUl+t/zi2F3BBt10JC/mSmjuUQ=
X-Received: by 2002:a05:6214:c25:b0:923:f3e5:2169 with SMTP id
 6a1803df08f44-9249fe30759mr88190306d6.25.1798011389838; 
 Tue, 22 Dec 2026 23:36:29 -0800 (PST)
X-Received: by 2002:a05:6214:c25:b0:923:f3e5:2169 with SMTP id
 6a1803df08f44-9249fe30759mr88190026d6.25.1798011389430; 
 Tue, 22 Dec 2026 23:36:29 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com.
 [129.46.232.65]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9246ef37f30sm99067906d6.33.2026.12.22.23.36.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 23:36:29 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 15:36:21 +0800
Subject: [PATCH] drm/msm/dp: power down the sink before turning off the
 link
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-msm-dp-sink-d3-v1-1-c36ed0ea3736@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAPR5K2sC/x3MQQqAIBBA0avErBsotYiuEi00pxpCCwciCO+et
 HyL/18QSkwCY/VCopuFz1jQ1hUsu40bIftiUI3qW6U0BgnoLxSOB3qN5BprBmetoQ5KdCVa+fm
 H05zzB6isHq9gAAAA
X-Change-ID: 20261223-msm-dp-sink-d3-eb0a48baa4e5
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org,
 Yongxing Mou <yongxing.mou@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798011385; l=2639;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=xrLzpOWePVK0SLAc5HfvIyVIQX4dvbuxk6+EFZQMbDY=;
 b=ITp233j2ZoZYJ56rb86fuDpKcYyICI8xL78MNWHXFqUcRPHt7LsLYfe7w1B4jZ5nt9Nypu39D
 4V4npkgyAYdDl/qORvd3K+s2ryIHl+nXggn0zn6t82COOGaZjp5dkRl
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Authority-Analysis: v=2.4 cv=X5bHu2Te c=1 sm=1 tr=0 ts=6b2b79fe cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=u7rvtbKk3nlCkZqM:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=Y6intPzJxn1x0heZMkIA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-GUID: TPARt9tQ9ck61gNBSU8BnttBez1RfmAY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyOCBTYWx0ZWRfX2Iha9qGGetsX
 IKvjAR4QlR3Xj6p4FWNvP4XFGzxR30h8JA3BdNHPrLA/DZjYw2HumDt5pn1kKja7mDH8aWcT3tO
 o6CsvRiEv6I3LyWqEZo/zi/QD6k0dvo=
X-Proofpoint-ORIG-GUID: TPARt9tQ9ck61gNBSU8BnttBez1RfmAY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyOCBTYWx0ZWRfXw0KRt+05rOtO
 4RHWjxDL+nDDgcJMO/+JhIKBalBOnRUwcVnIyRiR9r4HkkRDzTgpRz4poltT5qEqijZo1ATG8SI
 mR9yf+UOcA2EdLOr6d2lycQ4pH5lfqPDjSFEvN8TKraB840ptjj9LAG2rf4okxBd0Bx1YmV+yQP
 noJi4co+HmlSESBlZ7gt8SmqlN8QwHnEi8qpVcnTOgac3DrMJpvwkBhl361Tz3hnrcDVeMIblzm
 zDpGD/y169WS+trbFjTYlVnYzcssDPpMuhzuNLGaknFnzGlOXfQI0TQkP4apxwQxt1cbaN6BbEu
 r0vhNpUIq8C4ckKuYPmFzS/8fhtwOUBid+OEKc52Fw2W5BS0PjU4m9G5+wOzPwG2ioKkzioBvFD
 q7HHFx65Iho1GJCJpNyOQT/LwCdIffZmoD29gMjhwWJwj5Kuvyj7dWQgb//4mznE00S+IWqVyo8
 uvvZ6+W44W/W0dYTcoQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 malwarescore=0 bulkscore=0 spamscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230028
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

When the DP display is disabled the mainlink is turned off while the
sink is left in D0, as DP_SET_POWER_D3 is only written when the sink
count is zero. The sink sees the link go down and raises IRQ_HPD.

On Hamoa and Purwa with an external DP monitor over USB-C, this
IRQ_HPD is delivered through pmic_glink altmode, which is a wakeup
source. If it arrives after the system has entered suspend, including
deep suspend, it wakes the system up again.

Put the sink in D3 before turning off the link whenever it is plugged,
and set it back to D0 before link training. Keep DPCD 1.1 branch
devices with downstream HPD in D0, as they may miss downstream hotplug
while in D3; i915 does the same in downstream_hpd_needs_d0().

Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 3493cffb989a..4c67393bc814 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -645,6 +645,14 @@ static int msm_dp_display_set_mode(struct msm_dp *msm_dp_display,
 	return 0;
 }
 
+static bool msm_dp_display_downstream_hpd_needs_d0(struct msm_dp_display_private *dp)
+{
+	/* DPCD 1.1 branch devices may miss downstream HPD while in D3 */
+	return dp->panel->dpcd[DP_DPCD_REV] == 0x11 &&
+		drm_dp_is_branch(dp->panel->dpcd) &&
+		dp->panel->downstream_ports[0] & DP_DS_PORT_HPD;
+}
+
 int msm_dp_display_prepare_link(struct msm_dp *msm_dp_display)
 {
 	struct msm_dp_display_private *dp;
@@ -672,6 +680,8 @@ int msm_dp_display_prepare_link(struct msm_dp *msm_dp_display)
 		msm_dp_display_host_phy_init(dp);
 		force_link_train = true;
 
+		msm_dp_link_psm_config(dp->link, &dp->panel->link_info, false);
+
 		rc = msm_dp_ctrl_on_link(dp->ctrl, dp->panel);
 		if (rc) {
 			DRM_ERROR("Failed link training (rc=%d)\n", rc);
@@ -1656,8 +1666,8 @@ void msm_dp_display_unprepare(struct msm_dp *msm_dp_display)
 		return;
 	}
 
-	/* dongle is still connected but sinks are disconnected */
-	if (dp->link->sink_count == 0)
+	/* Power down the sink first, otherwise it reports link loss via IRQ_HPD */
+	if (dp->plugged && !msm_dp_display_downstream_hpd_needs_d0(dp))
 		msm_dp_link_psm_config(dp->link, &dp->panel->link_info, true);
 
 	msm_dp_ctrl_off_link(dp->ctrl, dp->panel);

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261223-msm-dp-sink-d3-eb0a48baa4e5

Best regards,
-- 
Yongxing Mou <yongxing.mou@oss.qualcomm.com>

