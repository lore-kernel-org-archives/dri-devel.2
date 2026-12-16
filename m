Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE844606A329
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 22:07:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jJeElU2I;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VOzQwq1H
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 59B0710EF35;
	Wed, 16 Dec 2026 22:07:33 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 292D710EF32
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 22:07:19 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK6dAq854867
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 22:07:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 pGrRgdwJMzqCicdVwdS2QRiwR+pp1VTtfpjBPFvw+2k=; b=jJeElU2IJm8ZGOwE
 vDQjmcDhtLCkhj3eCKDUO3pVwmd77Qavk/81tJz+boHWAFtdmQXXrLT5p/kE4Sx2
 g5trU75xoS71GyDHVECxbQQ9/n/QX99KXNqFC29nTtX01U6wEOPaNa200cdCWVK9
 zlKlYin1VnKRhPUp1egv4zqVEJ3U4sLNfDwqqwgrqJI9Lu4UFbIYNTKi7gTf6Fpq
 T1quBC3H/eYEqByIbXzI+SnWGVCJJ3fERmH5SPy0/sZ6mt6F8FoK2iCGZYwpdYbc
 h6TUMpNZVV7ZRNLu/VTOqLz4JxgK4YAUGH7XvM58hoo5b6tdS/3b+yfxNX860ALR
 0UEfWQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxh7sd-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 22:07:18 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b40b011aa4so49982a91.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 14:07:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797458838; x=1798063638;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=pGrRgdwJMzqCicdVwdS2QRiwR+pp1VTtfpjBPFvw+2k=;
 b=VOzQwq1HfnWQyySQX3SqGCoaRrexeKF2vEHJ9ZzOtZRR7PTHD3535Pl5Mr4zGD1IOD
 psWl9fpsFoiwQuFihubYtfT6a0SRdYwu8T61gjKXAa3M84XUF1MJCmYF/8uqU5conQ0/
 K3Uy5/ajWTCC5wMWp4LRMUw6LBC3YErVqGhyw5T24vfoEzCBAI7PGnIVyKE0lAGuJVOc
 xKuezC18EDfkOSQmRN7/Jd5VxUELLZYLiAbwAAJNLDqjE9FyklRvjzYkZoVtfOO1HPgA
 q9Aoi34ILlAivZNvebJBrZMhNjNC/syt1xs41KtKoHaNj29ExXSvMtui2MptJazNc9kW
 ylJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797458838; x=1798063638;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=pGrRgdwJMzqCicdVwdS2QRiwR+pp1VTtfpjBPFvw+2k=;
 b=eqtTpuPi7IUULD8QBduvt+T4MVxGzv7wV0EiVwCmNeKY+Mg2ajkBvlQ36M8wdFnPHj
 mUsxe720DqCHcDqfTIXufyGIuxUnWhuUmcArVW2k4+oFX+n5kjYN992OBBP14HQro2jH
 eNwNY2atRdzcmLYFNJzAXaMSXZAs6rMcawVwh0xMkiofM+8f5JWvQvi6CVK1s7wMH1XK
 15V0zaweV0FURMBy4wFFHGOoF3nlKkIvXsQ+NdUdLifptat2MdDEDGA8HmPg7XtfNvko
 zjVcdhKCLODogg6fjbH9/k3xOPk2c5HEcmC2eH7NwAd+urV2/8+zxa8wlLgaGgj8B0ZF
 Jkpg==
X-Gm-Message-State: AB4q+uGPh7NcAnPV6JrvCrq9CllG8PQ8lEV7nNE8uauzVIFtTRdyp4Hq
 A7K9izZ+PHafiw/RcK7PzJ0Mj1vRLauVPPlNQm8pU21H7WbIimDPRTa+61AXmyh4mWJrIW6Ra1G
 uRE6RUpHQpdejEa+Cxm6VLsBg3tWPjKtUljcMZfoot4x4BAPqS877CSLZRYIwi1pdvuZfTH7xDh
 fePxA=
X-Gm-Gg: AZFdTZd2L+og6WUJvAAEDLnj1dJJe1lRukD/2QRWWr8f7Rl0i2NJgdnCN4iApBzIkUk
 bQUowZXhDpR20HbhRr+j+4c7RaQwuIKiCuA0QHARr9CxS4A91hLx/nUAntTXLoRIMaw7JMZhzXH
 zGbD+T1+Q5R0yV/9m5SqtFve38sq5OeMp7PDMKjULtI562a97bC0csfPEr1+cmvTTZ1fbxW8dYf
 Y8GEG3ejN+KzEQqdPcnYtlq5XzsRKEJf5d4PdLsslUqYZr/jFfGSCPY89tTJxhn+xf/DBg4mCYt
 1787RqUjmUlRwv26v24cJnRF3boAsUYL+NaeZDH7U4UOUTzPfLZlnN4smMb2VY4xxJCQ758WEaI
 qS5D63A8ckCrkZBwAv31VwFI891fwU6kovSXbAvNcJQLwWjs8MRFoUXFyTTdmDtWD5cw5SPx0Ej
 u3ZxJDuolotrNNFSDKz3vkEBP3a72AOrEke2/N5Bt81hHxi6mJEo1Xt6wG+5Zw36uZYwQUHp8=
X-Received: by 2002:a17:90b:41:b0:3ac:450b:164c with SMTP id
 98e67ed59e1d1-3b94c9d32c0mr3052122a91.47.1797458838032; 
 Wed, 16 Dec 2026 14:07:18 -0800 (PST)
X-Received: by 2002:a17:90b:41:b0:3ac:450b:164c with SMTP id
 98e67ed59e1d1-3b94c9d32c0mr3052111a91.47.1797458837579; 
 Wed, 16 Dec 2026 14:07:17 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9457f67cdsm4163619a91.0.2026.12.16.14.07.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 14:07:17 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Daniel Almeida <daniel.almeida@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 Philipp Stanner <phasta@kernel.org>,
 linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK),
 linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK), 
 linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v5 2/7] dma-buf: Add some cleanup
Date: Wed, 16 Dec 2026 14:06:52 -0800
Message-ID: <20261216220702.836602-3-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216220702.836602-1-robin.clark@oss.qualcomm.com>
References: <20261216220702.836602-1-robin.clark@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: uq0fFDGISrFZHm9yaHSrJ58qRyiSsRib
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfX1UoG+ChPm/JR
 4oqG+Qk2kwHiFwwkvG/0o3jB0nmZBazJQKe7wN5vp+v5GdApQL2OgHWzO0g28tw+D0+OTPgBMR7
 u+n46pqVs4cvofvI3yUnc9kZmIOkpfU=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b230b96 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=zd2uoN0lAAAA:8 a=VOolQKjqcHa52rGnd3QA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfX0PUvSctjiHNK
 wOV7Rha5lSsjtyvu9LR0XxN/XkLr54dFWpG5UotVJQuJjzKpTD5Wt/ktYN7Ye4JGPE21IAME2oD
 4/Wwuqo9q2aSdVdYmMbjUQw50jcl6+jw74pV2tHmEzL0h3g4tKx7EnWQxOdFPR6LgLLKf1J9apk
 bMAdDe/WeG0Z2Zv+CqMhY4oGLRJqkEAnWP17UDKaJP68RHiHIB0sWXDnRgX6tg3iKqNoUfBRNjc
 u1nSBLF5bgAocXDKFigRadsc2hotNyzhbw5sttP47yla5e7I3cWy+nCTxXaa59n5afgNSmXzsFM
 31fE07gSFp73eXyvhtT2zRUB+LzX48nb25uJOg/Bui7Z22Pqs+5xzlydkaCqylGoov2+8tW50gy
 qLXiluoDIc6ehMoGZS8ohoYbA/uY/V1+iDIuV/PKjdNZ7Fp0TDvpmyzxZ4Ra1tNWnZ7BMxOTqKl
 uSibu5ugwkwtVK9e6Jg==
X-Proofpoint-ORIG-GUID: uq0fFDGISrFZHm9yaHSrJ58qRyiSsRib
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160088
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

So we can use __free(dma_buf) for automatically dropping a dmabuf
reference when it goes out of scope.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
Reviewed-by: Christian König <christian.koenig@amd.com>
---
 include/linux/dma-buf.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/include/linux/dma-buf.h b/include/linux/dma-buf.h
index d15b2b31d3c9..16c026524578 100644
--- a/include/linux/dma-buf.h
+++ b/include/linux/dma-buf.h
@@ -571,6 +571,8 @@ void dma_buf_fd_install(struct dma_buf *dmabuf, int fd);
 struct dma_buf *dma_buf_get(int fd);
 void dma_buf_put(struct dma_buf *dmabuf);
 
+DEFINE_FREE(dma_buf, struct dma_buf *, if (!IS_ERR_OR_NULL(_T)) dma_buf_put(_T))
+
 struct sg_table *dma_buf_map_attachment(struct dma_buf_attachment *,
 					enum dma_data_direction);
 void dma_buf_unmap_attachment(struct dma_buf_attachment *, struct sg_table *,
-- 
2.56.1

