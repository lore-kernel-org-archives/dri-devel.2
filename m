Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8295D606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 06:57:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FZ/ry2Cb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bix6gx+w
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E171410E872;
	Mon, 30 Nov 2026 06:57:41 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2DED310E71B
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 06:57:21 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AU5GccN008370
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 06:57:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 57yVAiffvp3dtdkewICPOdCaVOs4HS+b2c57GAXOKtQ=; b=FZ/ry2CbHrXgFexG
 kVu2Z7iBEShxTdKa2aAakTQdz2EoBjmUO2YALjq6KSpRMfG2ALYrjPQDBE0QhrQe
 hxGz28q6U9dCJcoea9M7z6Y0d93Pj6LqqoIyMiiYeLnnYT0DsEzvDrMF/MKkBg0w
 pd751lwqQk3jqP9Vwztuc7WeecNRyLefvAk8TJOhXvDDBpKLLUT+sf0Zu55v7EsJ
 hSqDXORESsByuI+EEZ/DQ5zM/4WgGVgQr+Hb56BBbo9lF6lXPimG/rQrL/INj3cO
 TFVOCBcuFiVwH4us/9uX7YH6/+18ukeRPcOiU437igQN2HgCke1Vq+38bbooYBlH
 hWiD2A==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r4jcxat-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 06:57:20 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b58410c467so604773a91.1
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 22:57:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796021840; x=1796626640;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=57yVAiffvp3dtdkewICPOdCaVOs4HS+b2c57GAXOKtQ=;
 b=Bix6gx+wuNZTOoBNjzF1wCAgGcvAi8ZeRDrsY3vCwpVVOsh9FMBlLdB04HNBbVIvPS
 5glQ5s2cmQ/yYVomhWN3T0jFMWHsHPNXdOVYUxLIetLtaIcHQKZNkclfrp3rxVHBQq/q
 8TpS8A/bTURAYdveRF0ByVo1Azu4z/s7/KPqJD0QpYcwHnQ1Ztq8v7fdYp2m9Z5nYpBo
 ftgFsZY+GsTL8fmOaDjhx7J/yEYN+T7cc2ylgV0ybyjHDfFd6Xa4lQnj1ExxT+LTwNG4
 f0TqSV+KdEfOWARc0HP5tp/Aj0P3/pn1xsPzzeWS9VM1iaB5qFMQ2gayxLboSOkv/5S6
 ezPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796021840; x=1796626640;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=57yVAiffvp3dtdkewICPOdCaVOs4HS+b2c57GAXOKtQ=;
 b=sdgAY6lm+Jc2aymBcY+VuBR91T6Mc/HRa2NLdSfGE0iD17LhjcnadLjJ45yjOftZiC
 pKrIOUqBn95M3P5zlJzxUJQ/PDr4JM90LbNufLrpS61BzhPq3q+1dP/afi6ge9bX3nJ8
 AFz4Gk8Zm2p6sMu20grTEs3VK33AQPThJdUKr7cYkok9NeZPKRNpmDcJkPePlmVwByHX
 M6oIsjbYsDKlrRX/q1GffjJMEPJGf2NIuPTrX9hgqTJpvV6emAqFh6wjljaDX3VJ4NlQ
 qq1aM6vKxJTnCfXNgij6VZ6oi9znbzFyalldkWe002aR2Dq//9pD0AybBWo0i1kZ5O0u
 KXxg==
X-Forwarded-Encrypted: i=1;
 AL+hErEb/8LUQPdoz4/945FNSIYDWoZbhX8a8lnxZlNJgNkvSuPwS3mZ3Hvcg+hTg5Y5BOjzAycwU9eTwzI=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/QTcgfwIO/QwZJIdWgAVU0s3BaS5EpQq8FJ9Up5aUWE1aOC93A
 sRPMtJm/36vhehV2BPp0sFbJGiaCZ/DG5IvHNq3vY8lJMeG6n8cU0KvNH8blhoePCLgAN3IPi7j
 eOXRTOHyGV9NlFwP1cWVGAQ4Uc74E+/och0H3oXjxWfv+dw1rqPMx/Vqe8WAs8w7aDayIjsI=
X-Gm-Gg: AZFdTZfIf+QbJN5td6nU3krTdqQ+DPBTGw4I6/RiSh5NAwMtyF4XvSgPvS472NCsdBW
 pNetUsjkFutgHTCT7mDJMpIWPHaBqO6q9HNtUMF6zKFB6mxMoTeTNwv3dXf+3nLSoaFterYwsN1
 ypixh5tqeC5doY3gchWa3Vj7cCA7ld4MsOPvXK8EnlGOtnMsSLPvwuZ0ooeAVNwrkh0G2SmK0Yg
 UP9Tt3JieX2dqJgAeDxnOjFY3ePDXHP7tHMhNzrR+aNiqHHMnBTU+SxHfPn3qpO8iwikCbcHZlZ
 LymTnEWRY4lVPiLIJhH+eIeF9rVnWOSCk3HvxkdrSA49ijPYTF7e01qjn18yWaJThEb/CPA71LE
 4rVdu3Wsr8iYNnDIz+7Y4VGFiuEZ+YiuEYO56go/Gc0NBzc5t22BERMg+67zZPWTpZE4vM2DXGU
 j5tejduXqzXNfGJ8Bz13Goc39x
X-Received: by 2002:a17:90b:2e8c:b0:3b3:b373:6a6a with SMTP id
 98e67ed59e1d1-3b41c9e45c3mr33283877a91.28.1796021839856; 
 Sun, 29 Nov 2026 22:57:19 -0800 (PST)
X-Received: by 2002:a17:90b:2e8c:b0:3b3:b373:6a6a with SMTP id
 98e67ed59e1d1-3b41c9e45c3mr33283848a91.28.1796021839355; 
 Sun, 29 Nov 2026 22:57:19 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com.
 [199.106.103.254]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5639e13f7sm8537270a91.12.2026.11.29.22.57.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 22:57:19 -0800 (PST)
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
Subject: [PATCH 5/9] drm/msm/a6xx: drop the shadow BO vmap on destroy
Date: Mon, 30 Nov 2026 14:55:08 +0800
Message-ID: <20261130-dpu_unbind_rebind_display-v1-5-c335387de1bb@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com>
References: <20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: XT0UKKuWlOFOVu1_QpPrGoqs8LTQK3hD
X-Proofpoint-GUID: XT0UKKuWlOFOVu1_QpPrGoqs8LTQK3hD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfX/2jRlglgXpMi
 eQ72H72IRritd1FuAepNFLRd2llHvDnqwuINOgEnoDysZxBJW8WXbVrAOktj1SzUMK+44N2neAB
 QH403vFf8okSAo637XlFdE6C6qyWmXCc8Yjy6oQcpFAUHniU/tMSw8VytPB+YNHo3D5DbFaKisn
 /Itv5TxoXWxeR59DYApl48BRkLn5V3aoIirTIsnzQuHBtaoVa+x9P0vadUfst93tqBtUHe7K73n
 x5lR7A93UfGz8Ung5Ceo+pq06I0/hQzlNNKqvOXHK/CpXnwDT8bVYIXdceakaCPLbJhEb7H9YdH
 mhD2NE6yOP7LUICVFhy5dRDNo3TfGWWHj3jplklhjO/N3NGDpRg230fczVjVJZaYoZYgipyNDw9
 BbryeYPtPP8T6Q3ZK+aVl0HTA8aSoALu/ovXMzLlYZYju6D3+aKJdV0Cy3GRLWWIP+ZIJdZ4yAu
 ypGmA4pjYdJMhdDvpeg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfX+vo9I5HgWeTU
 0GCGlOxDkR3EmnzGtQS9BSGc8FnSiiIsXxwKDEU5q1wtGIhZN71Bhw9F9l9alS5A3NTHqsByymy
 5oDOZLcEmtAZCZA7z140tK6UUSMdQgY=
X-Authority-Analysis: v=2.4 cv=Mdr5KJ/f c=1 sm=1 tr=0 ts=6b0d1e50 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=hFL02E7ToaoBrDivq9gA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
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

The RPTR shadow BO is allocated with msm_gem_kernel_new(), which keeps
it vmapped, but a6xx_destroy() only unpins its iova before dropping the
last reference. Unlike sqe_bo and aqe_bo, whose vmap is dropped right
after the firmware is copied in, it is freed still vmapped:

  WARNING: drivers/gpu/drm/msm/msm_gem.c:912 at msm_gem_vunmap+0x78/0x88
  WARNING: drivers/gpu/drm/msm/msm_gem.c:173 at update_lru_locked+0x98/0xa8

Release it with msm_gem_kernel_put(), the counterpart of
msm_gem_kernel_new().

Fixes: d3a569fccfa0 ("drm/msm: a6xx: Use WHERE_AM_I for eligible targets")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index 57fede45e044..da1202474dee 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -2325,10 +2325,7 @@ static void a6xx_destroy(struct msm_gpu *gpu)
 		drm_gem_object_put(a6xx_gpu->aqe_bo);
 	}
 
-	if (a6xx_gpu->shadow_bo) {
-		msm_gem_unpin_iova(a6xx_gpu->shadow_bo, gpu->vm);
-		drm_gem_object_put(a6xx_gpu->shadow_bo);
-	}
+	msm_gem_kernel_put(a6xx_gpu->shadow_bo, gpu->vm);
 
 	a6xx_llc_slices_destroy(a6xx_gpu);
 

-- 
2.43.0
