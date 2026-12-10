Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90C3B606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 23:42:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aIDypvbm;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ahtc7Lni
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E3BCE11303F;
	Thu, 10 Dec 2026 23:42:43 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 32154113041
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 23:42:33 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BAIDKSb1717254
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 23:42:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=dfWslckfjXWumV5JikC05I5pDOdOHpcfCQ7
 q393G+78=; b=aIDypvbmkQtby9QspKvgBkPRv2GpEnKyWAwgyx/8nj9/rKYO7rA
 tZic8gvKxaeTh1jYAheHMSyYOneqsvreXEmjwavEHSBZgnmDKKa+xbL4OahlWmRQ
 j3NxbSI5SPwtwBKEaNgc/sQMnYQZNtynwW3013iq41ZWYy47NLrTMswJtUDazPYT
 yj6le9FEgNHDH0b0TPNRE2rJWmOmp6zqIPBMsEvXgvJn0BVRBJ3cFiEMW0KiAflv
 +jb8eXVD2a8XqwkZt3v1ZT7kzisZV86taYYh6PCyKpqhab7g0KFp5jOBOwZega5C
 c9QZC28O63dzo8NbUjQZh1Qzrvg/HzOE31Q==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwcdarg7-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 23:42:32 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id
 d9443c01a7336-2f398eed127so3257625ad.1
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 15:42:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796946151; x=1797550951;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=dfWslckfjXWumV5JikC05I5pDOdOHpcfCQ7q393G+78=;
 b=Ahtc7Lni9h2cvJGVpTIDgtWjFxXZxQeJ9vnqL4Ux69pBR3HQmjMzHwpwLcVxz8Z6Pk
 VLlPjHWc2lkPqDSob5IFJqe44QKCRxkYaNxizt2Qkyc18vJKonxrhij9Q5HuyT4V8jKj
 90aSNfbJDBHnT6rlWw2ZPkt6nE+rgmGJ5s2vkgbobxpBPfP/Ha6+Zwu+H0COfnMXb87K
 ny1z+oPL35DDE48A36VQPsRjGvpmYAzSPwINbiOdkpf8ZRl7WK+Ev7v5GPE9KFRKV9Mo
 YSSBMzoaEXARmGwOebLFr6VzwpJk2wA5NCJb/FEjKB4rPJ25n4S9PcrJ83M7z9DtR9dG
 pzcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796946151; x=1797550951;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dfWslckfjXWumV5JikC05I5pDOdOHpcfCQ7q393G+78=;
 b=ORlbYZY/B/dI2Cc3BrTRCwkRe1B0X1VvDEK2NXVchoqvM4k+B9Lz9e3+Hw8Uw+b17x
 B6n4QjteDQUTSSdkKeJWQln2O+9PuVR6BJrjjqRi44y+EnUKNx915GO5E5rTCmcaoG60
 uCUFV0Tgar0NM8CRP0tFcInhS60+421xsjZxyoBxcLmG3FtQFuBxklKmcYWtLKrXFzum
 rsh0CegKBExIzcvc7U0HXgDiMvItfsZf+XWx27dI86DUXJ/IVa9cU+m36zntqSHTgv63
 Z4BUnZW1FskJydFuTrkOxnKTKynTVZuG12nKCEb5ftW+3WdbSxulBobqE3ANC9zinDFC
 sU6A==
X-Gm-Message-State: AB4q+uFIBQ4Kn37AFvr72sVwiGfjOlwSXmIocpugJLyb9mpGuHZIAcab
 4OCqIPHZ4I6KGcUWmuYO1UpQJupso3iQi5BTjgANWgtBtbILlWoZlELOSE8r1s6RvtNwRwBnJmZ
 LaCcI9mOxkamlX0S7GN0DINROyV5fDXkk4rMRutI/dO1KPTQ73nXRASKytQ5BzinwOaLQ2qzN3J
 wxfdE=
X-Gm-Gg: AZFdTZeXtIuloE5JrAHiA1y1Jmjon8j791dCQmsNCCgXLT2bu7cfhH+sJVuWsYl2zU3
 r4gaL1/ElfWAVAIqPAhqw44ARTgCvRmdanqLEb/LWwCO3nTNwiUylnyiVRxqQfns5Jf5R6Rm6pV
 8NNPiK1gAfWu28IJA/xGYqP5g37W+95TrLfjmwzH9PJ9h/X0145mgZKiGnnsfaKEygmockMtJ1p
 eBO8N/o0CIprrZhzuc1I3ytc+jP6fSegP3ieHsFubKqeE0u7Nzy3gdQACU666zF27XSa+J1gLVt
 XuNzuLP+LR09UIGSRNbCx/OwuL4LTkFUI0G9M0oHWkp9fJ6ihKl0L1al9GLz+IOqgVsobd8jG2E
 DO+GjiOSjYKEvInPtl0eVKdAzk9l7z7qgPg3hca7bcEsehi+rL3Lm+hzw8DkmjnnywDsJB9GekC
 6WXx2+Err5myGZ6/eWlLEw0SV76ScjKMaH9mSTDYqz/8sFEGNGCmxqcVpZs0Uc
X-Received: by 2002:a17:902:fd83:b0:2ea:33eb:7375 with SMTP id
 d9443c01a7336-2f47ba08ee5mr9093365ad.45.1796946150895; 
 Thu, 10 Dec 2026 15:42:30 -0800 (PST)
X-Received: by 2002:a17:902:fd83:b0:2ea:33eb:7375 with SMTP id
 d9443c01a7336-2f47ba08ee5mr9093145ad.45.1796946150458; 
 Thu, 10 Dec 2026 15:42:30 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f47d8d0511sm3130245ad.5.2026.12.10.15.42.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 15:42:29 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, David Airlie <airlied@gmail.com>,
 linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK), 
 linux-kernel@vger.kernel.org (open list),
 linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK),
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Philipp Stanner <phasta@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 Thomas Zimmermann <tzimmermann@suse.de>
Subject: [PATCH v3 0/7] drm/gem: Add some cleanup
Date: Thu, 10 Dec 2026 15:42:07 -0800
Message-ID: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: oJorxuKq_5czzMJJGNw-q5xQ3jMyfzHe
X-Authority-Analysis: v=2.4 cv=EvpHPicA c=1 sm=1 tr=0 ts=6b1b38e8 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=pmFJFYhysnllom5_MlAA:9
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfX4KfaWRAf9pc3
 aMk0mHOMUfRxmS6szVD+zttvRDHsZf5Ec+u5dBxxA+xKDw48aVzVfz9GLpSxyXHxvrELNcmMhBR
 jJ0gtTir+dAVkLtt+G+Bvokcp69AOpY=
X-Proofpoint-ORIG-GUID: oJorxuKq_5czzMJJGNw-q5xQ3jMyfzHe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfX0hOXhVLNqRtn
 jdYb8zd2B22a1KqeXZW59rVizBBoDzfCAe98OxG9H2BPVb9rggkSuhPukQWnVXsmoivh4avemKx
 Usl/umNRPWiQVmWWoBGsiKDS/d9l3FSa22xpLRGStiMf+uVxTHUV0oMdLxw2sknkvrPy1rXia1D
 0PaG3WnpJQOnqULAbBy+wG/+PC5KZyXlG0+aeCNsFOcmzScXfXZKlK3w5Mv8/X5Y+7nY3KIzv6M
 8xEQd3HyhexwUR4BVZllEjxulILrs4+cjKHxJMbOUKjo76Q4iVbXiXdeoNbVerWuKhnHIlF0X1Y
 7Qhz+YUc5GsMo4TMDzS7rA1KCcXxqwjKbuO0bIA0fPXfD+dEqSGPaA4EcMWLIWAfdGdSVRQ8p2o
 H+GFGcl1vpl1E/uwFjnJov94fD3hXMe15V/z02T8a7ovWmX0SRoY36QZCmTAk1SdlKV49nzANAW
 HUB7MGRoCHvGTtheoOg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501 phishscore=0
 impostorscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100094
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I've converted some parts of core GEM related bits to use the cleanup
helpers.  I also added __free(dma_buf) which was useful in some of
the prime code.

Rob Clark (7):
  drm/gem: Add some cleanup
  dma-buf: Add some cleanup
  drm/gem: Use cleanup helpers
  drm/client: Use cleanup helpers
  drm/prime: drm_gem_prime_mmap() cleanup
  drm/prime: drm_gem_prime_handle_to_dmabuf() cleanup
  drm/prime: drm_gem_prime_fd_to_handle() cleanup

 drivers/gpu/drm/drm_client.c |  20 +++----
 drivers/gpu/drm/drm_gem.c    | 102 ++++++++++++-----------------------
 drivers/gpu/drm/drm_prime.c  |  62 ++++++++-------------
 include/drm/drm_gem.h        |   4 ++
 include/linux/dma-buf.h      |   2 +
 5 files changed, 67 insertions(+), 123 deletions(-)

-- 
2.56.1

