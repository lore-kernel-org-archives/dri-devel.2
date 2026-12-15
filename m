Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C804606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 22:38:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MX0Y8VRV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZgwdwRyI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CCD3911237D;
	Tue, 15 Dec 2026 22:38:23 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9305811235F
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 22:37:58 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFLGhNN1982979
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 22:37:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=b6kV5a2Qu1L
 Qen0hVdT64F70urqjMjP0Q+1AOCQfbmc=; b=MX0Y8VRVcwlbp25fDr9gp/bEgPf
 Z2AYdngePGyHOKQuQsrsYAajJuSW5+dXbPvxZ6Cse7UkOTPBK8YAkTPRktp+s4hL
 mtJgn9OJsa2pSlanMVGfwEixlPqxblfUl57qZ6ibi8dxE4ubRBnaozkdhi3XLJHV
 H7g/TzR/eFjrgUvcIuxNFFpONC/6oHBARkAhYW9KNi8vnohETTewuP/xlJdkyo6N
 RUN6ghBAghmzcRujUNlzZfhihRCU8JhO7zd5uxzQGlq0BgXXfUXs2BX1ydGDz7bn
 y1BmDfa6jnDAXFZ48zvpHi3jHKPW0BK3RK/VgiUuwmmAIu+IJfkeizOAMGw==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com
 [209.85.215.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0c646-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 22:37:58 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id
 41be03b00d2f7-ce1b324c797so683655a12.2
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 14:37:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797374277; x=1797979077;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=b6kV5a2Qu1LQen0hVdT64F70urqjMjP0Q+1AOCQfbmc=;
 b=ZgwdwRyIxiafFIS5DBjdA7d6SuayMyxEfrPjMQnm0rzLyAL1sstzr0FydBHTPrZOrg
 UE27x++Hr1PW5LTkzX/ZUKeibU8TO9meRzJ5HKX6gqUvXsDcE8zs9eMP6WrT3hPeJlkb
 AgCWHgZw6FGoPyHv2FMU/zg1wJcUJnmrQ9Bu3o1+mQp5IZ2KH4o/QmO60Nj2JLEfG1am
 4bWyHGtFSn68X4A0XksyjcZUptjsCilxGN+6UzjTEX45KJivCjWQxo5EwegfqXj4LsUA
 Es36/dqs1IAXpEFXVMpMzERIX1xXJuc5UQaB5dYh8baRcq9t7RCEugiKWvReqJT6bjBA
 vqoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797374277; x=1797979077;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=b6kV5a2Qu1LQen0hVdT64F70urqjMjP0Q+1AOCQfbmc=;
 b=YLupqQi/arH91jHWELo3JpciTHAII5A/cG84gTgGIc/pR/Tr4/R658QX8MDsceQcEj
 z0TvBQh8iR9YD9og3G5yxnrso88zvkAa66tyZruIYm3VMB2M75nC/5R91imMLMzowCBp
 QIlkXzi2BshbqaV+vUFfkQkMlkwkOPxW7vXsl+sohBas/VmirCLeGqi1q10Ptvj2gvBj
 aByLk+J9zEo1fZWZm/8k6ounjtnhSgY2RPDJo790CyF46nywvPEK8pSILYMwHgnBG7Wd
 wGNPVPN5kwQdh6GEQCUzy11NbzwZo/RQyOB0fIJPXvKR9cDgCH3M5N/V1Ex/uctrziIa
 /Yaw==
X-Gm-Message-State: AB4q+uG1fChmiojFm6PchsS009V7c3hx4dCL7gG+g6MtlB6fogef2wlW
 yTJ/PDV+LlOQZRlVi8Ogy4ALY7ZUh8xbfo2rwo+xWj/zxM/hQ7wcVRKdiAh53lirv0GCNpUaVUJ
 uUYf6PL2J1xIX+hTVs9pz0XJrNnPakB5ruVdjfn9b9R6JlN/58OYeAJRnvaHrBat1acZPJo73ox
 4c9VA=
X-Gm-Gg: AZFdTZd96rZ88Oz3cYwPgrDHSmCxtBUDkOwO9zV57awkn+BAyDnl7hsaDAb+0oSCDfl
 Enxc5CmAYkp0kzMX0WTZL+1Y8M7jMzFM4e2qHbE+it1W7/FtZszGrO5BFumE6Hhaj/SxnVYiQIP
 nNRAsJF594dtbdaZbOGdKtqrR+Qlsb5UCChW8HYLPQ6xiJAuvU6WS9rKzwzBaMP4g27NB7ED+q1
 ytyRKdP8cgaK3GLJ/hqRPECAv5iNG6vPj5F0fxA1UwkL9RLyX06vnGteueW8Tq1oMhcjHMcK/TU
 nnBZm/1BWTjnf3nS8wTpzpEgvN9oZ4oQnRWNEzGxzRXT32iNax7fEKgHz3tnPU8yejkycaa1RZa
 Zip/DidcvrTG8zUidm19P2fZ4hpJPBuDNUDmPxP7qTyWWk8+O/NGyDKREW892q171DohH0UwAKf
 VtZlIdNsDFLsjpAnTkwxOZL+bCs1M5DOTDnEe+nnmGXQKqiqtSBWU4V+7femTjKg==
X-Received: by 2002:a05:6a20:3d10:b0:41c:d7d9:fd6a with SMTP id
 adf61e73a8af0-428613b912amr239052637.64.1797374277413; 
 Tue, 15 Dec 2026 14:37:57 -0800 (PST)
X-Received: by 2002:a05:6a20:3d10:b0:41c:d7d9:fd6a with SMTP id
 adf61e73a8af0-428613b912amr239032637.64.1797374276918; 
 Tue, 15 Dec 2026 14:37:56 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce3daf8c3e9sm418506a12.24.2026.12.15.14.37.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 14:37:56 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
 Jiwoo Kim <arpe1618@gmail.com>, Connor Abbott <cwabbott0@gmail.com>,
 stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-kernel@vger.kernel.org (open list)
Subject: [PATCH 4/7] drm/msm/gem: Reject VM_BIND of _NO_SHARE objects of other
 VMs
Date: Tue, 15 Dec 2026 14:37:35 -0800
Message-ID: <20261215223743.233144-5-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
References: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfXzFLRlMUpuC5F
 O5Brr1vQwRN+eY5sEt+EQ3gcXa6iiaacpmDrSJLw0pa2GFmmTHtIdwMzYBxhKxg4B1AHNcCE2m6
 VKhWs3YE435dtB77GkPMof5lxVqQvI983AS2GbLL04PWnihdednEhtt5C8AdspG3ychV9CU5kS0
 4lk7ABAytn7e8+W8OYZVNCgOCAXvMYgVQcvrQpUhTwHF4kY8gGyehKNcEEds6+7Zz/N1Uj+uEH9
 s8XusMKGSFWt07cXzvujdJPKi5CcTa1M+/7dNK22AvIcF9bnKV0QcM/pee41Zi4fUvvf8oHVrhz
 z6PdtKPhem+rDHOfzWcnKLlOSIT8j+pE7CGMPopbPaJZXWxSF+I4l6A0sa4T6TIXtD4L3C25Qkp
 D+x9C6YMG6gbPFvcminn1NNTgiv83RhlAu95YGLHwuMJn/jd7KE3TzH8UwvryHp3negWDdvLUw0
 XDmf8vWEVPdzG8Tl8XA==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b21c146 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=dcu7mqQG04rUZ0y91VgA:9
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfX+Woqx7YfizB2
 +Ro6FI9Jee7Ok5XOzLxPJA7RPcGIufmZrVz3g9lI4GG+/HXA5+glAxiCTd2OJe5tX9DRNTkLyZs
 7zzvC7PEH7XO0IldgnXpTnQnuQD05Io=
X-Proofpoint-ORIG-GUID: awd8FQGZ1pISqm8lECap9flWbM6H7BrM
X-Proofpoint-GUID: awd8FQGZ1pISqm8lECap9flWbM6H7BrM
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

