Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5FCD606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 22:38:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nWyC3cAU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d93oVigG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3C589112378;
	Tue, 15 Dec 2026 22:38:03 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CA25810EDDD
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 22:37:51 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFLGhem1982919
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 22:37:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=UwaIIvV8gpWFktElJ8JYbJuD4SnEchkTEym
 xUA1N1Os=; b=nWyC3cAUqB7Fi4/7xYz/SL871jSckt8MOIgkN3WkOfZ4DtPV8CT
 EEpvEebo78TCOCcYv6eyawteXLGJ9uiFYvYZM5ZJ7kxnN/o/cfdXTZSyLpNJuhW3
 EuPe1/sYiwQ0GAWpILnAqQm/5vD+ZhAQBH1VwNAKHn4cLtuh6M2Jt3DRTJm3gUHz
 FF5LTt1eyFcAUhxsM2YqetUEpGsDo0irn/Jd5wJaNQnaeNaXEqIewpxG74alzi/E
 y79TSUAVbm34HMb1Ti6ru5+h4FaMfcGMsc3fZwTSWh0XXjNBnyFC/D3YavLc78GK
 con1YiVqFLiHKJMJmsR6UeJMmDT+O2GITgQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com
 [209.85.214.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0c63e-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 22:37:51 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id
 d9443c01a7336-2f0651873abso16178625ad.2
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 14:37:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797374270; x=1797979070;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=UwaIIvV8gpWFktElJ8JYbJuD4SnEchkTEymxUA1N1Os=;
 b=d93oVigGWRs6VAX6xUMDoJmt9MiEFiQfmTjYTCFY4OUD3l+vxpdOqQgRnAPKSmPFW3
 hAbpkHXoYz7/iuZj0oFRfcFcQvtCbFLwXceZqrpX7wXmVxQ0tdxBbTr/ZGSWjyPFfk9/
 Xz67ACe2Nz91H5Jx4Ogtoiepekfj8I6LNApEmb79SFUiNUBOagO6VmXo8C/BgjUNpVDq
 fg0VI+qIR0/szcdmyS5hTfPX0Vv65598Vpx0M2edUvzsqxaPYiD1D7RmWMiMdXo+w8om
 VyMf3ZqfUrwSdDuyoAt8ZqbKeoGkAmw1y1HFyEcZP5UrdXE80XyKyhPeg/AVVdbNJgGq
 YIQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797374270; x=1797979070;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UwaIIvV8gpWFktElJ8JYbJuD4SnEchkTEymxUA1N1Os=;
 b=U3wsSedSxIpILsQuCi2JYktfFMj9aTyuRRZEpTxbQ2Nqpt75zp+Ko0Lr3YUPNxOvVz
 7g/un7VF9LKMh34QJrs/RLkfXrzgl9eYKf4VqYUqAH5V/Nh3Dn9qC9DD1tUztBzDvLqs
 EAqL9Hj1OnRr5GfaKEgwsxIqjghfLIp26KaAnvHFAxS32h0489RuLF5w9Lxn3b930++6
 hSZYj3X0ZYpw2vn86CiLdAyE5E94G+Mz+7PwgrmRzJcCO70ucX3/qCavGhwu0gdIM7vO
 EB4RcYHnlFiMyr2BmRDAmeGqMIIO5iLCYix/El+GHVPBO0384tRN1l8ndVLO/e6PkmCC
 JxAg==
X-Gm-Message-State: AB4q+uHWu72eIS2mdleabvDSTZlO9ZxWf1ZLM9AxZB8L6EG+WeLZD/9y
 xC5KD7eaFamgpby1SyYSVJc6mdDjQpLouSDKywTpwP3zG1f+Ym/o/EIicjATTp3yzuLPDgnP+51
 ddY1B8r1sFrU4lDayPvN22uJJa7acCq+KjmXmXhIRbDUI3/K7ZRIaEfO6URhNgPud4NLilrFco+
 KQVsA=
X-Gm-Gg: AZFdTZeGlcPuDxmrdfl3sv3FMPt9S+QMgMP+chNMA67iGUNJqQbiG/sU2fcsF6Fow8h
 nXwqx67sfoUS2Vf++arzZisRjZ2olVCYjE/MhWr3Cm6Hws3QX4e0fvPfCNu/VxwTd5pvJx3pMVU
 k21q4WxEL1k/OAoqBznuBpAOZTeWxh7D1PtTCpv9E6UrcxSAv5Xj/Igr5uQ41GfO0lsymUrOr97
 HhmC5amGYxZdkfqUNmkKFkgOeeKWPJVramFh5e1AM3X6PGBsq3o2jR7m5Ml1J4QX0PbGeLmtOA7
 yngd/xADZWOpPdyx7Ct8DRKjK0JDHxCxvbsmHv90yFHisCKpFxZLVQ8iB1xpufzu7Cs+swjWVUP
 9mYs5O/eCqzXexCcJUufsZHzMuAtv/Lr56k5ZBOw7g1NupYxVTberQeD667k8hsbBgpwo4L3lSO
 79NukD4Xmbkc6JrYvSQP0/TkJQn6yQ7iFLGIXU9MJ7VGVLJ4UlvPqFSruSIYy3
X-Received: by 2002:a17:903:3204:b0:2df:a4d8:57ad with SMTP id
 d9443c01a7336-2f51f2f85dbmr5615655ad.72.1797374270529; 
 Tue, 15 Dec 2026 14:37:50 -0800 (PST)
X-Received: by 2002:a17:903:3204:b0:2df:a4d8:57ad with SMTP id
 d9443c01a7336-2f51f2f85dbmr5615465ad.72.1797374269984; 
 Tue, 15 Dec 2026 14:37:49 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f5095e4b3asm28605295ad.8.2026.12.15.14.37.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 14:37:49 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
 Jiwoo Kim <arpe1618@gmail.com>, Connor Abbott <cwabbott0@gmail.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Dmitry Baryshkov <lumag@kernel.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK), 
 linux-kernel@vger.kernel.org (open list),
 linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK),
 Marijn Suijten <marijn.suijten@somainline.org>,
 Philipp Stanner <phasta@kernel.org>, Sean Paul <sean@poorly.run>,
 Simona Vetter <simona@ffwll.ch>, Sumit Semwal <sumit.semwal@linaro.org>
Subject: [PATCH 0/7] drm/msm/gem: Various VM_BIND fixes
Date: Tue, 15 Dec 2026 14:37:31 -0800
Message-ID: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfX+RaVOgxFTQGR
 F7NJG/pZ6T/WLSujQjjvqgYHYCDA7Pu26RztMbTpIm5ySvXp2SBXTJ7Om98oe63a2E9x/eZgUTL
 PlZn3v/ziJQP5A6l4qLgKDgWEDWYyZRIp9b8N0OjhC88Lo45bWaM6fUx4XcN+t1RpSkkv3RfopR
 dsMSVRt0XJeapuBbttLkdAUUyVLlQY0EiGqimdy34AlYvZ7ZAse5ME7oCUV7KSwR5RgznQQNw3Q
 JpjQ8SAdCfPINcIeYAxCcyT2CwmM+qQOy1jJ6ldPHpuqooMHBKZuTlgm/WOLB2IWDr1nJN3ar7N
 TJ8ze707xa3x33laXPLPVDFGxfRr8RSc0+71pzZ1pw2Hn+2NGavlNSUn1nz9spFQGTjI/SGSBDt
 kHsIVIf5q8qog0cP7bRlVPjVRn15dOWe4Bod5jWmfNG8Y5KUIol/7wf/TN0ZxD3uKIUOi3ObMHr
 TGPPgeiV0UtjhoabJrg==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b21c13f cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=I43Fi3qS6dOzkz3fjb4A:9
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfX0D18M/rI8IHu
 gH1IBp//3xINVt349Mw0wvKOhrYd6F0xYRToFndEB2o9sRRSYjahOraa0ytb/D4kZyMeWqvRYH9
 fIFNHatxEvK2tsxOXG9xPesF7WmtYkE=
X-Proofpoint-ORIG-GUID: 6joHiZr_qSQDEkGWCbcZ7c9Yp7Q8tjYA
X-Proofpoint-GUID: 6joHiZr_qSQDEkGWCbcZ7c9Yp7Q8tjYA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150090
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

The first two patches are small additions to dma_fence/sync_file used
later in the series.

Jiwoo Kim (1):
  drm/msm/gem: Reject VM_BIND of _NO_SHARE objects of other VMs

Rob Clark (6):
  dma-buf/dma-fence: Add cleanup helper
  dma-buf/sync-file: Allow split allocation/initialization
  drm/msm/gem: Split sync_file alloc/init
  drm/msm/gem: Fix leaked obj in error path cleanup
  drm/msm/gem: Move unusable status under the VM's lock
  drm/msm/gem: Add VMA map_fence

 drivers/dma-buf/sync_file.c       |  30 +++++-
 drivers/gpu/drm/msm/msm_gem.h     |  46 +++++++--
 drivers/gpu/drm/msm/msm_gem_vma.c | 154 ++++++++++++++++++++++++------
 include/linux/dma-fence.h         |   2 +
 include/linux/sync_file.h         |   2 +
 5 files changed, 195 insertions(+), 39 deletions(-)

-- 
2.56.1

