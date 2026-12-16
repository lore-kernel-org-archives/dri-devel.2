Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9C2E606A329
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 22:07:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cVUmoc47;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g0N6oGK2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4A54B10EF34;
	Wed, 16 Dec 2026 22:07:32 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC29B10EF2E
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 22:07:17 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK6baf854779
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 22:07:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=AvZRlWdP8lE
 OVKYNb/e9748j5Krkymf+L3K/kjbe74I=; b=cVUmoc47HeXZYSTc7leor8VYP19
 QPkD0rRcgiXArQHAheBbjJEHvsXsEo4FXThbW4ZqtyYnly3QhdOAqV9tg1jpRZbw
 eC8w1vuOs4mu1T5g4yWmyg4aPnkLBcru5Z7otfVN8SFGq8u61sKTWvtJgzfxMEK4
 2n39qsmV2MNg1dlqm5LQ+O/sqvuXv6DBQH1wzLGJOnWl28mXTYBbYRiBF1hWrArL
 Q24/Ukg0evgDMlgKZ0EDWQUBJHdXYDz7ofCC1RO1hgqy9HuSVQua69AVK/9LJDIc
 Car9xiPeRyRY+UQe4wnyCGPbWgCOddzqRJdW2gg9He5GiR88flDuQ7jRY2A==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com
 [209.85.214.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxh7sb-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 22:07:17 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id
 d9443c01a7336-2f52b177bb7so1037705ad.3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 14:07:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797458837; x=1798063637;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AvZRlWdP8lEOVKYNb/e9748j5Krkymf+L3K/kjbe74I=;
 b=g0N6oGK2ieBseIUOva8x1y87gzy4m2VhT2COPI3Nc2sNLBuHiKPZiwqVAdgKLT4gUz
 P5yxufvXHmp5QDqNgueKA7RM+wnf5FkGZUM0jjEcoEpG0wrNgqxFUR3Uoxm2Jz53P6eZ
 W2qEaN3/3TQ/KRS0gQ37hqOnx0KyJ+oc9HzNPcmKgXjZh8tWJI7jBX7GkM+spv5OglsJ
 THxpyVOaBSDOuDYDWddSdyB1qD2ANL885yAo04I6ipZiuYA4Q2anL6AiqMqGZHd4xHwN
 tqu3FJbPJJS4P0TGOddmriWq3xby7Es4llfQAt9bI9RSu/99MhzSnE/UMz4kz2n4u+/q
 ev1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797458837; x=1798063637;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=AvZRlWdP8lEOVKYNb/e9748j5Krkymf+L3K/kjbe74I=;
 b=WqxiHOM8aC8kDE9pqDujo6WhFiplWNERKsDjDkjyw+4SLscG4UgU4hNwSHiqoaBEq+
 cPZEpc7RVlpRLy4sAiTk9Og0uFYZFkuoafMdYedhIxpo27vK5auGqVLuF6GPgMo9jrxa
 09OQe60LeeGPDSe7qv/QHMVUPFuAB/cSWhU626B7GW4u9hfuVU7ezraFp67y/PXf0Otb
 6Kss3gFtnjgCIesaM77LC9p8wtL6SGdydi+iwVdN8fI2nb+AAR3t16fGuC3hN78VgJ77
 ntYdxzXGLksBlaYf9F6Kmrp5UDwylY6S8DAQAb7MCF/DGLnxXde//vw3NEZ7yk3CHeX1
 wShw==
X-Gm-Message-State: AB4q+uH40QHtPv2ulwEYkiP77SdzoHokczDVK4oppwEgnY4DFjpGRQGx
 pUnBNRAtopmmOWetkx3ldG3MohMHn/qj6aQD9l34MT0nGr/4EVhC2lWj0gGHGnH1YLk2uMiSyfY
 lyykGkkX8SyRY6omym702g8zhnln62MRJkVVmlmZYpmKokB0OOL8bP92lGHGHvKIm5GEcfQHu+f
 E06/Y=
X-Gm-Gg: AZFdTZeyb4LQTqSayJaxZ6Ngaz3qO/kNkNAvZ7qDVDfUNUwCvdoIjwdiKjKrW8dEJWM
 XLEK/jufF5jaJt/fQBBhiDZubIZPc2Tc+UYed3lNujmZXDMV0r89s59rh2oRK9+I5eOekKnEM8I
 swMQNbeJSoyzlzuNPdoBzVXO2FLhwkl6o1EUc0vgi8sjRZwbLX7Jj7l+397G2jh/qMXUbxFig8Y
 XhMGGk2jo4rbJKLN9o3kE1Wp6SpBKSeUJ3Q7whF0m1W5CPgdX2KPYg97BE3bANBF3P/8K+URL7y
 nTTnM47TkDlCpq81oCNAmVQ32JsjkwM+NMEr2ZWOof4magu4J7IpQC3FMKaMSBMYSgwuA8V9CEL
 rR/McHkxEIoQyxrQWA5UCfUBg29nClAaBvESYugbiz167PjySmk5rgZLwCdpmkme8MbsqSzxvZM
 ZCMMoluRePaxjqHR7CHfrlW7Ne2JJJq2Kf7YM6c4ORgLq5RIOmy4NeNBZUToBWpEScuHe7Cl4=
X-Received: by 2002:a17:903:1b47:b0:2f5:34d5:54ee with SMTP id
 d9443c01a7336-2f534d5567bmr18956755ad.36.1797458836642; 
 Wed, 16 Dec 2026 14:07:16 -0800 (PST)
X-Received: by 2002:a17:903:1b47:b0:2f5:34d5:54ee with SMTP id
 d9443c01a7336-2f534d5567bmr18956475ad.36.1797458836163; 
 Wed, 16 Dec 2026 14:07:16 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509a59c3esm55639875ad.35.2026.12.16.14.07.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 14:07:15 -0800 (PST)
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
Subject: [PATCH v5 1/7] drm/gem: Add some cleanup
Date: Wed, 16 Dec 2026 14:06:51 -0800
Message-ID: <20261216220702.836602-2-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216220702.836602-1-robin.clark@oss.qualcomm.com>
References: <20261216220702.836602-1-robin.clark@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: i3A1p3wMEei7F86kxqaE-mWXno1DJah3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfXzeLaDruyHaHT
 cvNS4LhV/r0rBpxt5LzUtgvYCg9Uxy4cti6fhqW/rKoT5jCh/8Fn+AX//X0kl/+D4uiRIBX6nfU
 HTDZQ+5Zau1HQ7h70kGUm+dmioibbuA=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b230b95 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=2Zyq88snInoEopLxAhUA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfXytFi+Qye36wX
 yVwmnUYIQYkZPnjXA5DcZnnVS5hKZ44n2uktFEFeKvWEfD0tacMF0ggAlSDvQlt/OuBxJfR+DMd
 lZ3OIrQ0gsaeMkBUMf5nK2dR+Kv42/ioVlzi8V6SYcF1ycVlPhyFLprvm6Ur3908AgPQ/xBmNly
 tVToBIy62aNTIs4Wr5deGGIBNBizm5oqTehEjxr4sCSjwFM3NCBJZRjwRisi5YOuzj1SYRCVkKk
 btFD+RSyGJ9X8AnJWMpG4rk4RBeYjBQbYlNYgWNpes27dEoQ0klgGNbakrDs7Rg9vFIP/Adxxt/
 IGuFrKTz0q3akQK+nfFWZxu7+4T6MC6/KYAjO1prbPsTGmWtK6iMxGUmO5VqzIB53yEQ+MBuAuU
 D5if/XQUJNzdKAKVpmco6j/Fg7XZQpMxGOeW1KG3JVtB6C2E1JUUaW27JrFCLSQDgNG/S4wmWEN
 tft+o9OZmPFejgmIx3Q==
X-Proofpoint-ORIG-GUID: i3A1p3wMEei7F86kxqaE-mWXno1DJah3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This lets you do things like:

	struct drm_gem_object *obj __free(drm_gem_put) =
		drm_gem_object_lookup(file, handle);

And get automagic drm_gem_object_put()s, to simplify error unwinding.
and such.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
---
 include/drm/drm_gem.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/include/drm/drm_gem.h b/include/drm/drm_gem.h
index ed329408acbe..19d70ada5f6a 100644
--- a/include/drm/drm_gem.h
+++ b/include/drm/drm_gem.h
@@ -34,6 +34,7 @@
  * OTHER DEALINGS IN THE SOFTWARE.
  */
 
+#include <linux/cleanup.h>
 #include <linux/kref.h>
 #include <linux/dma-buf.h>
 #include <linux/dma-resv.h>
@@ -586,6 +587,8 @@ drm_gem_object_put(struct drm_gem_object *obj)
 		__drm_gem_object_put(obj);
 }
 
+DEFINE_FREE(drm_gem_put, struct drm_gem_object *, if (!IS_ERR_OR_NULL(_T)) drm_gem_object_put(_T))
+
 int drm_gem_handle_create(struct drm_file *file_priv,
 			  struct drm_gem_object *obj,
 			  u32 *handlep);
-- 
2.56.1

