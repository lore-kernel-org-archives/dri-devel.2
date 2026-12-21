Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7AD3606A332
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:14:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZVjWqpFN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LhPfSyb4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F044E10F1E8;
	Mon, 21 Dec 2026 09:14:32 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 25E7910F1E8
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:14:22 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL7pqiH3564886
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:14:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 D69t7V8epmo/DTRlsHvvTyV4ttgbngIGZgRWTPih/do=; b=ZVjWqpFNUlf7ad4q
 XnRKJJruCnv6D0FSFuTXfUZlWJpXgUd4WHNScVQHxmBfR10rMVJHRdlttJRAOJlk
 6zFV1NFQEZywVR33w2jr/kBKQVjl9LZwrDKqc9MDVNAVsWTSu+RRon7ftl2ZjbXp
 DI5YGTinsz+xQlGFu+fJkCRvT9ceyP2JHrJJQmuemTAlR4FHtw/X+5Hy4lyq9OwM
 LxUM3AOmOtJZe+rMFdbMV8qJjkS25IkQjzzW9lz+gcOR+9FClrcadQP7sUF65pzu
 X458TCTQrXt7u/slYKSi3UddcnQ4fGx8Id+N2UeGQh1SBLceXm6DX+GxMf8zULmB
 BpCmcw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com
 [209.85.210.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpxg6rn6y-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:14:20 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id
 d2e1a72fcca58-8b5e3b5daffso4889325b3a.2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 01:14:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797844460; x=1798449260;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=D69t7V8epmo/DTRlsHvvTyV4ttgbngIGZgRWTPih/do=;
 b=LhPfSyb4AJDiItidM15ebGpPK7k5kBvs+r6j0XduBR02Lgvt9bRTu6o0RWlzcCUmGa
 PFvxglzpYndem3YYmIrVausUrXpKCxIb+cqVPm5d/4roJPpjVaptP5tQFjEWoVZqmuaT
 7TV2Lv3xx74APkRonRU3t5baav2hoZCCLKALVSUSM1g2MSLSYwr3UuWhVvTUNk8KVxbi
 fWn4sGEhymNUnZn5Rw24Jwl93LWyQNAvRYuZBSBqPXG8QsAYpXz8v1nLXHSgxpokWqja
 zQzqqVhoL8Fzuo52e5VPOPZNhnn89OUrhAEGxl7Rn5xaQtE6rvofZUpvpimkFtkpm4nV
 zjfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797844460; x=1798449260;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=D69t7V8epmo/DTRlsHvvTyV4ttgbngIGZgRWTPih/do=;
 b=ax9IBZl+k5yqk+/Ljdb3UTOs5gMWmPwZ42wQm5HKjUDHl38+5TUHrfWnowzeWYfVJJ
 Ctzmd4lPZ0CnloCYl5g909XC6h2TtdwYKSScxqerrB2RVNeh7KttEcg5eZo+aU+OUbdQ
 EeN2p8vkQ0BlyfLWJhxlBmzpLoais3vYcPVtWWIEu4ifBAu/GWZiWGieRNDerXpYrZNC
 UIjyuIeyKLhqrHVrkofI2Pr3gWccZP6Yjf2r5C6JyywrzkF8lCqqazIeGM5ryHVPMtt1
 Jk9U24GP6YLPJ0fMGAJWeFLXtlXJ7b5Z3Qq+hfX6W8qa20SbOeKdVJi5ZF/PDucUnO99
 HkXg==
X-Forwarded-Encrypted: i=1;
 AL+hErHbiSUolF+8UiWlvD7TkEt0DwVKvATlW+tJ0VH9boMjrG88dysdT6g/cez7D/1nuSt42U9Kdqz4GBA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEj43STJvPpOVOcNSCzhx6bU4+y2YbQtH0wKuW+E5+Jh19MJL0L
 bBBMIWNUkYd9WMInE9uG8YyK1+EKr85lPhIrbwMD1RX9Ug+80vBVWOBw0VoxS7h8M7niKD2Xv+e
 edxP7y98fA9B+/NwvsW+8Xjc4PBYCZzzvPyCNOLZ1cIosnogIaSQEC/qlfyLBvAAk/zLO2lA=
X-Gm-Gg: AZFdTZf/lFU6rhZlZ7CCtw/heBsmMikMwoTokiJka/EiBtYh302fZucTGOmcJWKfmkS
 25YadH2s8/FSx8pZ0QM1i6lMRYnrRzCZKvF2szExAokbfw8MWiviHx7MUowcW5u4Hhn2sBHfTHO
 MnlKgr3N+X/6bXf2pn3HEo9xHmd3CCZF4gaLdfvsFHlT1jv4nGNy8D58rbqhW79OGVs0sOwVGnR
 rDMqjv7N7UTWxM6Acf5pToczQ3vLQopYEYGbSlWpXZ4hfFtvoM/UMggSt1MCYJOzOV6hPiNEALN
 rXd0oJxoVhV5Q8bmtjnEgOWqfvErWbnVJenivcJyClK7NNHhNm+KncTAyAbfBY0IBrV9vYuAQx6
 LdHKN7RmbACHpddGbhBP0eumdtG2TDGFt6QgWBKS2g00iJzMKU7mANvNioyQqBwRKHgjcppISqS
 DAcm2loEXgE5iEm+czYQhHwAJPoIhlm4d9Q0V1
X-Received: by 2002:a05:6a00:800d:b0:8e9:cfd7:adb6 with SMTP id
 d2e1a72fcca58-8f2461407b4mr4087970b3a.54.1797844459781; 
 Mon, 21 Dec 2026 01:14:19 -0800 (PST)
X-Received: by 2002:a05:6a00:800d:b0:8e9:cfd7:adb6 with SMTP id
 d2e1a72fcca58-8f2461407b4mr4087956b3a.54.1797844459351; 
 Mon, 21 Dec 2026 01:14:19 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com.
 [199.106.103.254]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24626cba8sm5099115b3a.35.2026.12.21.01.14.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 01:14:19 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
 jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
 airlied@gmail.com, simona@ffwll.ch, konradybcio@kernel.org,
 akhilpo@oss.qualcomm.com, jordan@cosmicpenguin.net, antomani103@gmail.com
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, yuanjie.yang@oss.qualcomm.com,
 tingwei.zhang@oss.qualcomm.com
Subject: [PATCH v3 2/9] drm/msm/dp: free the audio structure with devres only
Date: Mon, 21 Dec 2026 17:11:30 +0800
Message-ID: <20261221-dpu_unbind_rebind_display-v3-2-edc3853202f8@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
References: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX0B4vbvtdK0nk
 DuQOU4e/JlgXeiKEBWU8PO5Zm3BySNdfIMrOQjmPas36WKkwkKswt0ApgVo7ZfP+TgCpuwEcHnL
 eQv3IaAxYefx6o3hy480qD6cAl8Rz0o=
X-Authority-Analysis: v=2.4 cv=Ev5HPicA c=1 sm=1 tr=0 ts=6b28eded cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=1qm4Nu0cj-x9SBJdulgA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: zbnii-IvJJmOZqekAnWtSyUtMKsxrRHi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX4ArLxbBOdb6m
 SS96e3wnDYDKnbAoTvX3PBOJyqF/kXjrHHa24fICgU5zWyO1zrzu2Lnd/kx6t664G94VXFSKhoS
 CbsDj/GDvKcsu9g4KIs8PJwwyqPkC2d6lVdeY4bU812D05FyHkb/sYvzgzxBGYTMAoWusIhYusZ
 DZ8+jy61IaP8nSKZLUFfj+sYnC8DyDRsSmqpSLjbnsEFl8PPqmZi+uRPaKyqYc+K8AIWJvd8/04
 lsfgj/fRyCFcYQfCTImzrdN1MZkqberiYErTcNjagSi8VJsGESJHBr8h2is0Lf6PjmBs5L0hoNv
 KFxYEL9wxlGj2Oh8i7T1ogmSVZn0Yh/csDOK1Y4uS10q7L0tPgtjg5BPhWfh4LjvgWW2VvfKq4q
 a9nAOljZTXJRVT03VkBuE34fl+wOFCdmYd7XR+sp8+7KCR01OMvplbD0rSUhn3abboo2duxA/qe
 PXDtOOXpy/kg15qv8Hg==
X-Proofpoint-GUID: zbnii-IvJJmOZqekAnWtSyUtMKsxrRHi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 adultscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210025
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

msm_dp_audio_get() allocates the msm_dp_audio_private with
devm_kzalloc_obj(), but msm_dp_audio_put() frees it again with
devm_kfree() from probe failure and remove. devres already releases it
when the device is unbound, so the explicit free is redundant, and it
happens before devres tears down the eDP AUX bus.

Drop msm_dp_audio_put() and the now empty
msm_dp_display_deinit_sub_modules(), and let devres release the audio
structure.

Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_audio.c   | 12 ------------
 drivers/gpu/drm/msm/dp/dp_audio.h   |  9 ---------
 drivers/gpu/drm/msm/dp/dp_display.c | 20 ++++----------------
 3 files changed, 4 insertions(+), 37 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_audio.c b/drivers/gpu/drm/msm/dp/dp_audio.c
index 4828b4399aaa..16bcb2407d39 100644
--- a/drivers/gpu/drm/msm/dp/dp_audio.c
+++ b/drivers/gpu/drm/msm/dp/dp_audio.c
@@ -363,15 +363,3 @@ struct msm_dp_audio *msm_dp_audio_get(struct platform_device *pdev,
 error:
 	return ERR_PTR(rc);
 }
-
-void msm_dp_audio_put(struct msm_dp_audio *msm_dp_audio)
-{
-	struct msm_dp_audio_private *audio;
-
-	if (!msm_dp_audio)
-		return;
-
-	audio = container_of(msm_dp_audio, struct msm_dp_audio_private, msm_dp_audio);
-
-	devm_kfree(&audio->pdev->dev, audio);
-}
diff --git a/drivers/gpu/drm/msm/dp/dp_audio.h b/drivers/gpu/drm/msm/dp/dp_audio.h
index ce2342856adb..f4539337f62e 100644
--- a/drivers/gpu/drm/msm/dp/dp_audio.h
+++ b/drivers/gpu/drm/msm/dp/dp_audio.h
@@ -36,15 +36,6 @@ struct msm_dp_audio {
 struct msm_dp_audio *msm_dp_audio_get(struct platform_device *pdev,
 			      void __iomem *link_base);
 
-/**
- * msm_dp_audio_put()
- *
- * Cleans the msm_dp_audio instance.
- *
- * @msm_dp_audio: an instance of msm_dp_audio.
- */
-void msm_dp_audio_put(struct msm_dp_audio *msm_dp_audio);
-
 int msm_dp_audio_prepare(struct drm_bridge *bridge,
 			 struct drm_connector *connector,
 			 struct hdmi_codec_daifmt *daifmt,
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index aaabb953fdad..682e7dd28189 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -547,11 +547,6 @@ static int msm_dp_irq_hpd_handle(struct msm_dp_display_private *dp)
 	return rc;
 }
 
-static void msm_dp_display_deinit_sub_modules(struct msm_dp_display_private *dp)
-{
-	msm_dp_audio_put(dp->audio);
-}
-
 static int msm_dp_init_sub_modules(struct msm_dp_display_private *dp)
 {
 	int rc = 0;
@@ -1345,37 +1340,30 @@ static int msm_dp_display_probe(struct platform_device *pdev)
 
 	rc = devm_pm_runtime_enable(&pdev->dev);
 	if (rc)
-		goto err;
+		return rc;
 
 	rc = msm_dp_display_request_irq(dp);
 	if (rc)
-		goto err;
+		return rc;
 
 	if (dp->msm_dp_display.is_edp) {
 		rc = devm_of_dp_aux_populate_bus(dp->aux, msm_dp_auxbus_done_probe);
 		if (rc) {
 			DRM_ERROR("eDP auxbus population failed, rc=%d\n", rc);
-			goto err;
+			return rc;
 		}
 	} else {
 		rc = msm_dp_display_probe_tail(&pdev->dev);
 		if (rc)
-			goto err;
+			return rc;
 	}
 
 	return rc;
-
-err:
-	msm_dp_display_deinit_sub_modules(dp);
-	return rc;
 }
 
 static void msm_dp_display_remove(struct platform_device *pdev)
 {
-	struct msm_dp_display_private *dp = dev_get_dp_display_private(&pdev->dev);
-
 	component_del(&pdev->dev, &msm_dp_display_comp_ops);
-	msm_dp_display_deinit_sub_modules(dp);
 }
 
 static int msm_dp_pm_runtime_suspend(struct device *dev)

-- 
2.43.0
