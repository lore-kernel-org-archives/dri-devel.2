Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 223E6606A334
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 13:39:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WqqG9+Hr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OQRPSziv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4D9C010E99C;
	Sun, 20 Dec 2026 13:39:43 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DCCF010E8CC
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:39:27 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BK9rul9156656
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:39:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 MDFiSyzrhfq5ERXEiG808hzil8kvZA/8yP4ZbhJBi7w=; b=WqqG9+HrUHaEg3G6
 EnslvmJc1HyvnmpzjSL8vbbT4BLUwdLoQFXR1owsZedpChxBrRJx6B1ieznzcmfh
 039AZaKzMo4oqgdFzUIMNdgGuDBjrFO7lb+M5C5I5xrf0MJ83CIFhJzZiZMF7t6g
 mJxMI2iC4J8eUXeXW17EpTYfeYpiKc0NV3eJ5BhVV6CSirHnho9k1q6YCWODqjjI
 TcRZmYx+KodiOp4XrqaOeXOh6aQFvM6edD5XrACEGBGpPL7rlNGndeOAHIBvldFR
 tbNPdkfEDAu8YB6Fwmaq8mtWmdm0Mf3XdIJXh9Wzv8YN1DwzE5u1VerPTboZOScF
 FCcUkw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8hu7kw-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:39:26 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b9618804bdso3314622a91.3
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 05:39:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797773966; x=1798378766;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MDFiSyzrhfq5ERXEiG808hzil8kvZA/8yP4ZbhJBi7w=;
 b=OQRPSzivdFteD3aMg4xCdth2g0kios988N261X0VQTrCNtFHmS8Er6+OWILVfXLhyS
 t2p4FstsWZSGxjV2TW9nN8nCIOKE/meeBEWHrxoFqayBGoOydzxqnpg70EY6dY1fMaMB
 Fn8elmq5Fwp7upBn361ZkjzBhglH6llI2Jtofc8FlXl8jYprTxyhUj4EeNelGrJ0NTwa
 L6teOw9fNXQ1SXxjmHwLYRCBxRouzP+QEXu6lYTlqfzczV0KsLm4XWCtVC4TgnSrPqLK
 c4woauQ1TRnchi5oVqo2vbwPyjT9+f5Kmht2DZhkcKreFwwzdMWwLTuwAWiH8qBk6SVz
 L8Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797773966; x=1798378766;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=MDFiSyzrhfq5ERXEiG808hzil8kvZA/8yP4ZbhJBi7w=;
 b=NPM4AYzj9cu5j00yHkS6NIlxPAjnPCuiLM+q+lU4ZrjkXWdi/uJ4bRnFzYIinMdPpp
 w5+Kn2T9tsCoow+fwKPW41y0tv67AtmqEwqvbaD4xhc7wi0jcrr8zmcI3aI47oOs+t1E
 er6m8zE8IsebNAQxHHmy3Gc/5uEU+HCm/9t+CGon84ItYZLLlxyWJzOMdPAHEFmywV6m
 fAh46vJe4VpoqtPvaSk67Da16SwKvQcKRHgM2ZuXOs8SBkd0m8La4E8k6epS38iQwFoy
 W1u+QULCpNAlIQl2cuK+v/3eGT3K5vIeCK7PHHYAwiMySuFYkxI1JAKHbaBNBpKAoafd
 oaHw==
X-Forwarded-Encrypted: i=1;
 AL+hErFIUc2jkaXGT6tztwsHbbNFIaqH2jetZLEk6vtQ2HfvVWJOyPeDvfSVALBrvBqd4KZcgJ2TSnKbJ+k=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFp5vkZZP3Cwnme/27fo2Ic/HKdRGEagcAj20vM4tqgYAaGEGOh
 swsrnFtqnoNq8W1G1XUtoUa46UujjedurUWKtHKf2/YD6YNQTFTEJJyhsA/Ibe9WfuKgBOWVnfP
 zHdEYCqWIXq8Vub30aG4HFF6k7zlrC1c/QWsy2fmW59lds+2I7ruUOraS/HGW2GhtsFLrEYILeu
 CLS1k=
X-Gm-Gg: AZFdTZdu3+N/UiGZ4aq1mEiMqBQLk+Ssbcisn/lGr9Z2xtDUK4szQts4FKiD+zcqA8/
 /OHckKsv5eFeRWQJHhX8owB8SE3dw9Yfc2LFE/+fzIDhT++p2+JKhD36GpS7PchdnC3W51Poamr
 ij6v2ELWGMdcXYCODhWyf4JgaD/eL45ZnD0jlsmIFzl9ALEJM9bva1JDtwDMFg/Ixwet409Un1u
 dwaXLQYKk3Blq8QXl8NCV8+p5FfuZdF8tmJqdSfzO0u/YyqhGGSVbgPIijWdJhmOG6C6oazTEP+
 bWl2uG7TrWlkueQXDxlARl2KKwzjPPPjFu4oVYkyvZvtkD7HihushYc+6qxEZ2RMn8NK8Y4aFao
 M7dR3GFHp+0WZ/ob6zElBIew6ee2VAord1ofJ27crivthGWX9db8g9kN4z5aQGHd8YYHSKKGAMI
 EJHZ5LKwMTItX/EN0H+eoj
X-Received: by 2002:a17:90b:2885:b0:3b9:609e:f957 with SMTP id
 98e67ed59e1d1-3b9b3d6fd38mr3238301a91.64.1797773965833; 
 Sun, 20 Dec 2026 05:39:25 -0800 (PST)
X-Received: by 2002:a17:90b:2885:b0:3b9:609e:f957 with SMTP id
 98e67ed59e1d1-3b9b3d6fd38mr3238285a91.64.1797773965360; 
 Sun, 20 Dec 2026 05:39:25 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7415ffd7sm2508152a91.8.2026.12.20.05.39.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 05:39:25 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 19:08:23 +0530
Subject: [PATCH v2 12/15] drm/msm/dpu: flush DP DSC peripherals at each
 frame commit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-dp-dsc-v2-mst-v10-v2-12-2b43ad5759f6@oss.qualcomm.com>
References: <20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com>
In-Reply-To: <20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797773899; l=2476;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=YwagetYRE/O5E3eOvr5mnrCoAKx1519xQrUXC24XN44=;
 b=HIDLh/sXhSHWcP1NgvYQUNYwtjTYmb+tinRkn1gVPsB3HzRxM8u9tIXgIu1/2QlmAv+kmLx6M
 qOaGY/adfYwDwUaWW+EMakDP6n6xcMRYxi00QuHqa5/DynSk0NjppQ6
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-GUID: vclKFrfgod-5AxNtRw834Psy-enITJfq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfXzXEJnpOe+FsE
 5KlxuDjeTiCVOElPXR2Oext5QQvewOwYpa5EVvrUUg8ah7OBeDiLVdj3wW0nhizQOP1y/l1/sZw
 0IhRdn4qrMeuLZ0wW7H3eC/DZz1sot8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX61eAA/wW9mwY
 uQSxTC9eCjqVTwZreF0bS+fnzprG0O+quGexm4Hp7p590+6ZRGIXIBPKp7a5tg3nI5m2xAvhbco
 v6ftwcJBNhEAzIDUWeqe2Zp8Bdw9nxWwh61KiFiQUE4QSdZAu48Etb8/VdcK4y8UJfrenUcXyve
 u2eEqRzPXSDCEgDje7vqCxkkIpOy7fpJwmMkwUMSFvq50LHXriz1rHKzGvVKC2mBwpCi6uXTcSJ
 Y1M5gh8PeiOkBAVkZM9bKCdng/JWgg0OJjVKlyi6dn2a4okc7LmcbGxEcp02U9n/CcPpTPqq3ON
 lc7wRvS6YIFbTEIiWSEcoMID6lBbLUiIfl46mfjgox1p6Mb8tjEXa16/ctAdGfy++z71uJ/BEg1
 FNxY/SDkTojAmUTLdGGsqoVHbH0Lj+wQkWlGS1DU1m7PghZJC5Gp/wbIQ5ih0DE1mTPGaT6l6fa
 e4MqURr9+zFPLEsKjyA==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b27da8e cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=BOiWjFaveL4j9mBvZPIA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: vclKFrfgod-5AxNtRw834Psy-enITJfq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200040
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

The DP controller selects peripheral-update mode for PPS and SDP packets,
but DPU requests a peripheral flush only during encoder enable and only for
YUV420. RGB DSC therefore misses the flush, and clearing pending masks also
drops the request for later frame commits.

Issue an additional request from the common physical-encoder flush path and
derive it from the committed encoder DSC state and connector mode. This
covers DP DSC and YUV420 on every frame commit, including MST connectors,
while preserving the existing enable-time request and leaving DSI and
writeback unchanged.

Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
index 0d1f9a982cba..62b061f6379b 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
@@ -14,6 +14,7 @@
 
 #include <drm/drm_atomic.h>
 #include <drm/drm_crtc.h>
+#include <drm/drm_edid.h>
 #include <drm/drm_file.h>
 #include <drm/drm_probe_helper.h>
 #include <drm/drm_framebuffer.h>
@@ -272,6 +273,19 @@ bool dpu_encoder_needs_periph_flush(struct dpu_encoder_phys *phys_enc)
 	       msm_dp_needs_periph_flush(priv->kms->dp[disp_info->h_tile_instance[0]], mode);
 }
 
+static bool dpu_encoder_needs_commit_periph_flush(struct dpu_encoder_phys *phys_enc)
+{
+	struct dpu_encoder_virt *dpu_enc = to_dpu_encoder_virt(phys_enc->parent);
+
+	if (!phys_enc->hw_intf || phys_enc->hw_intf->cap->type != INTF_DP)
+		return false;
+
+	return dpu_enc->dsc ||
+		(dpu_enc->connector &&
+		 drm_mode_is_420_only(&dpu_enc->connector->display_info,
+				      &phys_enc->cached_mode));
+}
+
 /**
  * dpu_encoder_is_widebus_enabled - return bool value if widebus is enabled
  * @drm_enc:    Pointer to previously created drm encoder structure
@@ -1688,6 +1702,10 @@ static void _dpu_encoder_trigger_flush(struct drm_encoder *drm_enc,
 		return;
 	}
 
+	/* DP PPS and SDP updates need a peripheral flush on each commit. */
+	if (ctl->ops.update_pending_flush_periph &&
+	    dpu_encoder_needs_commit_periph_flush(phys))
+		ctl->ops.update_pending_flush_periph(ctl, phys->hw_intf->idx);
 
 	if (extra_flush_bits && ctl->ops.update_pending_flush)
 		ctl->ops.update_pending_flush(ctl, extra_flush_bits);

-- 
2.34.1

