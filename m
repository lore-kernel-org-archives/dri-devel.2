Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C7F2606A331
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 22:07:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y9lIdsLG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aZJkr3dD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E06D110EF4B;
	Wed, 16 Dec 2026 22:07:26 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 04D1110EF0E
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 22:07:15 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK6jnn3166650
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 22:07:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=KJpjkai2YDgaRSx+PHnIWY
 EbrY3OxA47FTmtBltTZzE=; b=Y9lIdsLG4yzh5FPwHxrm+YGMRASPs+4LSwBbNX
 rtE6OkTa4x31t1p67xvMUzhydcQuHdLxJLD2JPh/hs8QZpwDU/96X+X1OooSlutG
 oBJz2ziHWgfvOI22kYLqvmRXAIwfp6yoLdN9KE2GlVA//72QZ3BATegrYZBI44ZP
 nYoKV7hLnNgykA4iQZcxrwuo+xWEIM1BOw1ro2X8kRBX6BVpbGGqdSb69lISQ5tM
 RZ6zHP8A1esMG1NTYU4A0OLTZsQX9D58p3mqY3qXkRwwNLHid4TtTv52C8Fb6D1m
 TiJx9Un+4GEj08aM4LbeQz5ZNfyueivTLN8xaWql8jrmwvwg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn0kur-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 22:07:15 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b505a2bb1cso14759a91.2
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 14:07:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797458835; x=1798063635;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=KJpjkai2YDgaRSx+PHnIWYEbrY3OxA47FTmtBltTZzE=;
 b=aZJkr3dD9ASb/3CMy09GS1kupFDpAL1snEeTuFYaN1xJHseGRztUQL+Ifb4g9LdpPq
 i4mKipLtfiqoM5MZ3u+lETvV5gSIU20G6dj6UKY2/9OFp3Kv69+cUy9wYwQhV7F8I3g/
 dqcilqaScezt/R8GygjbuMG7BzVp9y8VDV/wXCX8FDVGYsYz0pjfwsWgb3e37AEwYAM0
 2toCY3G6OxhWED0PZJGM/gGJGMmfBRhU6m0iLv48ifEkVsJtMyQl5HypdFgMbA58hgS+
 ocKyXNisQQ1uj+0Q3ooJjWUMHuQC9EL6PvcqBqFqQ5lgL8LiVLuxNhqLEpgumG8pS/tj
 z3ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797458835; x=1798063635;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=KJpjkai2YDgaRSx+PHnIWYEbrY3OxA47FTmtBltTZzE=;
 b=Y6Nt/xBedAOnMFYTBlu3hEmsCF4Mar+4S1CKQQ6/WlsVE/gd4uitkYNjQUbvdpFiF+
 xoAZaOc877jITw1lsw0KxYVT4iWnul44EKWDVXJIDnQvnjY8UDnxyp4jNgoKyjT3NiXC
 Ku3mzjQ2qWbyg2K/HXRl/RkFLdTByyIWgBT0fQwYKbtY8wMxJl1lp8XSEkHTXNadk5B1
 6t2KLsoUj27INOmKnpN9U6k4WxCZcUMuRlsnYQxiF2nPT6asXk4hoOdXGnCW9sjW6Ljr
 81IYwItTTlQXjZhYuS8vAz+mfRgmU9C2L6rsV3Fy6uTgfkRrQFbXxGdcCIVhyq0zH8WF
 UdYA==
X-Gm-Message-State: AB4q+uGP6FGSV0dIWZP0PpqqNL624csQE5Zt12lo5rWIDarRssCPDvR0
 aP9qg5WqlE7b8RwF8veS66NKc61xic+iuiPRy6Db8oPu+LNOaGrfFwEIA1LC2Q7SnfbJlhZ429R
 oxEBepkqRU4V5LkXQ0FmXEU60y1c4vocJiPs9QgFpJk9cjkN1KtLtFXdXY9SZRe9Il9Sgehxf/a
 Zg8h4=
X-Gm-Gg: AZFdTZct68G6ImFkU9RZFkNCktBd60X90qsrUYZkpgtVg6CDdipj4AeHoxgvJ8MQQiP
 smKUCZ57RE+lGlMgHMhbp5zwnLemAaciFdOA9i2UQWP0ZNtt1Sssq4jeNBxY1PXVyEmrzesgaGn
 ob4k86BzUl717RhA3uimsenxm64TiSd6QVg6ZprKjqWyKqhD5vlvAxcIXO2Njx1o4OkDhKCmeIg
 MC/dessVeETqD9j0L86a146gk4DlQvV/XJ9EQxPt1JESpD4W0MNSbGraTH5+aiZ4cE2voumltlI
 8lOhgal5RUJuTsyipidW2wlf4yOrcWXHV8aSQfagwpoI80La75Kgc+6ioaFgkrU5P5U7DCeWWl+
 DFFYMgWsP5aXNYtVvQqcxh5WhLi4caf123OGrV1lsD4S8wNPkRlufdRM/h9Yzdvs3CupyKoE4Sg
 o5mrLTqjN2C9B2I8MHEL+6Tf4c6DE0SsMKkSGoYLlmp5A1xk5frFCcQFFyAaLhpMtwTj61mTDJ
X-Received: by 2002:a17:90b:3d8a:b0:3b4:1336:4f6c with SMTP id
 98e67ed59e1d1-3b9691fc89cmr169814a91.2.1797458834595; 
 Wed, 16 Dec 2026 14:07:14 -0800 (PST)
X-Received: by 2002:a17:90b:3d8a:b0:3b4:1336:4f6c with SMTP id
 98e67ed59e1d1-3b9691fc89cmr169796a91.2.1797458834074; 
 Wed, 16 Dec 2026 14:07:14 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef79703cd4sm6194212b3a.14.2026.12.16.14.07.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 14:07:13 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Daniel Almeida <daniel.almeida@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>, David Airlie <airlied@gmail.com>,
 linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK), 
 linux-kernel@vger.kernel.org (open list),
 linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK),
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Philipp Stanner <phasta@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 Thomas Zimmermann <tzimmermann@suse.de>
Subject: [PATCH v5 0/7] drm/gem: Add some cleanup
Date: Wed, 16 Dec 2026 14:06:50 -0800
Message-ID: <20261216220702.836602-1-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: vDnEH6OMvOjpBaIfbkMUx1Tms8LrBZj0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfXyfosCSTFzZFd
 xcWcvNfd2fka+TnpVZNAD3k1viCzykt/NAgyU7pLMmZ1yexjs7gDtDq1jngKcAPb86qbFU4+Fsa
 EcHJ1id+QileTvMm8Zbea3Pis612LRDaNEbzh+rAesg59K28ouOYdiK/c7vZ7v4ImG542rUrl9W
 +EoUXFIOhAX7M2MhuklVL5pqCE+XU5pd5Anq4jIqAfH1A23OwyiTCikkyyUW97UsLBbiBRW4TS5
 Vs0P917lCSXpL890AUl0NzoIHYDWqaKnbClwtsZ2RZHfJ/zsLot+i37CiGB0gj9ZaRyo8t8wjCU
 CGT9N1e3tZvwbGVXGgMjxvrLYEq6NrKmKPr2EZ6397zh2W5ufpCIqxya1G66xmohvDbDNXNsnGH
 OMcU3c5URaXGvX7G/fAJJ52Hci4+EqnnLso9NzFAYk/WfKYnekbXRiOVAbZE1Vb4QhBHLiHdz4+
 CNsf56n1F6JEGjoCELg==
X-Proofpoint-GUID: vDnEH6OMvOjpBaIfbkMUx1Tms8LrBZj0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfX8vSeFuXTC+C0
 8s8Quvdvlv8QHpzwQ7JQ5p6F0Icv3v8Ha6hKuE813T2CQS3HMjamf9z87bKG1iqJNkvy5cRKoYK
 LUpqAc/1v3FW+AQgZSPh6ABsRZHPqbc=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b230b93 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=pmFJFYhysnllom5_MlAA:9 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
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

 drivers/gpu/drm/drm_client.c |  31 +++----
 drivers/gpu/drm/drm_gem.c    | 122 +++++++++-----------------
 drivers/gpu/drm/drm_prime.c  | 160 +++++++++++++----------------------
 include/drm/drm_gem.h        |   3 +
 include/linux/dma-buf.h      |   2 +
 5 files changed, 116 insertions(+), 202 deletions(-)

-- 
2.56.1

