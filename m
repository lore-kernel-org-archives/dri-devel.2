Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE372606A327
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 06:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MLoM9WzJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XEq9qQpK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2858610E69E;
	Mon, 30 Nov 2026 06:57:07 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1263B10E380
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 06:56:53 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AU5GLqb3992132
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 06:56:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 cI3+4GumC5F/cYUFu2JKZRB+2M3maUkvmUP/UE4irrI=; b=MLoM9WzJzsSNVJAi
 f3OJUyVuvg75JTBL6SkqEWTI9LwwbPJ4KNr4svXeUlYC9Fe69i2Rv0IKpXWuXD38
 JTfSuebuwrPv6uU8atekMakzmhSW3qzVe2vTIjbZwwvpNJsaVY/y+1v8IPMrVsVY
 Jk7b0FbhfWQ+HT7D5Kyb58RU6t1MCDLKj/B6II75D4IsHqYE3r004kuUwn0guM1l
 I9a6DGrkq3HQpEVoTeKIJPIxNrDgjvh0sRnAYy50f2OIh2BFCa+rxhLftXttCmHq
 OH36jqdw5sXCq248N0yshM8o3mBlGiEHR1C6V6HLOZfVMmfHO01hmjbDPnopLRfE
 1WmkgA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1rrxe-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 06:56:53 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3b4232374d6so13678039a91.2
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 22:56:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796021812; x=1796626612;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=cI3+4GumC5F/cYUFu2JKZRB+2M3maUkvmUP/UE4irrI=;
 b=XEq9qQpK0FFqBfZ1Axc6l4PPZlSZrwHZ2c/wmEliY2QtAXRd/GVk+1W61ccZcAwbr+
 STfj3AzUW7IUIWJgPO9ZFt7Z2C4YDhJdzX+ga88Tj775D5qVR8sm2AJO12VWuDn/EtZj
 RL72+SRsqN8G+0HouMV39oj1Gx0BfmjmI/a01k5NG6xL+4kW4hl3qmC1Cs5QeF1u0Fek
 V5Co8BoVNnR2DxgmlHN60fcPqRbGyVoraEWkbKFcjxU/qJdXoU6ib7n71dxFOV0KsvrS
 M2Opsz538m/lKYjiEC2Yel8cGEIjuk6CYiHRChyXMnUdN7fDBaOTbXhipVBBLRWsuy4B
 XiFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796021812; x=1796626612;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=cI3+4GumC5F/cYUFu2JKZRB+2M3maUkvmUP/UE4irrI=;
 b=cil3ghySCFV5iYvcsphrYqhBoQzEunmpadKq2KtCpbPxMTJsK1spOPZix/AS31m8ZQ
 duVnRQ6m+3bCvHe/zdgmLeR8oqG5xjs5sbzTEj8raUtXFDGz8Kxf1Nmn//bSPk4s6V0D
 KN1otOMVMcZbxFFdnV/6ii4qqC0bA16Ey9c1Yy0LBNPlbSolpb4qFYQujB8XDiZAU90g
 IU91D/qpsNYA2SXZInfmd3+cHMEaOY6ROa/nkDVZoQtQTdy5z6zUj/MlEVWMbceVsuw1
 R3wmPgu0spZgWV64Epdz2qckeJU/roaIbctO05vuW32jOni9x9Lfs3He2B1LLF1TqUrm
 DB0Q==
X-Forwarded-Encrypted: i=1;
 AL+hErGV0+e7npmeIlgBLv4TTQ6cOdkvzGhrI/tWlbwPr/KjSEbVXPUGsBQZOj1otGLSqMNo+TK6VfOjiDs=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+5ikUGW55pvvBv3lCcK6kFJyc1L0lj3cXhbnNBF1kS5W83Yqjz
 CwfUIFaouf0ZIBwgydy9V6jrlhMJM7I/ToIkPkbws31RebL7sOmOzAGiTcXqLA9MbfGRhyPYKBh
 JHE6jkXguLz1OyepDClAshgbJGGfd/aEakzQ8NImF4e8SJ2Fe/8RR0ooFu5sKkJ0TWMZpK8s=
X-Gm-Gg: AZFdTZeXko76VOYYhHGwqDRgRHJB1JIpUR63Xu2vBeR7+QkKAut6zN0WAeyIqjh2GX+
 cSaWfnqnay2KH5Q2SoCkqWtWTPzEwBdsDwsWsVXgxjvm84WIecUH7cNKOCOFlBp+Zrmv8xg1yZS
 eF+2ToRDCYCW93ZMs2zVqttPlsgdNBJ0TT37zbd3eOT2c0uvFoRyqgLja174yoXJ825UfZ8ncT5
 fGmGrhxwOkRi5i+L+5McgvN70j3cXM7aNDh14qB0xupFH/qXaHJukkDgr3TjwSNqk4tE40h92Vc
 FXwAz9O9IFV3LDYwIjQCfjey5O7UeQ25/msIIRoFTIZ0Faqz0//8upagcIWE6DqigtUWh1zfaHU
 DYPtmnYF6cUycYEMvX9DAR5YtTSmFRkF0c9npE31D+E3032kNI+MbaHRq1Wb1ZW5RavtJ64Hkkg
 XMFvBBBoasAB1p7s53r2zTJlbV
X-Received: by 2002:a17:90b:2e47:b0:3b4:1884:9846 with SMTP id
 98e67ed59e1d1-3b41c7e0d55mr29313199a91.6.1796021812043; 
 Sun, 29 Nov 2026 22:56:52 -0800 (PST)
X-Received: by 2002:a17:90b:2e47:b0:3b4:1884:9846 with SMTP id
 98e67ed59e1d1-3b41c7e0d55mr29313184a91.6.1796021811582; 
 Sun, 29 Nov 2026 22:56:51 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com.
 [199.106.103.254]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5639e13f7sm8537270a91.12.2026.11.29.22.56.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 22:56:51 -0800 (PST)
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
Subject: [PATCH 1/9] drm/msm/dpu: clean up the self-refresh helper on KMS
 teardown
Date: Mon, 30 Nov 2026 14:55:04 +0800
Message-ID: <20261130-dpu_unbind_rebind_display-v1-1-c335387de1bb@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com>
References: <20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d1e35 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=oDgR1yVhYMtPdC3DAJsA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: yQI4sMUbu9p6G-Ta2PZcOC7YTZV7lH3U
X-Proofpoint-GUID: yQI4sMUbu9p6G-Ta2PZcOC7YTZV7lH3U
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfX7WzbpAs4byxq
 MOoeOY30wjukrFXMFltaMq/q4vAo/aJ/kfAzJxHaSzWwnVDzNwy8OP/3x90CG+z/N0D/HOvXDWZ
 qVntK2fG0zuqSADCHzJtaAfVXxt+kB8nYuNTZ/izKVtWtaudpBUuStAu8ov87WJaKrGPxL/Bur5
 5BZSQXPu105A5ZvQzypx5wRzqzM+EjH0djF/hv9Kb7TOcdQTdsD0gfPairFdkczYxYoJ0G8h9yI
 01ouKqJlRYBbUf0sjPjqGFD4t/DhUY6KrlVHOnJ/5BwgqanMfn84FETfN0P61W4e+2HVX47reO3
 574IX7zVa6U3MMHan/X8vA2FSZSb7KgBRkoH49x/WZLdfQbhvOQt3DPXVFGOUjq49VyILoWw2rg
 16QdI6sqxpAZVNXPrPuGGOdPdlz7gPLQhgJhBD5eKUZlHxt0YP3voPn5Wr8ydBFwJlKh11qFrav
 Vw+ze480zpy+M5nzBJw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfX1aEfU0eV9lsi
 9O4NXZaFzZf84a2LoVv0yLVP4aHAoJbaHJ4Zxc/ApX71EWkbYaYkeBrJNVde1J56etUBN8xrwYp
 /i+of0aQIZOmsvbImznysg5tc/VBI58=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1011 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300027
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

dpu_crtc_init() sets up the self-refresh helper for each CRTC, but
drm_self_refresh_helper_cleanup() is never called. The helper re-arms
its entry_work on every commit, including the one done by
drm_atomic_helper_shutdown() on unbind, so the work later runs on the
freed DRM device and CRTCs:

  Unable to handle kernel NULL pointer dereference at virtual address
  0000000000000300
  Workqueue: events drm_self_refresh_helper_entry_work
  pc : drm_atomic_commit_alloc+0x18/0xb0

Fixes: 1122697810e5 ("drm/msm/disp/dpu: add PSR support for eDP interface in dpu driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
index 1b6286dccfc0..efdde46f67f9 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
@@ -17,6 +17,7 @@
 #include <drm/drm_crtc.h>
 #include <drm/drm_file.h>
 #include <drm/drm_framebuffer.h>
+#include <drm/drm_self_refresh_helper.h>
 #include <drm/drm_vblank.h>
 #include <drm/drm_writeback.h>
 
@@ -905,6 +906,7 @@ static void _dpu_kms_hw_destroy(struct dpu_kms *dpu_kms)
 static void dpu_kms_destroy(struct msm_kms *kms)
 {
 	struct dpu_kms *dpu_kms;
+	struct drm_crtc *crtc;
 
 	if (!kms) {
 		DPU_ERROR("invalid kms\n");
@@ -913,6 +915,10 @@ static void dpu_kms_destroy(struct msm_kms *kms)
 
 	dpu_kms = to_dpu_kms(kms);
 
+	if (dpu_kms->dev)
+		drm_for_each_crtc(crtc, dpu_kms->dev)
+			drm_self_refresh_helper_cleanup(crtc);
+
 	_dpu_kms_hw_destroy(dpu_kms);
 
 	msm_kms_destroy(&dpu_kms->base);

-- 
2.43.0
