Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42919606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 10:18:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=YawpZ5ZQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9904210FD36;
	Tue, 15 Dec 2026 10:18:01 +0000 (UTC)
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com
 [185.132.180.163])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B60A110E2D4;
 Tue, 15 Dec 2026 10:17:31 +0000 (UTC)
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
 by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BF5durr036409; Tue, 15 Dec 2026 10:17:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=dk201812; bh=H
 LloT+g8+R/khDugc9fB5bq80ZbMAraYIi2mdfSJTNw=; b=YawpZ5ZQhzwdymyGv
 mE4flh1QvLMrK2ZTKY7/7B59l6QQFdesgbqQpgoNzTOy2mR0XUul+X6jEV+Gsyl8
 PauW++e4L4lqPo15jb06d2SeodDj2huJhuRomBauZ8KpdGR5DH39ukSvSbkV95Aw
 KO2RSnI2RP4uhcGFpsjaRfEIwWLf21+hnBzsTlsG+XH0TrqaPUPFavn/wYiyOwho
 IYkgcCqF50okyKeqX/B8bTNDjLFPyD/H8yI8eFHcM2xBAIJmNQCwZHm/BnT8UALk
 TjzSvYtYmc/ftpP82e0b75uvDKE7AbxCYzxgVUHT1m1cPw5Qa0YG3scicN5krNcR
 EzP0g==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4jgy80aj9c-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Tue, 15 Dec 2026 10:17:24 +0000 (GMT)
Received: from [127.0.1.1] (172.25.128.225) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 10:17:20 +0000
From: Brajesh Gupta <brajesh.gupta@imgtec.com>
Date: Tue, 15 Dec 2026 15:47:06 +0530
Subject: [PATCH 1/2] drm/imagination: Relax zero-padding requirements for
 output-only IOCTL
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261215-output_only_ioctl-v1-1-dfcbee9db8cc@imgtec.com>
References: <20261215-output_only_ioctl-v1-0-dfcbee9db8cc@imgtec.com>
In-Reply-To: <20261215-output_only_ioctl-v1-0-dfcbee9db8cc@imgtec.com>
To: Alessio Belle <alessio.belle@imgtec.com>, Luigi Santivetti
 <luigi.santivetti@imgtec.com>, David Airlie <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>
CC: <imagination@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>, Brajesh Gupta
 <brajesh.gupta@imgtec.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1209;
 i=brajesh.gupta@imgtec.com; h=from:subject:message-id;
 bh=RGMzEX/sLgRZCZdL/nNDJ8e0da23QvQ+HiBpfCpSbq4=;
 b=owEBbQKS/ZANAwAKAdAmd1l+AvFwAcsmYgBrIROsLzp6IrXIMEZ+jpfJKQF3fq2VtQIH/ze8/
 7/+i37yB3SJAjMEAAEKAB0WIQSQIkZAwD1cxcAsz3LQJndZfgLxcAUCayETrAAKCRDQJndZfgLx
 cOeBD/4kKzQrqRm+GVIrKiK3RRblKnUym5EfwNExrIhUlHCqNcZXQ9l7yF/fxVS9WRIircMq2X/
 b02BhDC8arSvHo4sPiTWi3/T2igLyqOegTDHThOoYRPJaluMZepDahfDrGPqFa9C/q9C74Fgi4I
 SjvPWCWPhgnRDWguMq8c2K2r8h2v3oHyEvXDdhodsgcMtX4phOgoGukq7rEB9V9DD//5abh1D9x
 SMV7KqpVMl07/uXhOlkTlwZkP+wGKlEW9kkziszOwxehTuWOo5A+iK8IoNS6OsUuNLQqJPvO/nm
 ZLvLbw5stPAsDzZ6a5UM1AedpTXPjYX525+EG2ZAfdfOd5IF3loBqNmbm9jVTvUuKEGVbHxbu4s
 Ax0I7Ystehzz66pAAyw1TtuhwxQDdqOqAOaEW3eys+CciHopn+AxVii6yzug3jx/9O1+A6MzUd5
 /qD3rxyTAVhFZLSQDn/0YGO7piEOvv3h14KimV3W5vAv2g/uYCxxamDo1jD6mudaoUBNMDO2+d4
 dXb7v0vJFadB7Tp7zct6SjQ5vqwcfrulFhgccO72QkHpHI3qdYOK3enmB7sbA0w6o5g7a9B1GmO
 ECnrrl8JWQP6JcEPB2XNQ1Dndfdt8wRb9L7j8Z4wgw+eLGgWvNlcYGwZHF0kilMGH/2K7fWi64k
 ficHhY9Zx69rQsQ==
X-Developer-Key: i=brajesh.gupta@imgtec.com; a=openpgp;
 fpr=05BAA300FD5C580EFD3F8D2F073292BAD0D39671
X-Authority-Analysis: v=2.4 cv=UfLE26SN c=1 sm=1 tr=0 ts=6b2113b4 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=HYrZrZQ_E1YA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22
 a=r_1tXGB3AAAA:8 a=uhPdSBvs8BFmhrbATq8A:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-GUID: 3g-CsSlFHKENTuctOndYv8U32RGpFsA9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfXyGVFujjNka37
 K3WyVocfldDGdAZcRvWN2xQTcn/MjdpBcibkBnw779pZzBrwL6VQjGiWT9EdjnrfQs3PL/sknj2
 Wt+KbPh5QiKFOfK7DXfhgFuA3OKB5sTjMtctrb30TaamvwTfFAUCWn3j18lAsLOXk78O88mQri9
 nX62uTLIHDGgBJtG9+Qr9Pnh1Tv6uOqAaSWDA9fpkVdgLScxVfw5dgdqL9diBtDk4DcWvhfaJc/
 C3039Gi23uWccteCGFq9c2YD8kbcOJ6aVAZwijqNosFQIgyvOKl8gFyJyXCj8HbK41Ibc/HCGpx
 3hDQnsqwzJhcUswYUZTcqjrt7/Wx85eephLyEPm/KQcQXV1OUfcOyFtdvpqQNbYPHaBLUjij5ol
 r27fxLAKkG13+DoOLfIY4Bgzb0WY/7p8VIhc3AEwbXB1DBDj3GjfxiZLkwer2dSQTrPNXsbOOQO
 tcurGPiY8RtNPdkPzfg==
X-Proofpoint-ORIG-GUID: 3g-CsSlFHKENTuctOndYv8U32RGpFsA9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX6RoQnvMts9XV
 chBqNZGPkWvxqA3PfkB/7xSbIUgii2xxfQl7ychg6W1RWD0q43KlCsEgNhZl7q+J2CfgCXNjgjG
 01PjXBJ9k6yRcRmi7ouwPM3Etgv1P2s=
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

Remove the requirement to enforce zero-initialized padding fields on
input params for output-only IOCTLs.

Signed-off-by: Brajesh Gupta <brajesh.gupta@imgtec.com>
---
 include/uapi/drm/pvr_drm.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/uapi/drm/pvr_drm.h b/include/uapi/drm/pvr_drm.h
index d8e9c457c0e7..9872dfbe3b0d 100644
--- a/include/uapi/drm/pvr_drm.h
+++ b/include/uapi/drm/pvr_drm.h
@@ -24,8 +24,8 @@ extern "C" {
  *  - Explicit padding is almost always required. This takes the form of
  *    ``_padding_[x]`` members of sufficient size to pad to the next power-of-two
  *    alignment, where [x] is the offset into the struct in hexadecimal. Arrays
- *    are never used for alignment. Padding fields must be zeroed; this is
- *    always checked.
+ *    are never used for alignment. All padding fields must be zeroed when the
+ *    structure is used to pass input parameters; this is always checked.
  *  - Unions may only appear as the last member of a struct.
  *  - Individual union members may grow in the future. The space between the
  *    end of a union member and the end of its containing union is considered

-- 
2.43.0

