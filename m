Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 978A0606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 22:29:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JospsfYF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NIi81Wm7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 045E410ECB6;
	Wed,  9 Dec 2026 22:29:17 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CDB2310ECB6
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 22:29:05 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9I8L9r513405
 for <dri-devel@lists.freedesktop.org>; Wed, 9 Dec 2026 22:29:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=Trk1XVivErdZk5O6UL0KdwTdHaEX3byNtCL
 NEonZF5o=; b=JospsfYFts+LHy2tjZIqM1ebWLgED0Izo1N58SLkAnkdWrc0tE8
 tWm075sdhTXVcuhcnv8Mpy/UDS1WrY7ozp6mMSeiXgslCvUc+QTAReC/Lc2F7tbH
 uD7DNfy4/U/UcLPulu8S4JkTqltWXiQBhbjy9SGOjIEMzK4sKwb/SpG7kekdCkVp
 GkrA1T9tc+I5YoAXyGROjaQraOPwKv9PJa/F+iw8o+4AKUXEw1iuyVL5OkOp8o5/
 fakE9Qj3eNlDmstT89ISxyTbTyS4vzBPY6huBzKoHO4BJUmtf5owQXovL6ltcbSV
 vw9BiMWO7a5wmZ+3r9g/9oIIPyB7Ak8IouA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k0w42-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 22:29:04 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b421417c3cso1360365a91.0
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 14:29:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796855344; x=1797460144;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Trk1XVivErdZk5O6UL0KdwTdHaEX3byNtCLNEonZF5o=;
 b=NIi81Wm73JZ5MWrDo6dKaMCBWApQcxo7v4NDL9mOqZJ9so+bKy5xccaRg28Y3lFMe1
 Ho3H+6HpSa5K8AwN/nbErrAxBtJx6NDExMeI+YDKfSxkpo7RLAZ2ljBPgPMAPPMRpl/z
 BGvVhvFdnEasonXtbvZPdKWH2bCMnQltVyFvY4GlREUZXzyPOjftYPi3GZR+Okm+98mI
 xZIiyGqAgYw7gSid8jp9St9PUSk4joWVUV1WyvDCqtOuseQAslkSbLuKZANycz4t8s7i
 gN9FPUjtOdh4vQ6o7O4AgArX9J1z9+1W3Ulqsm7dcvpc2N+8QwGmxL22y1dPqdjs1vKJ
 ceUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796855344; x=1797460144;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Trk1XVivErdZk5O6UL0KdwTdHaEX3byNtCLNEonZF5o=;
 b=TBgUqGn8MkU5XbswJ2BGAKBpp3ABnRcJ/+JtF+Fbzo+OSaj3VW53WPl6wm7kE2DRgt
 z/XEGclTyf/3oE3zIWmILyKOSRYUZXZJGWKTdNoMmYTyEB5ALKHI3/7zY4fRhAk6aqH5
 /1igaTqcGUTvgyQg8C50ka+aIKHb0ztkgJ7Kq2APPK9jyLLZI/9BxGFTmfAZN1awg1Rw
 JdLXRoRiTEPYa7JKa8IN5FFQ0zz/d7uzaMSN42w4z/fJ0rds2zvaDgme/zL92loypnWF
 Q9g95HFxoKR88duncCuBIT/bwbi7K5ZYab4rZIhCj11t3AaeztX83Fs1gSPWAHHQsDvr
 wmwA==
X-Gm-Message-State: AB4q+uFrjWTT/F32DSMXyvokXLjovxFraHBt9ygTLJxdQ+6Z3L9KggpS
 yPlAMKaaBZHP1eJS35L7UIznnfpiCy/E2umEyyA1IYqqPNzrFku8lNtVDI20hLayhE4U+AgV53k
 s0CRFPyP9dl1wmhom7BfTdIT2fx9k04XtYB8/eSETfNcyaoxWQf+j5Dnx5TIxfehy6bS19uQzOT
 p1FL0=
X-Gm-Gg: AZFdTZfzY3H9leZPmEeAj1CQjwZGj0gloTDovQu4t8uRPB9/OWTnHY5rPIH3GE8MQAy
 a9Bv5UKr0jwor3zJRAqKBAHMNRxF0MCGLg6ymtTbd1MKC+sO8zS6d0IcglLI2QRGAlYb13+SER0
 dqyyQYX/L6ePyqAGb1TqDz4EzpPvi38Zlg23XIXx+vb3zVpevCMXitYlKV8oLcVdpCwqK19DTYX
 57sVfJaPieiDQBVPEwGM5AYqVwG2ihddAM9xQIsy9SeueYW7ea/oy4Gi9/Zmem28PLYoLlAyjR0
 9x+Tg131WHAZ4kA7MRVM4xuHjd8iTYuQzt1WB2Wjrv0eFocbB1U9kF+kwj2ETCE0p0zNgn1a/I4
 bi0HiH3hvCKAGbAYKsG6U3Y9PWRsr+hogvE0ZGD5QiMC7ToDvA1rkxMNQT6uv+ahVQzb01/JfIr
 QcbMpacyE1JJdKsSAk5och3EzOmLuNZBiQF6iN+1uieRLe/nMUIhho45c0Shax
X-Received: by 2002:a17:90b:5546:b0:3ac:929e:691 with SMTP id
 98e67ed59e1d1-3b86f308b28mr4312575a91.17.1796855343675; 
 Wed, 09 Dec 2026 14:29:03 -0800 (PST)
X-Received: by 2002:a17:90b:5546:b0:3ac:929e:691 with SMTP id
 98e67ed59e1d1-3b86f308b28mr4312565a91.17.1796855343220; 
 Wed, 09 Dec 2026 14:29:03 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8a0200cb6sm410355a91.1.2026.12.09.14.29.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 14:29:02 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Clark <robin.clark@oss.qualcomm.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 linux-kernel@vger.kernel.org (open list)
Subject: [PATCH] drm/gem: Add some cleanup
Date: Wed,  9 Dec 2026 14:28:50 -0800
Message-ID: <20261209222850.1572823-1-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: yMe9l5cc-kgrYz1ZuyPlxZ_3sbb7fY0b
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA4NSBTYWx0ZWRfX/g9X5C8Wv+F7
 252Lsr3rchGfcpZq6TkUEtsKHePd2r/Q5jvqtSy3S9iWAt2rPMtIrGNsYb6mRsVN44+Vaaw4oS5
 H3DXO+7o0vM2+/XUcflfa626SEa/eIU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA4NSBTYWx0ZWRfX+FKjRYiG3GLi
 zEPJAJ6CvIKDPtPu8Lbg9Ot9MZJtAaKDzEoB3HsH0pOxSBeOMkMviUdf1oluKmGWUkU6FA82C02
 MGgAdy9K6RsSwosCERzba1ANwWWEO0un1WVhjdHg9u4a91LtVilDY/01H+7TXJZr4QMdjTxJRH6
 N/DhVtQW5bM44RgCSiCbpZU7Q4YEutP4yteRjmJ9IQCF/ozHlDJxyIFCs+u1bnWwYwyPPek0tu9
 q1dtB5pPIgxKRodokB2KaXERRBpPgayNbsJByAIRyXO+JXK/G5+8W0SphoXSXYccbRGlbudFjCh
 FMZXr+DDuWe2TthDUCDwgfw5HNU3T02/v1qeKmc0PcFhA2BCtEuDulHCckGFJSGwsaKFUy+UHhv
 GiseSTVULIBOch5eYPTxs0g7ar9WwzUaPABCGZgTPHtLvFPaqGm+STcPG0fZGPTiUn/rDDca+Xt
 zjnoAoaG7XHcbfU+UpQ==
X-Proofpoint-ORIG-GUID: yMe9l5cc-kgrYz1ZuyPlxZ_3sbb7fY0b
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b19d630 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=K3_YPpXzQf2qwYZgzNcA:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090085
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

This lets you do things like:

	struct drm_gem_object *obj __free(gem_put) =
		drm_gem_object_lookup(file, handle);

or:

	guard(gem_ref)(obj);

And get automagic drm_gem_object_put()s, to simplify error unwinding,
and such.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 include/drm/drm_gem.h | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/include/drm/drm_gem.h b/include/drm/drm_gem.h
index ed329408acbe..93da7144d158 100644
--- a/include/drm/drm_gem.h
+++ b/include/drm/drm_gem.h
@@ -34,6 +34,7 @@
  * OTHER DEALINGS IN THE SOFTWARE.
  */
 
+#include <linux/cleanup.h>
 #include <linux/kref.h>
 #include <linux/dma-buf.h>
 #include <linux/dma-resv.h>
@@ -586,6 +587,9 @@ drm_gem_object_put(struct drm_gem_object *obj)
 		__drm_gem_object_put(obj);
 }
 
+DEFINE_FREE(gem_put, struct drm_gem_object *, if (_T) drm_gem_object_put(_T))
+DEFINE_LOCK_GUARD_1(gem_ref, struct drm_gem_object, drm_gem_object_get(_T->lock), drm_gem_object_put(_T->lock))
+
 int drm_gem_handle_create(struct drm_file *file_priv,
 			  struct drm_gem_object *obj,
 			  u32 *handlep);
-- 
2.56.1

