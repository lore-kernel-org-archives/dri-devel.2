Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B87B8606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 10:59:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B4GvokBy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iInR7n95
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 24DF110F7AF;
	Tue,  1 Dec 2026 10:59:25 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C889710F7B9
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 10:59:14 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1AQBd93856991
 for <dri-devel@lists.freedesktop.org>; Tue, 1 Dec 2026 10:59:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=FuOz/5G8M3s0cSkbTvCqAB
 OdRpnu4ZCZP1OVOWumlcA=; b=B4GvokBy48nnrr7anEtLm8mSS3b335Gxjs2I2b
 Oc3iceIDa/bm0t7AhdZ4GcotwmWYsXgGmlNyzgYMsK43nEpza4OlKrbPr9f0Cysu
 smqR8/WzLOQyucCyadikO+6JrI4vLGaMVKOHPIystOfJLTL4AkuqInBdlKy8Ynhe
 pi53yGmNRstrUvt63MlHbrUTHJcaGEfxfPE1lCo86uaGUj9oJWoucjLjD/pUOTyS
 g0C6cjXalmq1RVoOVtqtj2pl07VdgACNCpghnHAZBSHV4C36F4hcL+mZOa+954et
 wZC3CYSPwrEVfp3YgRdhDdJ5Tj6hlawIFPaUev/nA+cgN+Sw==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com
 [209.85.215.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng0qjr-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 10:59:14 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id
 41be03b00d2f7-cdd9fa2a558so9290365a12.0
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 02:59:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796122753; x=1796727553;
 darn=lists.freedesktop.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=FuOz/5G8M3s0cSkbTvCqABOdRpnu4ZCZP1OVOWumlcA=;
 b=iInR7n95+aYPVgxxo1cY5xBTV1D9r8iJxRiX7tBrq8SxC73zwOCB+4iB9XGMFMm3+V
 Mvwhxq1iwmX3ShtM6mNmq9WJmRaN/8aI1EfnGBdaxprEzouchYYKTLgPHsDg3X1a+ZB6
 uNhR4caE42wcxfazOG9ryrMebEkUDiYJEaP67OVF/D6ERxFVB+ewLQWYmkJnHPaFhbul
 Tc2dhSyZ/XPfhteinoTp41mmHT+aoeBP3CF25wOAxbjG00hq1q3JVJPWPp+x8Hn3eI+Z
 9g2Ip7xRlMKioZi/JJT+ZGMRaOCvWL07Zop0cOusvr1dT/CIGJa3ICrQ4kbEeRQ7q6/0
 EMYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796122753; x=1796727553;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=FuOz/5G8M3s0cSkbTvCqABOdRpnu4ZCZP1OVOWumlcA=;
 b=ZBT2YvAgrZ6pP7TPMQteC/LElCrtyYL47S+kbKQDeuNJotgn9Twf0qUANM0bwOtMlM
 YMKRSwpkZpMGzpGnY7SE54IXPu+hXvZoQYJlz/Jrp42qZwBtD+Z2d6/dSWCf29g8O33g
 frii7Pp+cJ4GJj0MllB3mlDevAU6nXVBRYVCLS8nyTLncQ6jh2+s+7RvIL1iPVq8MtG8
 nBkqDigoiBbHQ86ULJ5gf0YX9wt28q8WvoNIn8D64F9rCDu5b92sV/EdhFSpVcontpG7
 eyZyTuJgv54lL2owhOZIK1qzcsJhmE9Mo6pxAMVYzTos+ccP9fSfWln5c8bXT47ZQszg
 jxQg==
X-Forwarded-Encrypted: i=1;
 AL+hErGVmTM6PP7Qb9mGmmody5PtBmJcrsZi0zWEqYtK1h2dou89TIHAPp5PN9hjcvsOnFvU5nWtGL0P18c=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8482r9ixJjddQT/vIWnMywGWSG4AMogjKrof1+7I+OHwERs1UK
 zrh0FDtO2B+AfxPSaRlBGKcClQsghoeeIoaboX70cxs7BplndALnjw/phADysu8VAypoQ/SeTUM
 mDEgJblBOEcfJUhpKZ37fHGEj9HZ17lgQMnazbYcUHfaSTwYY3E5Fr1I17G1VWFoesfJAyV4=
X-Gm-Gg: AZFdTZdWa4GzsJkwzsYhWQvH0T7dcGhZU7uhyBobZO2KNy2uSBdU/C/x7OH/bGEWi2R
 i94bdi/WWgTbAR8JgrquWalUP1ieQvuAq4LiYmTG0+AIjW84z5gMp1pAQ058xDhjHFj7vsqqWTY
 Ec8e3ipZY35b8GJiefAOflQORN5AASryXqx0FteQg3bG70V8pwKgU3cTaUbM6JL57gksPmJ0NJN
 ijOmVyRaC4ABh8vpnjYshUC8EQpEPz4mdBc2v4OwKSXsNUmt0smPwbY1Qwrqd+GpQLAk9qtuB60
 P96s1Nb0H6/6JX1IjxkzCqWp3tJqU+Lf2cGtuktMTuc6+qQ//EHEgKuS9m8/Mg5Sor0rG/ZC9jW
 GqLJEa3nl8n9rSrnWO8oji1oBpv4rxaa0G/i5DTF9TDwrMkR6hqP8R+7uTPOnqt+OhRwX2yrCLl
 m4
X-Received: by 2002:a05:6a20:43ac:b0:401:1e06:63b8 with SMTP id
 adf61e73a8af0-401493a668fmr36507370637.8.1796122753252; 
 Tue, 01 Dec 2026 02:59:13 -0800 (PST)
X-Received: by 2002:a05:6a20:43ac:b0:401:1e06:63b8 with SMTP id
 adf61e73a8af0-401493a668fmr36507351637.8.1796122752720; 
 Tue, 01 Dec 2026 02:59:12 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde7f91c6f5sm16931328a12.27.2026.12.01.02.59.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 02:59:12 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 16:29:02 +0530
Subject: [PATCH] drm/msm: serialize cross-CRTC SSPP reassignment to fix
 underrun
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-underrun-fix-v1-1-23af33abd2d7@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAHWoDmsC/yXMQQqAIBCF4avErBNUQqWrRIuyqaaFxZgRRHfPa
 vk9eP8FEZkwQl1cwHhQpDVkqLIAP3dhQkFDNmipjdJSiRQGZE5BjHQK652rsHLWGAP5sjHm+cs
 17e+Y+gX9/jbgvh8/wj1XcAAAAA==
X-Change-ID: 20261201-underrun-fix-7c884e487666
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, Nabige Aala <nabige.aala@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796122748; l=10723;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=AMBn5LaMTvTMoMvqLALFIgjoQBw6qHqkDSpe8TqK6Sc=;
 b=wfD03oEC1l6YZ+BB24fcU1XgC0uS4uymVAbgfjfDB5n09hUUTQRAQoU9mjvCHY4qkZg6qy7zv
 TUq060cq/bnAAkIwQ8WeQklUTy0vea0ZOSkbk5USKwtmePqJ+G74Z/H
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-ORIG-GUID: WavBEXSd0t_jqeoZE0UpTUwoXZ_GXVSV
X-Proofpoint-GUID: WavBEXSd0t_jqeoZE0UpTUwoXZ_GXVSV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0MyBTYWx0ZWRfX3e214cOXaGQ+
 KG8/gvJhD+5eaV/Ex0Slb3NOK317vG8te7JkTNSJOqNomZv3ptJ6tYXumStms2apc3RAMIP2Kz2
 z9UaiAnaspgCi8v81iRJECfPgVFwVeUEB2fOKuA1KJ4Y4X0nxxWdwrDVfBvvAuTgmN68f1ZsQpN
 zmBqG6hPiqSMjwbgouzxc6VwcN/E8Out3LLWuA0cHd4LYfAXf/qZLmZHFB7MFayJ25PPhyQbJNe
 i3wRsclLO+8JrzWeV58wJkajCk49zowMRmYFkH2O9l9QA+yVmraBx35Z3SCj/rut46hY3OWW3W2
 //FJmizBypUfe3gwTNUCmmY0ipGRLSkVomUzioE5KIFEF8voGhXjKnPJa2GJAOLKEz0anQCKNmS
 SiuP1296QO4gq49T2iMi9Jc7OHDBxd23nHXwpIzxO2abBAwIkPMj8nsy/HOyVsnISGu5U/p/K0q
 qp2ufXu7/9/p1KCVVlg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0MyBTYWx0ZWRfXwSrJtpjwepCo
 8jD4BTL3DPg5GzXSa92rmrN00Unubd+GZV57NCNhjnsUL0eupW0/AhjwLDRXh1vFmMx8wXnkbdQ
 JYcS5u126smHWgoRGfWjIogKSw3cN5U=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0ea882 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=gtWjr_-azLupNYs-jjUA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010043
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

SSPPs are shared hardware resources. When a virtual plane moves its SSPP
from one CRTC to another, the reassigning commit can take the async
(legacy cursor) path. On that path, hw_done and flip_done are signalled
before the hardware is actually programmed. The destination CRTC's next
commit then calls wait_flush(), which only guards its own CRTC mask and
is blind to the in-flight reassignment on the source CRTC. Both commits
end up racing to program the same SSPP, causing an underrun.

The standard per-CRTC locking cannot catch this because the two commits
operate on different CRTC masks, so the cross-CRTC handoff is invisible
to wait_flush().

Fix this with two cooperating mechanisms:

1. Veto async when SSPP ownership changes: compare sspp_to_crtc_id[]
   between old and new global state in a new can_do_async() hook. If any
   SSPP has moved to a different CRTC, force the commit onto the
   synchronous path so hw_done only fires after hardware is fully
   programmed.

2. Cross-CRTC barrier in prepare_commit: snapshot the drm_crtc_commit
   handle for each affected CRTC into dpu_global_state->pending_commits[]
   at commit setup time. On the next commit, drm_crtc_commit_wait() on
   those handles blocks hardware programming until the prior
   SSPP-reassigning commit has truly completed, regardless of which CRTCs
   are involved.

Fixes: 774bcfb731765 ("drm/msm/dpu: add support for virtual planes")
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c | 83 +++++++++++++++++++++++++++++++++
 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.h |  3 ++
 drivers/gpu/drm/msm/msm_atomic.c        | 20 ++++++--
 drivers/gpu/drm/msm/msm_drv.h           |  1 +
 drivers/gpu/drm/msm/msm_kms.c           |  1 +
 drivers/gpu/drm/msm/msm_kms.h           | 13 ++++++
 6 files changed, 118 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
index cc86e06790c4..0950983c2911 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
@@ -356,6 +356,9 @@ dpu_kms_global_duplicate_state(struct drm_private_obj *obj)
 
 	__drm_atomic_helper_private_obj_duplicate_state(obj, &state->base);
 
+	/* The new state will track its own commits during commit setup. */
+	memset(state->pending_commits, 0, sizeof(state->pending_commits));
+
 	return &state->base;
 }
 
@@ -363,6 +366,12 @@ static void dpu_kms_global_destroy_state(struct drm_private_obj *obj,
 				      struct drm_private_state *state)
 {
 	struct dpu_global_state *dpu_state = to_dpu_global_state(state);
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(dpu_state->pending_commits); i++) {
+		if (dpu_state->pending_commits[i])
+			drm_crtc_commit_put(dpu_state->pending_commits[i]);
+	}
 
 	kfree(dpu_state);
 }
@@ -462,6 +471,77 @@ static int dpu_kms_check_mode_changed(struct msm_kms *kms, struct drm_atomic_com
 	return 0;
 }
 
+static int dpu_kms_atomic_commit_setup(struct msm_kms *kms,
+				       struct drm_atomic_commit *state)
+{
+	struct dpu_kms *dpu_kms = to_dpu_kms(kms);
+	struct drm_private_state *priv_state;
+	struct dpu_global_state *global_state;
+	struct drm_crtc_state *crtc_state;
+	struct drm_crtc *crtc;
+	int i;
+
+	priv_state = drm_atomic_get_new_private_obj_state(state, &dpu_kms->global_state);
+	if (!priv_state)
+		return 0;
+
+	global_state = to_dpu_global_state(priv_state);
+	for_each_new_crtc_in_state(state, crtc, crtc_state, i) {
+		if (crtc_state->commit)
+			global_state->pending_commits[drm_crtc_index(crtc)] =
+				drm_crtc_commit_get(crtc_state->commit);
+	}
+
+	return 0;
+}
+
+static void dpu_kms_prepare_commit(struct msm_kms *kms, struct drm_atomic_commit *state)
+{
+	struct dpu_kms *dpu_kms = to_dpu_kms(kms);
+	struct drm_private_state *priv_state;
+	struct dpu_global_state *global_state;
+	unsigned int i;
+	int ret;
+
+	priv_state = drm_atomic_get_old_private_obj_state(state, &dpu_kms->global_state);
+	if (!priv_state)
+		return;
+
+	global_state = to_dpu_global_state(priv_state);
+	/*
+	 * Virtual planes on different CRTCs can reuse the same SSPP. The
+	 * per-CRTC and per-plane dependencies do not cover that handoff.
+	 * Wait for the previous resource update before programming hardware.
+	 */
+	for (i = 0; i < ARRAY_SIZE(global_state->pending_commits); i++) {
+		if (!global_state->pending_commits[i])
+			continue;
+
+		ret = drm_crtc_commit_wait(global_state->pending_commits[i]);
+		if (ret)
+			drm_err(kms->dev, "CRTC %u resource commit wait timed out\n", i);
+	}
+}
+
+static bool dpu_kms_can_do_async(struct msm_kms *kms, struct drm_atomic_commit *state)
+{
+	struct dpu_kms *dpu_kms = to_dpu_kms(kms);
+	struct drm_private_state *old_priv_state, *new_priv_state;
+	const struct dpu_global_state *old_global_state, *new_global_state;
+
+	new_priv_state = drm_atomic_get_new_private_obj_state(state, &dpu_kms->global_state);
+	if (!new_priv_state)
+		return true;
+
+	old_priv_state = drm_atomic_get_old_private_obj_state(state, &dpu_kms->global_state);
+	old_global_state = to_dpu_global_state(old_priv_state);
+	new_global_state = to_dpu_global_state(new_priv_state);
+
+	return !memcmp(old_global_state->sspp_to_crtc_id,
+		       new_global_state->sspp_to_crtc_id,
+		       sizeof(new_global_state->sspp_to_crtc_id));
+}
+
 static void dpu_kms_flush_commit(struct msm_kms *kms, unsigned crtc_mask)
 {
 	struct dpu_kms *dpu_kms = to_dpu_kms(kms);
@@ -1075,6 +1155,9 @@ static const struct msm_kms_funcs kms_funcs = {
 	.enable_commit   = dpu_kms_enable_commit,
 	.disable_commit  = dpu_kms_disable_commit,
 	.check_mode_changed = dpu_kms_check_mode_changed,
+	.atomic_commit_setup = dpu_kms_atomic_commit_setup,
+	.prepare_commit  = dpu_kms_prepare_commit,
+	.can_do_async    = dpu_kms_can_do_async,
 	.flush_commit    = dpu_kms_flush_commit,
 	.wait_flush      = dpu_kms_wait_flush,
 	.complete_commit = dpu_kms_complete_commit,
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.h
index e39831a397b1..92f7defeaf27 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.h
@@ -124,6 +124,9 @@ struct dpu_global_state {
 
 	struct dpu_rm *rm;
 
+	/* Commits updating this resource state, held until it is destroyed. */
+	struct drm_crtc_commit *pending_commits[MAX_CRTCS];
+
 	uint32_t pingpong_to_crtc_id[PINGPONG_MAX - PINGPONG_0];
 	uint32_t mixer_to_crtc_id[LM_MAX - LM_0];
 	uint32_t ctl_to_crtc_id[CTL_MAX - CTL_0];
diff --git a/drivers/gpu/drm/msm/msm_atomic.c b/drivers/gpu/drm/msm/msm_atomic.c
index a8babf1dbe0d..e59b4cc7077d 100644
--- a/drivers/gpu/drm/msm/msm_atomic.c
+++ b/drivers/gpu/drm/msm/msm_atomic.c
@@ -136,8 +136,8 @@ void msm_atomic_destroy_pending_timer(struct msm_pending_timer *timer)
 		kthread_destroy_worker(timer->worker);
 }
 
-static bool can_do_async(struct drm_atomic_commit *state,
-		struct drm_crtc **async_crtc)
+static bool can_do_async(struct msm_kms *kms, struct drm_atomic_commit *state,
+				 struct drm_crtc **async_crtc)
 {
 	struct drm_connector_state *connector_state;
 	struct drm_connector *connector;
@@ -162,6 +162,9 @@ static bool can_do_async(struct drm_atomic_commit *state,
 		*async_crtc = crtc;
 	}
 
+	if (kms->funcs->can_do_async && !kms->funcs->can_do_async(kms, state))
+		return false;
+
 	return true;
 }
 
@@ -217,7 +220,7 @@ void msm_atomic_commit_tail(struct drm_atomic_commit *state)
 	struct msm_kms *kms = priv->kms;
 	struct drm_crtc *async_crtc = NULL;
 	unsigned crtc_mask = get_crtc_mask(state);
-	bool async = can_do_async(state, &async_crtc);
+	bool async = can_do_async(kms, state, &async_crtc);
 
 	trace_msm_atomic_commit_tail_start(async, crtc_mask);
 
@@ -322,3 +325,14 @@ void msm_atomic_commit_tail(struct drm_atomic_commit *state)
 
 	trace_msm_atomic_commit_tail_finish(async, crtc_mask);
 }
+
+int msm_atomic_commit_setup(struct drm_atomic_commit *state)
+{
+	struct msm_drm_private *priv = state->dev->dev_private;
+	struct msm_kms *kms = priv->kms;
+
+	if (kms->funcs->atomic_commit_setup)
+		return kms->funcs->atomic_commit_setup(kms, state);
+
+	return 0;
+}
diff --git a/drivers/gpu/drm/msm/msm_drv.h b/drivers/gpu/drm/msm/msm_drv.h
index b65702ac0140..2d95326b191c 100644
--- a/drivers/gpu/drm/msm/msm_drv.h
+++ b/drivers/gpu/drm/msm/msm_drv.h
@@ -212,6 +212,7 @@ int msm_atomic_init_pending_timer(struct msm_pending_timer *timer,
 void msm_atomic_destroy_pending_timer(struct msm_pending_timer *timer);
 void msm_atomic_commit_tail(struct drm_atomic_commit *state);
 int msm_atomic_check(struct drm_device *dev, struct drm_atomic_commit *state);
+int msm_atomic_commit_setup(struct drm_atomic_commit *state);
 struct drm_atomic_commit *msm_atomic_state_alloc(struct drm_device *dev);
 
 int msm_crtc_enable_vblank(struct drm_crtc *crtc);
diff --git a/drivers/gpu/drm/msm/msm_kms.c b/drivers/gpu/drm/msm/msm_kms.c
index 4c7d9a06cc22..0310af0e986b 100644
--- a/drivers/gpu/drm/msm/msm_kms.c
+++ b/drivers/gpu/drm/msm/msm_kms.c
@@ -29,6 +29,7 @@ static const struct drm_mode_config_funcs mode_config_funcs = {
 
 static const struct drm_mode_config_helper_funcs mode_config_helper_funcs = {
 	.atomic_commit_tail = msm_atomic_commit_tail,
+	.atomic_commit_setup = msm_atomic_commit_setup,
 };
 
 static irqreturn_t msm_irq(int irq, void *arg)
diff --git a/drivers/gpu/drm/msm/msm_kms.h b/drivers/gpu/drm/msm/msm_kms.h
index f25b31e502d2..104145b41fe3 100644
--- a/drivers/gpu/drm/msm/msm_kms.h
+++ b/drivers/gpu/drm/msm/msm_kms.h
@@ -68,6 +68,19 @@ struct msm_kms_funcs {
 	 */
 	int (*check_mode_changed)(struct msm_kms *kms, struct drm_atomic_commit *state);
 
+	/**
+	 * Track dependencies on shared resources before swapping the atomic
+	 * state. The CRTC commit objects have already been allocated.
+	 */
+	int (*atomic_commit_setup)(struct msm_kms *kms, struct drm_atomic_commit *state);
+
+	/**
+	 * Return whether this update may defer its flush until the pending
+	 * timer runs. Resource changes that require hardware completion before
+	 * another commit can reuse them must not defer the flush.
+	 */
+	bool (*can_do_async)(struct msm_kms *kms, struct drm_atomic_commit *state);
+
 	/**
 	 * Prepare for atomic commit.  This is called after any previous
 	 * (async or otherwise) commit has completed.

---
base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
change-id: 20261201-underrun-fix-7c884e487666

Best regards,
--  
Nabige Aala <nabige.aala@oss.qualcomm.com>

