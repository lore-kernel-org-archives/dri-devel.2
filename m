Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D869606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 20:16:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KzSXaRLn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SjLi3Pi8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4FAEB10FA2F;
	Mon, 14 Dec 2026 20:16:21 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D1AA310FA33
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 20:16:04 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEK9hkp2405061
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 20:16:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=4k9Pp+AVf8a
 NPNHcDqAWysA7QV6becgFNZQRl1+NGhc=; b=KzSXaRLnq3AEUMNMLKluYWinNXE
 3AlXLS137/2WonwSpC/XKMsrq9bFBXO9INXVLSxQlUxrqZsY7f6qJH43+w2oBvZk
 aH4XPSkvwEMerFxlMlrFb5hjynKp2a6iW1ARdjnAMEVmoThIEdUI0aMeSkJstUEQ
 QwR8dgFOw9xHrNEozbDZc/RaFIdwAe+cv8MMv/o33hpeJMcif79EKArDVy8V/Ezq
 /kmjNY1+0O7/lwEBTtqqaZCU6vhHI1wY0525DuwEM/8LeQLa1n6mwbQD8fjAtdT+
 +7Kfm0vtwO6AByLALT1zB40XJ/DFmVqFRq6D/etNekOBoBBaaDxBr3BsMvQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9fa9v0-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 20:16:03 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3b59530b9beso2978692a91.3
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 12:16:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797279363; x=1797884163;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4k9Pp+AVf8aNPNHcDqAWysA7QV6becgFNZQRl1+NGhc=;
 b=SjLi3Pi867+Om4n/b0zZz+IEPIChONQog0EKPHg9GG+9Cc0nArMWSdCHGkoCubnZRZ
 MGHeiggwehNcvaQcNQnWQ0S2YjYjO3ym+wLVOw6Bt1fj5HoCyK+440zTcUOLL43iHKbL
 +9BFV7sVAWehe2Lk9gaMtr9mcUrBmFi2HI2WnseMvJhagY3uKAQftojL/HEyMBUDGLnp
 YMt02IDqpQiCX11zqldH5yxx7zM8bo9Tt1VSHjuEUNUYFuqR+UTINeCImEr7u3a81DER
 PD5NKredF9wRNsvX+hKlRCDxyhvAwFXo/WOrslIllxxQPSj+2LlPt0R1s0iZXmnHAGI5
 epEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797279363; x=1797884163;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=4k9Pp+AVf8aNPNHcDqAWysA7QV6becgFNZQRl1+NGhc=;
 b=AmJuyTNx0Fa0SoWxNY9ljr6kXyk5c0EhMr3J/ZA56Ku4Pq4a1mLDR1l3axrmgSpt32
 EzggecZkv409gohZxO+/ZS9Oirbi18EvKNDwQuBBlzlqXdrHIjJ/Ps9RhCmOMsilXfuB
 byDUEVL4+RbRriq0EBnxxa3Xmi7vReMbNx3xVkabjXf/S+Op/tT0Omyn7vMmZ837Fi4A
 4CDO74o70n9bvM5Y9qbZ/ykb9Bwb2jAmPFHgo90pQj43TMLjUXDQc+HE5vI848Tqc/a0
 Vy1/4FYLY+dWs+gvGeiuwpNh1iaxxFTRK2rOSMvwgRnZ7Y7oqGCXE1C+yEPengS2KO08
 kO9A==
X-Gm-Message-State: AB4q+uEQaH8F3QDUEhpK51Tf2X7XPG4TFcxsdPRNbCK3UEyZSvUjJncN
 6EZGV5Tv0r2d2NrWOcvfCVb2gGYxzNPcSAZEDVwuPnOvSI6mRNHqrl5t1/hcpghD170m2oh6uSZ
 c4kMfdKxZuFRpKzSdEIxqzffPWcAoTW/Tmh90i0/ZPykcHSc2BD+bNpAFV/NUcHASDksi+9BuvG
 jRI8s=
X-Gm-Gg: AZFdTZfOJtCMkp/j80NmRLDUnlyQt8pyTFEDOLNaetwFtBIFZfuyjyNF/+PQP/GQvOz
 LOh1b/et9f/POnvYiAlMUM3uxTSnhDG/ZdNe2UUKi+7lqAD+KXHG+syeAmlUJ2OqKzqEANZ8pmc
 GwErXUHRZeo/hjXwHPzDDcgtfEE8aoxA9QvMDt0xgryEUNBO4Z3JVWDhJZpKWH5IQ5fVFNFcj38
 oSnVwtohmf+P43xjVd1ZfmGIGW5EPPpv4BxHll8giJvOpoxJkchMZYVr2F0j8dmi673SNpqlBow
 rgRTl/oX4WtrreGvEtQAhisL45mR8dlh4+Ltau69nLCdrN/B14DLxJL6y9ezWDqvYPGLmHonHUT
 To9S5AXAPC3YD9OocNRPVtnQKIb8ZmZ/7n+T+bnseTq8OA7phP2p2Gf/ju4M6SOvFQkBbdC/rMr
 vuKR6+46/95v7pdHiN4/MJyzUhawOA5o1U2rg1EIaF3ne0N/P7qSD4wq4ExhcP+g==
X-Received: by 2002:a17:90b:4ecc:b0:3b5:3606:510d with SMTP id
 98e67ed59e1d1-3b8e9d2be53mr6309652a91.4.1797279362601; 
 Mon, 14 Dec 2026 12:16:02 -0800 (PST)
X-Received: by 2002:a17:90b:4ecc:b0:3b5:3606:510d with SMTP id
 98e67ed59e1d1-3b8e9d2be53mr6309625a91.4.1797279361937; 
 Mon, 14 Dec 2026 12:16:01 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b92b58cf60sm1528096a91.14.2026.12.14.12.16.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 12:16:01 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Daniel Almeida <daniel.almeida@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v4 5/7] drm/prime: drm_gem_prime_mmap() cleanup
Date: Mon, 14 Dec 2026 12:15:40 -0800
Message-ID: <20261214201546.1569466-6-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214201546.1569466-1-robin.clark@oss.qualcomm.com>
References: <20261214201546.1569466-1-robin.clark@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfX9x9HVXXZ4KeB
 dMUS4Mmf5wvW7pexkplqH8/rfZUbTsEyjNJd6m9vhSjOLgMzXLD1hCgJqEds0zs4QB+0/GWUBfK
 2DtcEhIh7BDaNXzGu87fyIt5sXCO5x/n/ykHDrfykOjcKVvxa0mGvGG+NZb+ZiNWqGgNqe3nBBL
 3uoq0JpXeNi64V7me5jn4TGAJQQOqGAXdDrOgKVN8fjKDpPB++6+m0ATGZSQFWD35ZfqL9FoJ5a
 oxn3a3CN9cNATPC4MMMM7vtVHCJMDsbE4oJ8YuIrl7rJ1gfPQR3YzhtF0EhfRwe5CAW3hud3alz
 x+1Pt67HPo2P0ElXUpSB/prGx//oM7dREppqYmoh6SwGbV8M10o9NMFKjChVqytQgs34d1/wM9N
 TCMXnbkNqKWBWTAIaowdI41OMarqcrPCi47vNTmWAclfY5G0VMT98SuKK8M35OGO4HYLY0cwSuG
 HRZY4/avS+22czbtyWg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfX2im7uI3XmobQ
 7DIt0oRskAjIlFY+EKsICvosfqubD9gWHj4ElGp58L5uz6rKbzBby7Vr69H8EJcIpY8MWEPp0Dd
 ow7cNpFcCzld/ANXw0DMj4b09cOo//I=
X-Proofpoint-ORIG-GUID: ZRJ8epchokyMl6Sx3wUAv8-u72gZ-8yf
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b204e83 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=KZq0gC5dHK7hmnFIGKQA:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: ZRJ8epchokyMl6Sx3wUAv8-u72gZ-8yf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140080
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

