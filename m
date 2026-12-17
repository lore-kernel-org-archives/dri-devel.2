Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20F5F606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:00:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n/drUADK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gcElKdGG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 643C91132F6;
	Thu, 17 Dec 2026 18:00:47 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8CF8D1132E4
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:00:10 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BHH8ZXS891259
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:00:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=4k9Pp+AVf8a
 NPNHcDqAWysA7QV6becgFNZQRl1+NGhc=; b=n/drUADKWWv3CRNNohUSmUMT6dg
 xB3DucggDfEqIA5XDJzbkd//6WBAv3oXraT4lGgHXqMVvpcdjsz3C8SF8onZq1/S
 ZLxAnFmGnwLWfSI3Kw1z+DpW96PgWlh/7MXUHsGRP8cg59n9R2sUR03x35AI+Bil
 MTj84ueeZ61MSbN19KQEZMiQN5u4i3h2/Jn2x8lCD95GjpbWYZZIEwrSd+uX/k8I
 etbVwDcE5iuZwJGp0qSpJEP0gMVL8X5IAdZVSMxQTKitPDyQ5kOwbDyHZnGZvrLX
 GPpOCox48tz3zGkmcK+4cvuWR4dixDCC8r9jbulWePNEyw/tRUEDTTlXAgw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s1s01-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:00:09 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b958aea9f9so1142859a91.1
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:00:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797530409; x=1798135209;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4k9Pp+AVf8aNPNHcDqAWysA7QV6becgFNZQRl1+NGhc=;
 b=gcElKdGGPfVYdkZhv7gxDzC4tYqQ2NMimwluzqJgrskyF+KrA+Y6I0oAM2oBkPtvz4
 49y0iY4f0BXuAQrm4oYTqUDSKXF2IkMwkeSUetqIBCuaHf0zlUCd877cL+t+Fnq0DJTA
 t/tML4tgFsjjQbYEIV+EddPhoWXimIvm6PzqBswpr2qwOahS+tbhkPcHw/zI1JAdE6TZ
 2LQsRarAG6aqcEoyPfmsukhrb+2IjfVRwQorzcJ1f1VEsiLmuY3qS0mdtwfprFB0shRG
 Fki76UAMrOh2xcRwlX4qHAgDZbRgNLQRk5JgDULiKa151/YsgyC03pI/KHADg/NGi4Zu
 uxJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797530409; x=1798135209;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=4k9Pp+AVf8aNPNHcDqAWysA7QV6becgFNZQRl1+NGhc=;
 b=I86bi1/uS4XsJRaqopgJyv9ygwYV4tEY+9gFfP/XTo6vio4+ZU5b1wJbqKgTf222lk
 1q0VdQZM7Oc8QUhjCmUCyWJHOo3X4Cs90UEnxUXy6x1342A1AFPXRSsZapq9fLRRAW3o
 5ZfUXHNEK2bZU5MGb/eGA4rKaQ8NsrWCkYAVUOzON3GuY3dESM2v3yvd+Yj9kvOOgEs5
 7X96PTnmQhWzGBRBzwNWzCkeTmlM9XZKBRZXgjYqlz2nryXBxPGitGZFmIAoJqID71Pc
 J2r+z+Yz0JV4ZkO4QuICN6hkMF/5IErd2Rxmnc0nY0HL4aV5h+kflJTRdXHbB3kYoNMp
 OVzQ==
X-Gm-Message-State: AB4q+uE0evuxbDF+yHChsZd1cVgEdvx+8EfUMrc3INOFCN1XSq4Aph5A
 wSZUppU0rIQAktacDGxqTFPbnCI2yoTyTwmOc40XPEnBLXIkt/olV8PG1UME8LcAakuQCTxC77k
 olVB55dkqTfX8JwnXDSbSHVr8AeWw7dXDlcLIMw2djCivEwEtPeJzf5d+u1kxNu3sA/moHgRGNC
 2zls8=
X-Gm-Gg: AZFdTZfW0lTRejuEFqjpxCXdiMzjqkDJqmq+l8ExEDhhYi8XE6oiyOuKHmPJM3UVLp1
 8fpVhX1s6+p85vnEQPTsukV8jMM4gJ5aETR2Wb2TcMErRwyI1vSE6AyzMGQ6d2UmsEKNT146B5v
 HnZf75vDar5LEzA+E8Oj1n6lfCs22JwVmMZyrJSrSQ6LD7eHubgra72SNYSphT3etoANKtznpOt
 PwNvuEboONrNYPxORZUh0orzuO5zmjqjcsNHcboQKEeEVKJDgvHIDC2ztPbzKvxXKborv4WLupj
 KbogfaugUpdYmOofC1f4+IncYAV1seCAwi8bH4nJxpzGOzW6z2cPz3MKaEVDaWl/l5zPIMNk/0a
 y6X1jHVqwi+5nCgosqQAcYJwT61ohNIZPnlQXBUl3kBCAgVxt5UbHGgk0AvI0sIbkb0yFMDMCVl
 ovk5cjPMR50rFdmPT2ogjpXDcN5sKIZJvTJdmu6Ljet0rPduhEfmFQg1lrw3wohfQKoED0cJz1
X-Received: by 2002:a17:90b:4a87:b0:3b9:5105:634c with SMTP id
 98e67ed59e1d1-3b970179edbmr1422288a91.28.1797530408632; 
 Thu, 17 Dec 2026 10:00:08 -0800 (PST)
X-Received: by 2002:a17:90b:4a87:b0:3b9:5105:634c with SMTP id
 98e67ed59e1d1-3b970179edbmr1422244a91.28.1797530407861; 
 Thu, 17 Dec 2026 10:00:07 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b96ac2119fsm6026431a91.7.2026.12.17.10.00.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 10:00:07 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Daniel Almeida <daniel.almeida@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v6 5/7] drm/prime: drm_gem_prime_mmap() cleanup
Date: Thu, 17 Dec 2026 09:59:51 -0800
Message-ID: <20261217175957.31567-6-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217175957.31567-1-robin.clark@oss.qualcomm.com>
References: <20261217175957.31567-1-robin.clark@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: QTYbEoYC65SAWZh9l67nf6pmr94zIUz_
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b242329 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=KZq0gC5dHK7hmnFIGKQA:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: QTYbEoYC65SAWZh9l67nf6pmr94zIUz_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfX6EDXjfPfLJH0
 ETSruJr+VWvUc8J2dScGKFcGDkmj7lOwob8J/sn8hjqfkhCy/e22NkpVWcOYoKyQgXxLKReplP0
 tyKEo8JU86uCZ/hPkNu0C7dEV9UCfHiPCntU58C8XVGcalO2KPIl47NiUoJwVo8ZtZxppGQBXnl
 CQ9OL1/2Pb4JV7+Cad0Xp6AdRo3cT2UTeRdN0Zt6OOPRJSuVGDVybQ2uSaQHfIugOXG8xjlLaAd
 1MOI6HDlC74C3wupjzq85Lo+j6JHb/rKIcI9A++aJxnXyBhMHBZ16WmIaHn9m9G5Ck6GZybX5Lu
 fADo7Bke/57gWGZSuXWebvGsWYTFVvzS5aYgPfDGS/rEmAPWYJuelIK5WuTf/soS84lVVYdXnky
 629I90qFPGyEyaqzGfexoixXPn0pgXm7/lOakzK0MWTAL3Lh4K+VCsGVhmwaZEFuhoihnRBc+YK
 AhcoLaB//NwztfAtjyQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfX3pEtESlOpI+q
 ppfcRjDKy5DE5YZahMHpHb5xwCetEsyfHDcBSknzM1iHhV0SFpL9Hyk0TF05iV1mKn7pGrZob3E
 39RxmFtYHBJtnZtNnrozrDCYFUpNBbI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170071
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

Use __free(kfree) to simplify error paths.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
---
 drivers/gpu/drm/drm_prime.c | 17 +++++------------
 1 file changed, 5 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
index fe3436d1235d..c1b7b0621807 100644
--- a/drivers/gpu/drm/drm_prime.c
+++ b/drivers/gpu/drm/drm_prime.c
@@ -760,8 +760,6 @@ EXPORT_SYMBOL(drm_gem_dmabuf_vunmap);
  */
 int drm_gem_prime_mmap(struct drm_gem_object *obj, struct vm_area_struct *vma)
 {
-	struct drm_file *priv;
-	struct file *fil;
 	int ret;
 
 	/* Add the fake offset */
@@ -780,12 +778,10 @@ int drm_gem_prime_mmap(struct drm_gem_object *obj, struct vm_area_struct *vma)
 		return 0;
 	}
 
-	priv = kzalloc_obj(*priv);
-	fil = kzalloc_obj(*fil);
-	if (!priv || !fil) {
-		ret = -ENOMEM;
-		goto out;
-	}
+	struct drm_file *priv __free(kfree) = kzalloc_obj(*priv);
+	struct file *fil __free(kfree) = kzalloc_obj(*fil);
+	if (!priv || !fil)
+		return -ENOMEM;
 
 	/* Used by drm_gem_mmap() to lookup the GEM object */
 	priv->minor = obj->dev->primary;
@@ -793,14 +789,11 @@ int drm_gem_prime_mmap(struct drm_gem_object *obj, struct vm_area_struct *vma)
 
 	ret = drm_vma_node_allow(&obj->vma_node, priv);
 	if (ret)
-		goto out;
+		return ret;
 
 	ret = obj->dev->driver->fops->mmap(fil, vma);
 
 	drm_vma_node_revoke(&obj->vma_node, priv);
-out:
-	kfree(priv);
-	kfree(fil);
 
 	return ret;
 }
-- 
2.56.1

