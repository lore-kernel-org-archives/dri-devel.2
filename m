Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E37D4606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 06:57:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q3jsKl1m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LJb9fbJQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 48F9610E575;
	Mon, 30 Nov 2026 06:57:25 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 46EFA10E6AF
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 06:57:07 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AU5GbrZ1152401
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 06:57:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 VQBWgyfQBvrrl3E8zE9wc4AkHxrwdm8ENovbjXBI800=; b=Q3jsKl1m9EzL9KTU
 cEOP1IZr1dpb1TYj3SmfpkFWpZkYBjpQ8hPb+j7MytWugrcr6bRMBRbV5tmFxDsX
 3i44CZHkPrO9vBfi1cRgrQBl0q2lrjU6nRx36ncQJ5JZCg4YivzAse3UzC6wTeg6
 5kwKaan9H1J8s1Wp1xec+u3MSJ4YthMQpyFklemEsZvdgioUFuqymEFNZjogW2h5
 v/M5+54jq2+jkd9E7Y+Bzi3IvWW7XMiATc+A7D/dazbddEyDj/HZTs/x/fWt1AM2
 qImvXMT62Jj6ZnYOttOP0b6KxK0dony3QHtFENP6AAQ7nFfcq+z0MHGgHf4CK631
 TanNRA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qqen0t1-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 06:57:06 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b55745994eso1259672a91.0
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 22:57:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796021826; x=1796626626;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=VQBWgyfQBvrrl3E8zE9wc4AkHxrwdm8ENovbjXBI800=;
 b=LJb9fbJQOFsr3Nk5JEmQSKrW2xyQhV+HDicESTtkHm+YjerHC1PNLmOb3+nUajBxhu
 3vqZmdjB2ev3nShpCXkjFljjL13leVXuIDQ5Lod+sAbuNSyXMgkqDLWfTlBxJJLcVgPf
 h6hVwCBCdHTDWUwrrQICQdJGH3mtHE4/LUPcW30nAEXS/fCTfSWLYG1AMtkZws4j2RoF
 F9+deZy41/1CgPhzBvZZUkjSpbJWy+Xk/ktuAUdu5ys+UFHKcOEV11eE9BM91hMMfaVQ
 AOh1KHID4XqYQXCAPsJagGGS3UwXj+Dg7pm0WvBaSHD39bj1qeUVCA8fhsWuO7rt361Y
 tyBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796021826; x=1796626626;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=VQBWgyfQBvrrl3E8zE9wc4AkHxrwdm8ENovbjXBI800=;
 b=al35SU3MPa6F+VbMPP7V7uqiTp29655p0RHW0x5FAgbJP3u4Ph+zdC3L1lzWmu/jsh
 y9W8+/aq+u17exT2zgIC/HkPheDys3mJwBEg7NdlmPs/gj08hjEmcnFfBfQchNGi2smI
 8SzB0Ey0te+y31ggowBad5u77vLoCxPhuPO4Prlegg6b4amLZoQLEPDnu1zyNfI4PDU0
 1SSdMcofdzCAGp0rahFofpuVu0zXJZgcPf0I/BZglAZdabZgOo7rEIWEN+g+w8XQcdXt
 b+GqG3v+1whb0XXsIlWgt2AV0Q23KFGn7CYF3/Tv7fHIUYgwWNwva8j5FaWkii1hPfud
 QMaA==
X-Forwarded-Encrypted: i=1;
 AL+hErH5QAeI3UHlcDDRa4Rkp/jfPXlF6o+g7E2egygbumRyRFAowxvNMlYekQWsMNtK6sxLzJQ11gZjOqg=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/J00S+05s7fVVZwFDa5AHA5qgHyXQm7y4fAhVeze/+NEzKUjat
 DDZxyDPshC8cgkwwo5ScZRU4GjYtrerokAwl+Rj7+/P+frBiq7rAZjphoOCtzBoY2UBKPie5Gk/
 TQdjClcoxLu2el1TWStu0HNwpHmK9YIYObSk0/ybLkH3FXFC+3A21Y1RchlDRxfE1FA35HJg=
X-Gm-Gg: AZFdTZeVXfl4JQZPEfx0M3bfm0qLQoaunY9BMga2pZVRAc4KtvFj8Y5ne7vctmaiHAa
 4IUuI/Et/CuP7m2R/in/FKuPB4wJ+u+4b20tZd6RO8+iOB4V+3TAARqy+ZQkMq+Si2vWjq5y3qu
 87DvX9REbJe1TCGtEz/cC3agUKQ5pTVXWg2jqIP78eYcq8tz9UPtGDAnVyE73XgecBMLMl9Eatd
 PwlrWKoMqVuvOQBxplkJpSuBzDKvYgtGuix6tg4Ygm4NeruDdrv4GlvnxfEIG9Fs+POlRel8xhV
 YUO3oXcL1IOSx2RnofHyQc2IcwhEjEDBK79uMXJ7+P8l/yZzBp7g8ydCSdVKIa/HvnRnCTFSi0P
 68KwC00g94SpPNeOsYxNJn0KSAMcsS92K8rkXbW9liAI7kyY/zM06ihXJJ4J8BQEGyA5hs4vLAU
 SJ+4/PtbEBVi1K696jkHsCyeKk
X-Received: by 2002:a17:90b:4b85:b0:3ac:b6eb:e0de with SMTP id
 98e67ed59e1d1-3b41c7bc5d5mr22229577a91.4.1796021825948; 
 Sun, 29 Nov 2026 22:57:05 -0800 (PST)
X-Received: by 2002:a17:90b:4b85:b0:3ac:b6eb:e0de with SMTP id
 98e67ed59e1d1-3b41c7bc5d5mr22229554a91.4.1796021825441; 
 Sun, 29 Nov 2026 22:57:05 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com.
 [199.106.103.254]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5639e13f7sm8537270a91.12.2026.11.29.22.56.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 22:57:05 -0800 (PST)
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
Subject: [PATCH 3/9] drm/msm: unpin the fbdev buffer when the fbdev is
 destroyed
Date: Mon, 30 Nov 2026 14:55:06 +0800
Message-ID: <20261130-dpu_unbind_rebind_display-v1-3-c335387de1bb@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com>
References: <20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 4bShTERTwu9Tr3qsXAA7yZR-Xh1pSm6P
X-Authority-Analysis: v=2.4 cv=Uv/2pOwB c=1 sm=1 tr=0 ts=6b0d1e42 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Wrj8nZ1zA467CsOpTG8A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: 4bShTERTwu9Tr3qsXAA7yZR-Xh1pSm6P
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfX4iXKHhzBNxdx
 DeRhAxEgXSVgDw7iY/tXPpi1rE8HWvUPN8yCX6a5cSG0xIY9+5U/KP7SzPT1SD7QsjrFd21936x
 7MHwTSshpR+enwgljl+zmLALuE99STI0d5axy9VJRm4XW+HjVFoUZdkTXDxUxcEYMjc4Wbvgpsu
 O4K9Kl4XeGuejV5iiZrYAF1iw5ApArQmMZongwsFANMSe5GYZI7sLMwGid20SkjdxCUIQvxHJik
 eWhbih2RlYxwPp82+94OQeqk5z0KRKXgUVUiuTI7OF1ChIoaoHtQBh/KRGESioP9oHjjFs1xHPq
 IE1jFYzHIDq5H4hs+hrFG4I2tsjn/Ig3UDb9YQV7TJ/prgvRDzXj13d8afKKU5CcG9nztg8hPzV
 squu0K/BkCENjqxKOgvD17UeNzCMTnklfw9UTcq6YDRxENwzxj+i6ihoyk8aYCBMsX0njM2y3Nj
 bM2uFfXqBnjtENotZbw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfX3INnp3DGlEhi
 mCHxOwoocZ+CQrrhqcw2dtG8KJnCaVDbr5X9UQBHXmHK4jYorPRBQ34zNCp3EJry1gve99xjdtI
 p9BTvzdHnv+ogmbiHNXT8JDDduhNz1U=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300027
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

msm_fbdev_driver_fbdev_probe() pins the scanout buffer, but
msm_fbdev_fb_destroy() never unpins it, so every unbind frees a pinned
object:

  WARNING: drivers/gpu/drm/msm/msm_gem.c:173 at update_lru_locked+0x98/0xa8
   msm_gem_free_object+0x1d0/0x260
   drm_client_buffer_delete+0xdc/0x108
   msm_fbdev_fb_destroy+0x5c/0x80

Drop the pin before deleting the client buffer. For the KMS VM,
msm_gem_unpin_iova() only drops the object pin, so do that directly with
msm_gem_unpin_locked(), as msm_gem_put_vaddr() does for the vmap.

Fixes: 9fe041f6fdfe ("drm/msm: Add msm_gem_get_and_pin_iova()")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_fbdev.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/msm/msm_fbdev.c b/drivers/gpu/drm/msm/msm_fbdev.c
index f37cc3f97a21..e73792d6d5b1 100644
--- a/drivers/gpu/drm/msm/msm_fbdev.c
+++ b/drivers/gpu/drm/msm/msm_fbdev.c
@@ -48,6 +48,9 @@ static void msm_fbdev_fb_destroy(struct fb_info *info)
 	drm_fb_helper_fini(helper);
 
 	msm_gem_put_vaddr(bo);
+	msm_gem_lock(bo);
+	msm_gem_unpin_locked(bo);
+	msm_gem_unlock(bo);
 
 	drm_client_buffer_delete(helper->buffer);
 	drm_client_release(&helper->client);

-- 
2.43.0
