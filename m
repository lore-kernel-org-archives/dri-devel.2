Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CA27606A321
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 23:19:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R30qHhVk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VoDDql6I
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A154A10EF5C;
	Wed, 16 Dec 2026 23:19:32 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B18E110EA84
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 23:19:16 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK6jAY1411209
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 23:19:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=rlUcDrmQMyG
 zh6R3xI/cO7zNfdA02Sj8pp2+6rZMNmc=; b=R30qHhVkRlpSjr9NoYx+6XEbY0o
 YMKbt4R/5V/UONt6xSo8dc7LemYp2Qhoa+pWP5gaGkhGnhHVp2+omJxhz/UUf05n
 Kqo1sIvpVpgW545g3gs5jHcoZgH806b/5JfNpELy6qDu9pHoB62D8lBt6l9ZYd6R
 NlTEwJQZzaByiyevwI2VOP+PGtse51aw98IsUCqaHEdyuSkiQG4rBQdK23atrizO
 xOseF/gfJwJugnwRb+Ap7nd20k4NyxsboD1rX+RB/eBrEppInCx5ffrzjmWAeKKZ
 rHhlhNXI7ywvggXvoKsD1jgFpcFIK07dLGVQdLJYqExuK+p6iQemsDU5RAw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0kaf4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 23:19:15 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b60de2726bso88009a91.3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 15:19:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797463154; x=1798067954;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rlUcDrmQMyGzh6R3xI/cO7zNfdA02Sj8pp2+6rZMNmc=;
 b=VoDDql6I+E6lmyBqD6sHrRIeG3y1eTaAf20rUdA78nwa14YKCL/gzxecHw5oM9N5jD
 AsdbZRNfcvL7URbZQwH+IU1eW6XEiR74wRXmqJNDlkIUToWR1NTRrGmPLBMPCiOTR0yR
 tLaQoaVmuPJz14/Ctjz12FODIOnufQxKalRro0jLlIUDOSNCiHL8hlXVKJrQKFxw9h2s
 HDHP/k2ApqXQBgamWknFy8NF0h8ES9Cxfnl8/puMovZP1M4GBFT9pF64y8hgsdb70w93
 9YxUWKxSr2+qiAXq7XifpP0XGLwfQrbL4WuBYUO4l0qlW73lsMLO6hgbOLGaJAMAflxU
 o81g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797463154; x=1798067954;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=rlUcDrmQMyGzh6R3xI/cO7zNfdA02Sj8pp2+6rZMNmc=;
 b=H6CeoX8cMO1XDtTUdKTs9s3wZRygFmF/rUEhzLuXfgcmzppfZ7MbnJt26O5hq0zYb+
 jxQlmdKSLgxgYtxWop45b/noI9TsjA8D37r9F0HY3/Zozs69Mc+f2SWdUmTNKlEP/2tq
 XI/X5Ev4HGYi2XcRf6wvuUXOonQzAvZmcSSuY9Rmg00t0t/+SkdLkiDFMuHnuPeRtYtQ
 1mbiigGEUwItwgbjFl0b39huUNgfMqn5iKG7rnE+nkAuEWz04irKteLgTZZCfjxyFlkz
 cOuzNbMmlRkhBy8M1INhEUhGkI0wIRrKJrMeU6noeZKKw7ozJM39HlmhSpbd9QC/rmUJ
 SrjQ==
X-Gm-Message-State: AB4q+uGwz1P5L+vktSV8xQrMDvbtfRvlbtKkOJfY4SaWkxYh6Sfe5XZw
 vgQvAOAwyTAKyKozevBO9JC7IOk3cnfbLV04Cz7dgDrIrKyb1bzvlNDL68RmJ3vMJX1FIjtC4JU
 pQXcY2biZ6/OfYIZGq1Wj4Ijdeo6Kk643ZcsblPXXpYzOWDn9Z/gwhOF0iH7iKS9OpxyZRHHsIf
 DUj6M=
X-Gm-Gg: AZFdTZcQQ4xaM1siMYWeqZaJFuVIjsuoMJR/bhUzYQwDhvayCNP/QpePAXieaqvoM35
 VSzbVJSCmV/QQyRF4mQqZdW+hQrQxIl20PHBLKUN9fArSh8GDvndzJJa/3FvvlBWDz1hCEYC6o8
 4EtWTvPZf5p47reXCYsUIooF2860z28T4TPHCTxlkpkaLeOm+BovPbDngBDOICdEKnfKl9oyAM4
 DZqR6rZEuO/idl+NVLTcUkMUDzWrYBholE1Esx2dx2yJ/xPbOo4mnhYAYiWaqBft6D7uuCe/gql
 /D7MwxV9DsfchxJURt4pPSBJe69Te2Ceh5OhhjhJ9KDNemTLZJpys2HEtDA4GWxxUwa+fi8b97y
 Elw/FDnaH1I98TpF7K7umt+q9AZ6pJ5lphZdE1rQkHg2ny1TN/eSDIrKB5YxB+xxI/p+f/lhUcT
 7joph9/2eBXGzpU4OpXK4hdY+wXzb4DDyr8aWM1/VparAiys3vTOsvN2pHxx/gFpQvZvy2V1QX
X-Received: by 2002:a17:90b:390c:b0:3b9:4809:894f with SMTP id
 98e67ed59e1d1-3b94c904cfdmr3385120a91.19.1797463154262; 
 Wed, 16 Dec 2026 15:19:14 -0800 (PST)
X-Received: by 2002:a17:90b:390c:b0:3b9:4809:894f with SMTP id
 98e67ed59e1d1-3b94c904cfdmr3385096a91.19.1797463153762; 
 Wed, 16 Dec 2026 15:19:13 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9351d78dfsm12495141a91.5.2026.12.16.15.19.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 15:19:13 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 Jiwoo Kim <arpe1618@gmail.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v2 3/7] drm/msm/gem: Split sync_file alloc/init
Date: Wed, 16 Dec 2026 15:18:48 -0800
Message-ID: <20261216231856.42175-4-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216231856.42175-1-robin.clark@oss.qualcomm.com>
References: <20261216231856.42175-1-robin.clark@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: If0cX5dKGPFDmgo2Rs59EaksD6BGp8C7
X-Proofpoint-GUID: If0cX5dKGPFDmgo2Rs59EaksD6BGp8C7
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b231c73 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=j0mKlIp9UV_0UZumASYA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXzb+RDhGZRsyp
 2LLwLZn11EHRF4ntUtEZ1SVnwLqOMjP8sGb9XbSMsOuuiG0B9NhCGHTKTeXqtzYXA6micmT1dm3
 5Hy81vHY3fg7heV/xSLiOH+8dzoMXUc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX1SQeETBJtHty
 8WkKCp8bujeqI6hoRM/dU49tyd3lztRGJ1xob+d6tXefoIy6paCaAmi0S4yMylx30/i4W2AGcGI
 vhsradOmgm545cFm2IX4RO0YHykW83hIr6dfa+EueTEkZnz55e4JEYynx5MoqIrcX4WqRxJKnVH
 PSH4jjYyw3cymCVelxyiclYRHqkln3ocAcg54QLN6hpsVEzEDwlb2C6YUM+sqlYUEoeodsrFw56
 GLI9B3wx4ZqZR1sVuzr0zJiT4oYOTyC3jmGphCnve81izxDRP3WMOrABS8i1VZMKGO0bNLjs6pq
 hD5riRU5l82lEnQ8T+H5Al/mS/LOD2xKmjuTH6ZBAX1c/26AAGcujudjsBJFI6Xc2EYrT5i9Rvy
 8RWYOxT07/vKF112Nn0iw8mGdyIVoa+43ekxtPuNi4Hmd89fbQezPu4F3l3Icwh61UhQvjdi+7d
 HyYxkgDBrcYnIwJIeoA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092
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

Use the newly exposed/added sync_file_alloc()/_init() to move the
allocation ahead of arming the job fence.  This removes the remaining
point of failure after drm_sched_job_arm().

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_gem_vma.c | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index 69e362b8231b..289c6f34d45a 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -1493,6 +1493,11 @@ msm_ioctl_vm_bind(struct drm_device *dev, void *data, struct drm_file *file)
 			ret = out_fence_fd;
 			goto out_post_unlock;
 		}
+		sync_file = sync_file_alloc();
+		if (!sync_file) {
+			ret = -ENOMEM;
+			goto out_post_unlock;
+		}
 	}
 
 	job = vm_bind_job_create(dev, file, vm, queue, args->nr_ops);
@@ -1570,17 +1575,11 @@ msm_ioctl_vm_bind(struct drm_device *dev, void *data, struct drm_file *file)
 
 	job->fence = dma_fence_get(&job->base.s_fence->finished);
 
-	if (args->flags & MSM_VM_BIND_FENCE_FD_OUT) {
-		sync_file = sync_file_create(job->fence);
-		if (!sync_file)
-			ret = -ENOMEM;
-	}
-
-	if (ret)
-		goto out;
-
 	vm_bind_job_attach_fences(job);
 
+	if (sync_file)
+		sync_file_init(sync_file, job->fence);
+
 	/*
 	 * The job can be free'd (and fence unref'd) at any point after
 	 * drm_sched_entity_push_job(), so we need to hold our own ref
-- 
2.56.1

