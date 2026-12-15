Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32344606A683
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:33:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=xfs7v2/P
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 962B710FEF2;
	Tue, 15 Dec 2026 13:33:28 +0000 (UTC)
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com
 [91.207.212.86])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CE8E410FEF5;
 Tue, 15 Dec 2026 13:33:08 +0000 (UTC)
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
 by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BF6YBLg003296; Tue, 15 Dec 2026 13:32:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=dk201812; bh=h
 YLAhxofmKqXA2SQjmnQspTh03lucDRj8nH9o+MvHuQ=; b=xfs7v2/PAFpznz7gf
 XbKgqQYrS+SwV6NsUiE951b91Hbp7w5SbpblmBQn25Iw+SfTqvX6fLhUTP/7dA8f
 21PVJ9zoK0CY4IfMqYnsrqUaPoEudX6SzgrYgki8TiW3bq3jT+qrN0gx+7GXMniv
 jND+32i/NJjhWSMnXUT4dfSOwNV5GFvSQ187WEdMgUu8Xwzc69ORZL+cPDXYAHkR
 QYPBuFDsa0mF5ZI0ZDk8Jc0X1G+TcZBPongXq/YxXIeNduMrnnTrK74anCww+hRg
 hKE/Swk7BkGGfyj/czq+jWg25SUcY2HuiRR1SfU6++y7hSgSLE8wY6gDlhUJ0PiO
 L7KAQ==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4jgwdwje1q-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Tue, 15 Dec 2026 13:32:59 +0000 (GMT)
Received: from [127.0.1.1] (172.25.128.225) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 13:32:56 +0000
From: Brajesh Gupta <brajesh.gupta@imgtec.com>
Date: Tue, 15 Dec 2026 19:02:35 +0530
Subject: [PATCH v3 3/3] drm/imagination: Relax padding field expectation
 for GPU info query IOCTL
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261215-output_only_ioctl-v3-3-c9d5bc973ce5@imgtec.com>
References: <20261215-output_only_ioctl-v3-0-c9d5bc973ce5@imgtec.com>
In-Reply-To: <20261215-output_only_ioctl-v3-0-c9d5bc973ce5@imgtec.com>
To: Alessio Belle <alessio.belle@imgtec.com>, Luigi Santivetti
 <luigi.santivetti@imgtec.com>, David Airlie <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>
CC: <imagination@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>, Brajesh Gupta
 <brajesh.gupta@imgtec.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=768;
 i=brajesh.gupta@imgtec.com; h=from:subject:message-id;
 bh=8KxcL6ufZwgFm+vzOsJJ4TkqaM+KEibF8qFkAXOSLPM=;
 b=owEBbQKS/ZANAwAKAdAmd1l+AvFwAcsmYgBrIUF+MBzw3ywkPWpcavuS92ppYRmwYju9wg6vc
 OnF93n9ShqJAjMEAAEKAB0WIQSQIkZAwD1cxcAsz3LQJndZfgLxcAUCayFBfgAKCRDQJndZfgLx
 cAcJD/9QrhHbOHBCc+ik/ianqYl3qfk2F6uSCbszY7r8PfG13GwcpiCE2ciqYlYUYasq2EIqdbE
 Aw/laC66LjyLXTVhXNWTPqg64CNxtF1XuEdsIaa+6qrssr8M8kA9cZ/FLIu1x2rulSOnEuX1R/s
 up7GnQWLzegCRL9gcQIZr4P6LJaB42z4XDYAEssc+WbHRc27HLyKQ0MZiLQUfX4Y6vCo4chY1wA
 OoplN0tMo6cKfqg30DkghKKSyBMzzBodDGuc1iXdDhY/lBCTo6eL8YxD3snT9JVGQ1KIUMFHYHg
 U6tTJMNJ2OVuNo03XEpcte/cR8at2ZN4nHJlXi4G6rNkIBr6gzl4sGncec7ZHvRjlNX3Vla3ANH
 1PrH/0IjYdP0qupaoDme+bbmK4GvXPoWZOxQm9WMqmCTwvnzeSrkYqs/o8lyXfRPspXYbk5Nmu7
 mLUS1vMDs8jbTfTr1BRX1LoqKJmrQ6u/GPcGB6VWszhKxomjPNNdgprKbHk53JgaqRzLXQYyhTn
 duikW3RFjrHXicOJ1zjGHUXATKD8rjFJpbO848JJMV7t5SKNKzJUI+Ms1ejKbDCQ2yfIibxPW2p
 9yMle8ag9SoWOpFD0Zbv7Y7ucdwEcvcJPTBC8Hicl/EgJ7WdoBWeI53EpMeSva0xCjlnSafIhGS
 ndcyexjrcJvMmvA==
X-Developer-Key: i=brajesh.gupta@imgtec.com; a=openpgp;
 fpr=05BAA300FD5C580EFD3F8D2F073292BAD0D39671
X-Authority-Analysis: v=2.4 cv=W6+txhWk c=1 sm=1 tr=0 ts=6b21418b cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=HYrZrZQ_E1YA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=r_1tXGB3AAAA:8 a=v8baZ3WQn9LyLK2oJEsA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-ORIG-GUID: yyygLU4WwGhXR9H83kBYMb7GY7KSyXB2
X-Proofpoint-GUID: yyygLU4WwGhXR9H83kBYMb7GY7KSyXB2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfXyMWIquW6Aubj
 aJ1etmcradEP8lNGJkFn9tbQEobORgojsJIVYaS0IGuCsXrl8t8dsDmNLE1cvf9YyiuLUeuHl7P
 E4W1/Pqazo342OU32KJ67GCnB9gAzuwAFGjhqB8TH9hcREkswH3ksGqf0zxIrZh4gsZixEQFdLJ
 n/9Gs1mrOSQCgE5vPslgQ+P+HT3ZCe1jjtYqIh8apivxMj1Bjuyp03VU+AiJXmEN7XCVw410n4L
 wCpWcwiRXAMAILThAaQXa6pUtDzCzefADzr0fI23MLP18d2WbeP1ujptNsZhMBFApHuOUBdGUwC
 +4YAyugpfzg/GbsByTrZnVIW7Hj1Bjwl45EhTdX0jlwIn4h1FL9hPtuvmSoZthGmwWBQ98b/7Ws
 fKH96+AF3zY+Jfr1mhDL/eTD/z7QE9SyhzTxiOiNyj4z1lmZ1i/3ADcLh36eBLnyO+ZxcLhu9TJ
 Pq9wc/GxQhsbeU9EeJg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX/KWl9MG3I/2t
 oIaSPZVNe8I862jIXapxTqTGoNC4OyTeLMFfy19XE/veBxtKa2S6cNDPHbGMHExNbclgYfx6Het
 djJlKCo6pt0agVp2NC9TxiXDohWAeKg=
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

Update the expectation on padding field for the GPU info query IOCTL
to match it with output only DEV_QUERY IOCTL.

Fixes: 1088d89e5515 ("drm/imagination/uapi: Add PowerVR driver UAPI")
Signed-off-by: Brajesh Gupta <brajesh.gupta@imgtec.com>
---
 include/uapi/drm/pvr_drm.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/uapi/drm/pvr_drm.h b/include/uapi/drm/pvr_drm.h
index e6e856282630..69c44bce18e5 100644
--- a/include/uapi/drm/pvr_drm.h
+++ b/include/uapi/drm/pvr_drm.h
@@ -141,7 +141,7 @@ struct drm_pvr_dev_query_gpu_info {
 	 */
 	__u32 num_phantoms;
 
-	/** @_padding_c: Reserved. This field must be zeroed. */
+	/** @_padding_c: Reserved. Will be zero on return. */
 	__u32 _padding_c;
 };
 

-- 
2.43.0

