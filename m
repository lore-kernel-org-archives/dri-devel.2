Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F142606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:00:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HQSmcVWU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B3H2FUc5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C4511132F5;
	Thu, 17 Dec 2026 18:00:15 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A0F361132F5
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:00:04 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BHH8jZs2714183
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:00:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=AvZRlWdP8lE
 OVKYNb/e9748j5Krkymf+L3K/kjbe74I=; b=HQSmcVWUfrCRngGDwSqcgamp6lp
 nZfhwy2+Os9UXKBDNmsi4EBXaFwTYEIsxLWLkMquFPePu3z2x3m840PBskahONGw
 /gOKJExyPn4XVqzrltNkFX+jW1i54i7wLsYiaaTVdJXKCNovb5L9nDwkes/8hOKA
 87AUa1hmJAbhdNHgzAS7Rzqs2QUt7RC68FG5EJFNK5Nx5Eli6TGR+Nrox2s1S+To
 uPOg2rk3hRf94qrmWP9oJkkuHPQMJY0p0pOB5t0S8Wyuzw8U6CwQNzVlppAuREKl
 n3UL0+xChvKeor/WA45GLgDPDWpvgihNgCyS/D/ttYSTf/j7XUOtCokPV1g==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com
 [209.85.214.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxtxx6-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:00:03 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id
 d9443c01a7336-2f0329e57eeso9946685ad.3
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:00:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797530403; x=1798135203;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AvZRlWdP8lEOVKYNb/e9748j5Krkymf+L3K/kjbe74I=;
 b=B3H2FUc537L5znW40B+S7OezkWPRY+q2GtYrzdnG0pfExh6cgoy1SZ2LvpRwTHrDGE
 Py2yQqDcOBWHkmMT1FmNM7+/NhfryYcYP4uxW82f3Ouci0GFtqTST2KID9/fKsI+TeKx
 7BfQArq97dKPXpBftbB4KQ4uMf2Tz6HR2CQnEmNYW1cvud63rlQRp51+HzoM8ffMhRQM
 lXhVAqArfpIpuH+WrrG4eMgpCpuEI0oY0ikWiBRn0sGlVzfUBmHUC/6beY4EM2gQZPc4
 uIh5LsDXj9w73rU1lp2lhRsvzIecag1LOy3fk6qHuez4LDSybHbtfltCKT3dJCu+Uz7M
 DUGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797530403; x=1798135203;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=AvZRlWdP8lEOVKYNb/e9748j5Krkymf+L3K/kjbe74I=;
 b=0TNcdfP9cO7v61J+vXZ+uxLsyDlbfrMSN69CkcCR6D2uh3VEo1UyjQOKMMQ6cRdsve
 z9h3Lw6uwlNMxiuFPD+z9ZwLN6EvBmYAEz/IokcbKUR047Oew45oubnqeiq+nHnwLp9w
 SvGPi5lhxmAdr7PMdnwaVoTRuJAcHIRyfvp/ni7mpfym93nbO/gsQfPu+ego+bZWUQK0
 ftJfzFCuW5ydc9wvLkap2xJgzZcVj/e0cQyiWXeX5/cW9UdzEZCaG4TLiTC3K7GA1OrF
 abBgDf88+6EzgDFLh5hafxLG8bKbMELd3vrivQHogox4mG2Kjg+HDc/wgquAURSxBYV4
 gtuw==
X-Gm-Message-State: AB4q+uEmcXtGsb66wDEsfleqCzejr4y1khNcYeWIoyfMjX7dA58uiKVg
 ZkDChnHEnJOTOYCJVlgDs+7vrkfx/KgQFKzvpOh+QiagNO0Q6368FjbT5z3gF4SAOp6HmrcdmmP
 iObtT+Ggg3oXX0sLtnSmGcdwaesJRgYk/DfkHd/djyJeukcLojffJDSNPg6OySFTx8FA5X/y1Kk
 4OU6I=
X-Gm-Gg: AZFdTZckM6W9wWXex1IJ7O5a2Ibsyv+m0b32A34vVsuZ9ijFLuBAK5RZzvUO6mj+5/s
 yv6/8544TrsTQsEJfNj/PDIxvLMsRW8yNRend79tGBWB8CJ/eKw7LvHmAhZxGcxERKeahkjgFeN
 gJWicTVG53QwEptoUlHSiQ1MmppRWD/UGPCaBejF0LY4cqY7ycyHlBizXqyes6DT0JYy8Nu+sbo
 bvj6zrGg9teuUe0SXAkMbnfhgJLt8MmzyihbSlkmsr42ZA9JckLWyCI8xUKm6TuXi/Z73WXiL7P
 cgiNE0FbEkyOs8aW/CNco9pNRxlt9j4r/pgHbeYL7+JXrLpL6aL91oAa+jYPIuOk+9ui1TbPeyL
 qCPQ72bG+yrPW8S4in/n3ySDs0ZJVn0uqsmXGJMEH4xmCM2EV0dk544FjksD3CGVAtXEq92wq7J
 aQmxTzG+RseWTUH5EuyT9SSu8Dx5CyZh0IdF1qoXUfUA7iNZRccu0QzO0Oqcne45ZpxOrkwV2E
X-Received: by 2002:a17:902:ef52:b0:2ed:e22b:77a2 with SMTP id
 d9443c01a7336-2f548cab2afmr25243275ad.55.1797530402569; 
 Thu, 17 Dec 2026 10:00:02 -0800 (PST)
X-Received: by 2002:a17:902:ef52:b0:2ed:e22b:77a2 with SMTP id
 d9443c01a7336-2f548cab2afmr25242895ad.55.1797530402044; 
 Thu, 17 Dec 2026 10:00:02 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509a66903sm80221225ad.39.2026.12.17.10.00.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 10:00:01 -0800 (PST)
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
Subject: [PATCH v6 1/7] drm/gem: Add some cleanup
Date: Thu, 17 Dec 2026 09:59:47 -0800
Message-ID: <20261217175957.31567-2-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217175957.31567-1-robin.clark@oss.qualcomm.com>
References: <20261217175957.31567-1-robin.clark@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b242323 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=2Zyq88snInoEopLxAhUA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: D5r2NrqecFAqTPZFi30ZoRbehYK4uEjQ
X-Proofpoint-GUID: D5r2NrqecFAqTPZFi30ZoRbehYK4uEjQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfXz6VX1PeU/gQ+
 o/KSWrPRaatiYTw//s11FMS6bR7zsp5TK/6Kd9yrDVzpHQk0wozPk2A986OlUGn9PIkqgmyjX1W
 YmoO+pHB2IbhM+GtwVIZFLEMNhDEnREvhjs31OWVSNzDdSXj4+dPXsbHVDVPrJ3si7OxZDs3Wyx
 G9EQxXpKzW3zM1n2BcVqG/CdXoBwLgp9y6eS6vvZxbwU33MdN16jmEnFL2JQ0XBL39XjsKIfqcy
 UYvfzBl6VtOXtgKY4qiSnH0Q3MMCW+ENcHr57G4+seMAshsOZMA0ifubreIiohLM1ll1cImpCKn
 qTqsEMJo2WEAj/aAjhw7iTwVVjPwO74UES57TcQd+YcSVukPWb4IKUYT+UrTFCRZ9njFi/NdLQy
 7Z6RQoA+kfSzg24ijdF8f02BMJGwx9pdRdCTa5Jy9ZAQuzUdDUMDzHm4l0o+J49Pti1CDYKaMQ6
 uE37ox5uSvkVmT7zHAQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfXx/yOankMEESs
 Ex4a/wprtvWnLDe6LnVB+ARBjQ2RY8kKQ70RcWHPbBJaQMbTKD9aGVuksVWPhXuQbHfQqH13+/X
 V8SmYePwo8sqWb+sbuk/azI+VFfbvP0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170071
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

