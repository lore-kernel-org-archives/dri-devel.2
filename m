Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29ACF606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 23:19:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S1NdoOw2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ipwmNw6o
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A3250112949;
	Wed, 16 Dec 2026 23:19:32 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8FDFD10EF2C
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 23:19:17 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK6mrp325328
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 23:19:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=b6kV5a2Qu1L
 Qen0hVdT64F70urqjMjP0Q+1AOCQfbmc=; b=S1NdoOw2UUh6R5e5DmP5D2LFIpM
 XNZ0temBywGsTu1vjkezRrkW1A0/2L12+FZ1FMDIuODd01ind303YVD40trIr9AW
 X3fjLAQC2/tF+5+xRfsMFahAm0eR+yHgKMoiek2x16quugQN4Dd/qpt8cG3uDguO
 iOEachQv7Qc6r5GtuKx2+HX8ZA/4GEEvMU0HfMGnLdumqklfHUz4CidHithPQyS7
 hazg5s5IwegKvfS4dWTEFDMUQSclpBjJq2jbEGgjyjidrDqmwtlVFVlo2KWYMkV/
 lJ5nTAMUUtXVBdBJpfhzgOotPrcK6X7c/yLgmLvG6SulaPi/hzESS4VrVjw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com
 [209.85.210.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9abnce-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 23:19:16 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id
 d2e1a72fcca58-8e798e36558so78257b3a.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 15:19:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797463156; x=1798067956;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=b6kV5a2Qu1LQen0hVdT64F70urqjMjP0Q+1AOCQfbmc=;
 b=ipwmNw6o4C05jN0v+74tmI74WBT7b/xWlkMGo1BUFc5wiP0zjWLgs0FFUWvZ+v4puV
 i6xCjq/5Erd1A41WzYPTdHuzx4BI0JDYvq73805PpwwVMm++O3oNynP9LbCR4SaM1W7P
 I6GQPSYP0OVKbYcsJYV2nceTVzUX4qVIVE2Jbao5oGB++i116zcVuwzrUvzcRPUKlk71
 hJ8APyNZmCYCrmFURX8HJT1t5A2VjU+WOB3Y5wsH0VpDB0zKWeYOXScW2LouRS55okb8
 QHlA8LhEIn4A1dBTvYREVTPmysQiwRNZz/ksLSkOdtGYz1OZ6OCepV7t1VZvl1SKjbTh
 ywVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797463156; x=1798067956;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=b6kV5a2Qu1LQen0hVdT64F70urqjMjP0Q+1AOCQfbmc=;
 b=liZGRvzwtoCqTiY5+EJ9NnFH6dkbTBTMs96mJeqHVwLn9dMlT+CZJu0RPGjoV/IVhr
 Fl3yOzbXp8NC/j2U8XQqTBMLZSv8iFgKwhq4hAfEt8C0rcnDU5LlIB689+vHCMOwLy3P
 jQAD4UnKFJjNXXr3VYvyCmNJsqrtfJ+BRwM9l8Uo/kI7Np3FOQenY0EKnwZWpu1uvXlD
 0s9X1QuGwMO8u/6stesS2WNepUrLBaRa5sc8hz7xtQGK9qaB2FJwpKGxGH1DbM7OneQi
 lUoBGtDeALvSa06BinO4IYp2Zy7Z4HAdqM4Z30Rlotn0w/0jee/EWQXqxHG0N2pO0mWv
 uTsA==
X-Gm-Message-State: AB4q+uGfi26Bds+Izn3s4bk2TJtmyLRDMtXc1F3Z6YQVEsaf61Acl1vN
 nzxoBX9CEBkbK9nZ5l3c2CRh0P8HOjvNihCnr+Rlo2vtiiYbxTl5ICg2F8vCgYZm6ACgmVzyW7A
 F3o3/TF+rBOV4bwiWKdAB5wGvtxJEvHftb+kGFT3zsC8aYaMkfSBVsTfclc1DwIAbQGkaEMWK6v
 TN6u8=
X-Gm-Gg: AZFdTZf/TxZSo7vojtJkHUOdpmivP2uQcPRPOzFtN7jl9Sa5h8lrURVmvNdlpZlW2BW
 M7pfO8dkuhZ8s0Kz/GRrht86deWwI67ewou5PjQFf0ne7yALaLkWyFP/1CIsHrwPxcK1AdscFnt
 FY7Qyqb7mM5+t4nbjSimQZSMETUnMJ5hW9tuIcW+aABIoxjgJm6v/MFV70zJAu+8a61dlEiRWYu
 inTjgU8RwLmUYj7lsMStAfW6HKV5BhrEvyRr2pTKu3jru+xaStxh+Edja+L4JJE4+JwM5p3FI78
 ZME2a8yZQy9uBhqO/7ivv89FwCfdLjVTEahoZAjBfZ9cEQVtIXkxMJB3vkwOTiLUsU2OwtVbZEN
 mpStqny5GFlqOR640okX1e1zIAVAXuV2zmSv4aLAPZ9c/qfvtRTJR95kKm9PObciPlAMb9hV081
 98VQukUQVunXuC9FQem35f3913XlKRix5nTAU511LI7sSW/3DVTC4hP2PX6LAVlpesLI7QNCam
X-Received: by 2002:a05:6a00:2381:b0:8df:d313:9f44 with SMTP id
 d2e1a72fcca58-8f188dcbdb3mr936720b3a.34.1797463156123; 
 Wed, 16 Dec 2026 15:19:16 -0800 (PST)
X-Received: by 2002:a05:6a00:2381:b0:8df:d313:9f44 with SMTP id
 d2e1a72fcca58-8f188dcbdb3mr936698b3a.34.1797463155598; 
 Wed, 16 Dec 2026 15:19:15 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7a0b9176sm6220420b3a.33.2026.12.16.15.19.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 15:19:14 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 Jiwoo Kim <arpe1618@gmail.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v2 4/7] drm/msm/gem: Reject VM_BIND of _NO_SHARE objects of
 other VMs
Date: Wed, 16 Dec 2026 15:18:49 -0800
Message-ID: <20261216231856.42175-5-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216231856.42175-1-robin.clark@oss.qualcomm.com>
References: <20261216231856.42175-1-robin.clark@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b231c74 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=dcu7mqQG04rUZ0y91VgA:9
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: KCAROGVDr004ZEUGdjfI8jdhY0ahS109
X-Proofpoint-GUID: KCAROGVDr004ZEUGdjfI8jdhY0ahS109
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX9xT/252TwghA
 3TJQwScyI3/j/4PCvB+CZVdZJo2BLJ9IQ6zTH8cLKEcxdtlmQRhiODeHcnkc7/oS84BCI+nCHqq
 YWCH1GvGTG1Irfkj1YlzGId7W40B61k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX4zs9hZlJEUAq
 lXBHpAwtOtTbVexp/8bp0O9CwM4RGLnvmhytJdDz0tWuSarmfbdiPM8cOPTiflNaHO0graWcB/M
 JB11snzk2UU9KvGAocGgbm31tyhmzg+G/VMn7TsjNr9wZKQIIf48VW0KfYJ41w3fH4ZvtPygSyl
 5tGU1td0Wn/LsOe1OVpsShUB2YiqT8pZywdED+CrQZNXA7kwzDe6lpjQX4AaiTWscDpfSB1J1xS
 vmBy1OvN9ezTVi7JBbes8Oq5aJjwAhDyPCSXyFYjM391qYNzbh0+GX6DEwJJunB9PeavCITOe7U
 5H5U/Y0Ug6BTTM+hSz9qoL+Uix4la2wuYT3fPjv+v3kKD3eS3zCF4vEql1+gRQ0sC65fEOY9Fla
 c2oetXn989kP79TnOTpW8RjBlQxWSBYnk35/lahmb62Y1m83yi8JjeR26vB7VJS7pQ048r59qLC
 4rYtUxGTjgBHlrSjAtw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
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

From: Jiwoo Kim <arpe1618@gmail.com>

A _NO_SHARE object shares the resv of the VM that it was created for,
and must not be mapped into another VM. It cannot be exported as a
dma-buf, but another file can still open it through a flink name. For
VM_BIND, the only check is the GEM_WARN_ON() in msm_gem_vma_new(), when
vm_bind_job_prepare() creates the VMA of the map. By then, the VMAs
that the map replaces have already been removed from the VM and their
unmaps queued on the job, so the ioctl fails with the pages of those
VMAs still mapped, and frees the job without applying the unmaps or
dropping the references to the unmapped objects. If the map was the
first op, the VM also stays usable.

Check this in vm_bind_job_lookup_ops(), along with the other checks of
the handles, before anything is changed.

The patch and its changelog were drafted with an AI coding assistant.
The issue has not been reproduced, and the change has only been
compile-tested.

Fixes: 2e6a8a1fe2b2 ("drm/msm: Add VM_BIND ioctl")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-264827@kernel.org
Signed-off-by: Jiwoo Kim <arpe1618@gmail.com>
Message-ID: <20261213123131.1149-4-arpe1618@gmail.com>
Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_gem_vma.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index 289c6f34d45a..7f937b37635e 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -1129,6 +1129,17 @@ vm_bind_job_lookup_ops(struct msm_vm_bind_job *job, struct drm_msm_vm_bind *args
 				   op->range, op->obj_offset, obj->size);
 			goto out_unlock;
 		}
+
+		/*
+		 * Check this before anything is changed, see msm_gem_vma_new().
+		 * Another file can open a _NO_SHARE object through its flink
+		 * name.
+		 */
+		if ((to_msm_bo(obj)->flags & MSM_BO_NO_SHARE) &&
+		    obj->resv != drm_gpuvm_resv(job->vm)) {
+			ret = UERR(EINVAL, dev, "_NO_SHARE object of another VM at index %u\n", i);
+			goto out_unlock;
+		}
 	}
 
 	*nr_bos = cnt;
-- 
2.56.1

