Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C81A606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 20:16:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FDflk0VM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OV10/ZGF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BD1B810FA3D;
	Mon, 14 Dec 2026 20:16:06 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 031DF10E1B5
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 20:15:54 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEK967R2282132
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 20:15:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=3n+zyAqylSAf2/snS62050sywRs10iSBJNQ
 k8oLHRg0=; b=FDflk0VMWTRTHO/4BJ04V8DtIiJt/CvTpEzupy1p39gwSWswDCw
 C2JJgmvryNyZ1ZlnzgZOAxizS6FTyKcA+neaCKE1dXR7nn80qYki+p+r2NotxsSR
 UCemqNoY5EQU3jpU8bdufw36JwYlQAoA5ZDVwDTURNx6x56Ux5YaAQ7w9XCbkNA5
 muThLzDp/MZPyKLZq1nN8G/k3XXCnOtLpcCUEpl8BbbbR0glZEeUbrQOwq7DuCjN
 FqbdpdCOSLnWraaw3qC3efdQa8UF60MOXtxI/iJXPdtuP5LcovahIgXjL0xhNvlF
 0KCzkx8Mtj5xkNcsgMVOM/ATDXVAmIfwwDw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8gt76q-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 20:15:54 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b890462b83so4012992a91.3
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 12:15:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797279354; x=1797884154;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=3n+zyAqylSAf2/snS62050sywRs10iSBJNQk8oLHRg0=;
 b=OV10/ZGFgl4slYMwr+dQYmDeDgS7PdvVjK/q8N9DCjp4QxtNKBCq6FVilUWBLcsZRv
 NQpGh9GdAZAMHCz/0+qzJ1nODrs28jd/XA8oLyjV5l0ek6di/SZ1yxnt5nZv5ooGokuA
 rbLcl/GB5tHhOErVAvqESP4FZ471MZ0QDqjbItmWQGy9PLxwuXmJtW3r3T/QSlucYQKO
 AI+L8oYfunP4N00vMR6+ONWeAGH6i6JpHZvWCi3qB8ah2Mik+U6wIXS+LJHG0dtzMpIE
 qU1edrnJO80nFI9/S66uL/EXt7NQ0X5IfC3M/gC39FbUIS/U5ml45eT/S7zr1XxzsAmT
 3oOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797279354; x=1797884154;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3n+zyAqylSAf2/snS62050sywRs10iSBJNQk8oLHRg0=;
 b=i2pRNeawiAJG++EtBTMkXVI7P+iwV53FyWTZXOJ4ZThghXfIF8bzVBQ6ovYQq2dKxa
 TLARCERRe+umk7rn5pUKqkTr935AZGDSvnGxK/2KMS6ShKCKKJOnDpt4oNzLJvXynIxO
 OOkFWxUkLrMgCR2d38nyWzuiklwh11tkElG/bASPIC9usCqccYhmy1UqnvyKVwbfcyXw
 OyoxSc5U8mcJmdiod5HTEAxTYV9Uqu8lkbVx6LspXUFyzvgqx8lfcnHBAaw4C+K6EwmT
 t3dXeHoQf6K4sZQmpnM5DFSyIKeJe1RPVs7M3KZnd5MT3UpkuHWHIvthWibVwbI/H8et
 SIBw==
X-Gm-Message-State: AB4q+uFn/x7ktZ+PebReynFYetYMv6ZmdFG5Bs/qXbmw7C7LcXsYhlLe
 tTq5US+tXx6UbHMo8FIiz4BfQhYpVSy1l8b/JAjkJkzxC7GV3VQCvfe1L65qYfQ7JWV25ZcDfmD
 tzbPQBbWP9PcFzHeiqQURdDuazGLQRrPTum1jVNyVtfB27j16taT+B5oEghqoOnJoJjHMJIDIGb
 6ovug=
X-Gm-Gg: AZFdTZdf6TzvimJug2Ujed/5q4PrgKjF6Kge3Ys/3pLrBhUWIgM7SOlH62TtCtYJasr
 LD06e3DCceYXAO880OyBuh6RRiKl17HqdFNlgCMsd9Uo00QrMQRsT90UewA3ypmOVQKAFaS6vcj
 5pAHkIjb1uPItQycE0pEIOMV1y/CCTxX7UUvj+Av0fhEWyfzH3MnUKRCnllt6Msh+MM1XmOKVXM
 /NnAmFFDF5WuE5kySjEtYVNvPYOgsoFJ8S5XYTZHRo0BtXvy0QVuW2VxMEY60w+Ms7jUgCiVc/e
 7xEKF1TdIS1YnsmMfMLgNa9jGWamouxO5GH0IGJDhz1++RdDFhdoatCRD5daXo6CApsNdXXj10i
 PSkXPyZ2ZlMpxptXh7cbMjkVQsL+d5JgTGDz1+nnoSe840+BFYJIgkL2NDrFTbKPNu2eqW+ePXP
 0Zk0IWWs3uRAtX33oeafMYxatNjUHWx1+SM1oLmu0W6Q+23zClqjGLcIOnTS5B
X-Received: by 2002:a17:90b:5583:b0:3a4:f8da:2478 with SMTP id
 98e67ed59e1d1-3b8ea002959mr5650562a91.29.1797279353775; 
 Mon, 14 Dec 2026 12:15:53 -0800 (PST)
X-Received: by 2002:a17:90b:5583:b0:3a4:f8da:2478 with SMTP id
 98e67ed59e1d1-3b8ea002959mr5650541a91.29.1797279353257; 
 Mon, 14 Dec 2026 12:15:53 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b92b5ed3f1sm1484627a91.9.2026.12.14.12.15.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 12:15:52 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>,
 linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK), 
 linux-kernel@vger.kernel.org (open list),
 linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK),
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Philipp Stanner <phasta@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 Thomas Zimmermann <tzimmermann@suse.de>
Subject: [PATCH v4 0/7] drm/gem: Add some cleanup
Date: Mon, 14 Dec 2026 12:15:35 -0800
Message-ID: <20261214201546.1569466-1-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfX2wbb0JxKIwrO
 6x6oqAD2xqDLu8/p4MNf36pflXX+hmzFmdAMwhCxZ2gL/mQkOnbAq9Iw3/HCBQH9xh2PAWX0KSB
 dqMqvCSoUKEpe9q9fvf6cL5OtJX8Tc05A9Ud8AFt4vWz3jJYJSY1Mkr7FbImRh7/dOTpLlBc3eS
 SAWc2wgN84BpS9LOL2uOpcB2yIwnCGHGQ1GBRovFiEvixihDpfaoKJWvHnFX325BTdsNsT/ADp4
 xfY+o8Snq+6ggXfxNaYOcg70eCmAMTjvQDnFfEudOi9g9T5XhPLJPAiwMJLC4weI5oRZB7gFWd7
 l0vurY4eDShohBXPi6wuzLq/YaNw9EvH4kFZ5wmFjem43TqYALHpTYA8zg5Dat5OdG97bR4Bl4n
 2jRf67kWnhVUMhTxEQnPbdkkYFsLw1L4V+j4bo/gTDlKZKb2RU3WLyLazr/KmHXC1pArVOMy6w6
 /nIIjrLghktlWGfcGeg==
X-Proofpoint-GUID: sRGwCPsYQrrS-G8NrixCCRh9oIKb0N5j
X-Proofpoint-ORIG-GUID: sRGwCPsYQrrS-G8NrixCCRh9oIKb0N5j
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b204e7a cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=pmFJFYhysnllom5_MlAA:9
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfX7a0vnQd1pojB
 xXFj8Q5YwtcrKoOMLxilJK3XTvmLAcLN8uT0Envu7QF25+V1q7fP2yiSzEqUw+dqF5GOZm/s/Ou
 IgW6kIiePle7Jq2Ms1O23uOCfNTVQ2I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140080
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
 drivers/gpu/drm/drm_gem.c    | 122 +++++++++----------------
 drivers/gpu/drm/drm_prime.c  | 168 ++++++++++++++---------------------
 include/drm/drm_gem.h        |   3 +
 include/linux/dma-buf.h      |   2 +
 5 files changed, 124 insertions(+), 202 deletions(-)

-- 
2.56.1

