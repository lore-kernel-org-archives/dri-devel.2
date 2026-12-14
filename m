Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84802606A321
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 20:16:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mCb4X0NB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M24e0NY1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0257010F9EC;
	Mon, 14 Dec 2026 20:16:11 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D5C4610EC7C
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 20:15:56 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEK9JsO3194103
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 20:15:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=AvZRlWdP8lE
 OVKYNb/e9748j5Krkymf+L3K/kjbe74I=; b=mCb4X0NB4EWYu8714iYRTA82pS8
 Z6GbnlVb+ugOgCEMbahAzMouv0eyA0dY0H6awAsF63egl8W8S2ZTY3sMgnK5BpjY
 7BgDW19tvfLhNTqfXijZIBtyhXbZvJN88i3uML8fk84z1QNOUc7/F769/C9iI0hi
 MEe/izb22n622g09w6+ijeFBDn8UX+91Ajwo9AYneJqkuvh5+7blT6hw4KPCa7+M
 dqekEnRrf5AFTBSZ5F4+3GPvNhNfdqJQTEnNBSo6M7ddZ/ZmM7xsT52uLCtNck7d
 SODH4AQ9dlq7QiFnJow30hsg//1+W1idaGXEEvnE6Q5I27EdSjpg8gfcxdg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com
 [209.85.214.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw2xtp-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 20:15:56 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id
 d9443c01a7336-2f09a37f41dso277975ad.3
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 12:15:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797279356; x=1797884156;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AvZRlWdP8lEOVKYNb/e9748j5Krkymf+L3K/kjbe74I=;
 b=M24e0NY1JG8toja4682/LVWn38CsSLoedvbtvhRQQxhSUG3xC5Ra2XvfWMkdrLup9h
 st0sQSbTKPxx9gYTk3DKtAft+YT8fkv35E8sdO+g6LFYpR2yd0zrpbuNinbUYfVjtCkz
 NsxVduyzE4J33gyVli8JsR7HmDOjgav+CSzplnorqN2j0Z0dQVyPxoJxbsH/F+g/PEzQ
 DawQ0vAKUIcjPzJUhNJ1aZb6bHp9r/RT0FA+bgn5x7UGlrI9SLIxaum7nB7bS6yZ/TFn
 I0mR4ad0nLRaYulFuJLNOMHOVO0Gs5/9O36tKwXbFkg1egwDdmi4FE4n7fJDcf4B7TKT
 UhZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797279356; x=1797884156;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=AvZRlWdP8lEOVKYNb/e9748j5Krkymf+L3K/kjbe74I=;
 b=LecRfvqdpxK5mlOROetXoZUVH9hcG0OVaoc5rXY371+RKFD5OWqxB6293DWggFwwYB
 icnaHMKCrq9lATtS9HdVssTAKhgrWjYd6bfmnUG2K7otqzhvm1QH063P1r8qm9Glsapn
 U7jeQvd+7ebeafKFjtMuaE+/RNPDKMUuW+rWelcJNALZFjlUh8eXZO1Wt2YsM/B0yRI5
 EIKpGs/RMt2bPVrWOCWuxeO3lnM5KKlzuKXhd+UgpIRLw8QqDijWdLy8od3G5eYOkfuZ
 mBl2RL2rs2Z/Fe6l6Eken710iN2TP2+RBJ8whG8VfaM49Pewb+/dkRYm3a1IHFwRErPQ
 I9eg==
X-Gm-Message-State: AB4q+uFj4sc243pdZ4tDbxu+7IISwqC5tlS1cxAybVdriVdfcD45jHqV
 NGL9rbbcWgR1uX0i6LDXlQ/uAZ+7eSkZNk8PsDFk3BgFfWL0MEv9m9OH5M7WWzngHudWVNRnOFK
 EYZbtBxdNEgjoCfkA8phOS3u89SNdu1BwnqjzReUzChUJeXd9V/EtROsN0jbCmUcDmyooKk1eVP
 jd8v4=
X-Gm-Gg: AZFdTZc6B0s70OkdVwTBS8esbHpeIYpcpsg561iCDAqZls8BPIPOxHGnm8uC3zrbQBj
 GRcaPWuTchOFXPIZVyCHtt/urGZM5giXikLFcCLabc71QYxkvo/TF8wCDu2IP/KM+VgFpxY9+Ye
 +L14y1+8pAcw/DsxwMKoakjq8g3my17Xph7FCsres2e1EiSWD/pMzcoAiWzYFcLEI1YDo7MuSwu
 iDXaD+5T18PJsmHrIctI874Fuh6wipieSQEVlxYj6iMwt53csngTYZ9WQOpGqrsXpjHGLvRMFZw
 RE8xR2slPk0WWM2DCdZQIUGxzd1dA1XxxnssCOb9XpnCXJh2rDBRjpQeSyo/MdoplYEVvrMeNA1
 vlOlt7oMMcnRu3pjXfYs2AhlcjcqzF2Wv/GnFZXsqKpCk0xmz+zECmvQJ6XyEB+vwcPIoIq+cmS
 D57ItQr1HjVhDUXW8z0NQwbUzuwJPtzdvRbg2S92ThWHHEVapDTyXW74GTcXlZ
X-Received: by 2002:a17:903:124a:b0:2ef:efae:e8e7 with SMTP id
 d9443c01a7336-2f4a8e5ff23mr68612165ad.0.1797279355769; 
 Mon, 14 Dec 2026 12:15:55 -0800 (PST)
X-Received: by 2002:a17:903:124a:b0:2ef:efae:e8e7 with SMTP id
 d9443c01a7336-2f4a8e5ff23mr68611635ad.0.1797279354796; 
 Mon, 14 Dec 2026 12:15:54 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f4b30788c3sm53862655ad.16.2026.12.14.12.15.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 12:15:54 -0800 (PST)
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
Subject: [PATCH v4 1/7] drm/gem: Add some cleanup
Date: Mon, 14 Dec 2026 12:15:36 -0800
Message-ID: <20261214201546.1569466-2-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214201546.1569466-1-robin.clark@oss.qualcomm.com>
References: <20261214201546.1569466-1-robin.clark@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 12zSiWUeQKe_YWWrnzj8eu-c75ts-DaY
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b204e7c cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=2Zyq88snInoEopLxAhUA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: 12zSiWUeQKe_YWWrnzj8eu-c75ts-DaY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfX5I9ItqNg0B/m
 orCnpdDbY60KXm2JaaN700E3wEJqavlrgab4ChBuB4GW809h5XzFGhwNTcf9EhBwmqnxzt+zP/N
 qvjKizEIPvo90LF5oLDZbVw5qE1tmspWer9RG9HZn5nWp4McLl+TdPzBuk+lVX3TSwvxEJd/SiL
 cDKB4NPUFQIPKxh+uA0fRYpIE/5DIaozzbu9g717v3sMAOk8pLvHwQg7AXFqT+nC3mAmL3Jmfj3
 mFBK08GW9XPr3yPqxdE+PpFKIW+fpWPZkMND1kQUyycb5LJKkxJG2bHSVski5qoVxRHZGWL3+8Z
 RzGKMPfNqRco18A1/0a3qmez8VDW1Nx6h2h0UjV+spZcqkalHrVOGKEM+yb3Aj3UnZmTMyqB55Z
 NeumCB+taI2ENWxr/hHl8cx/vEYfog/Leuw+WoChAs87nIwI1QH9xGq1YmkiNoYeAIQRtwABj8d
 PjcW6ro8ggKNsd7Sq4w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfX0Kbx7q2SijT6
 neryFlaAN76dyH1J/a78UbTa78UUOQjvijNDV6fhZVTQ2T8FDzWiN9XujKIlI6hMyXMk8f8Acac
 icu9jcwbw2n5vB9seGPWwhqSCFnk4ms=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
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

