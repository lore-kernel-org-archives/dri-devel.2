Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65B4A606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 20:16:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZOMxSAaj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KQJuibXf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C9BD510EC70;
	Mon, 14 Dec 2026 20:16:10 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0A17D10EC85
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 20:15:58 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEK9Kue2003672
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 20:15:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=hQlXqb74EkW
 bgghjEFphY4qGGMIlZwCzslzwyY67ahg=; b=ZOMxSAajIk72JU2ILXaEJegMRzV
 rzvCFn07lrKiih29HDpViw3nNXCCYnbUu3r8xsPqG/Nhkc7+povN/bbQReaqwgjO
 7Aixl1taaymsFSroxWqin2tMsqx6ETdM7+u609rd+VGrOuXsqHIS7TeYTlJnpRHc
 luBrt1HXCBgHim1BBJXmVRNdaCTJ5AO6blHG4Iuiy1/PX5/PY2E6xfXXb7tTsVWk
 4ppwQy0BnF6FfPEfHFHQTpqMbFAsTe6qQ798ar8tSNXxQYvCSdcI6yIWWG++0/9v
 Gz7sN89wulot+TS1ks38d7QVS3C5OuXmc07VdeJIomAWfkMF7RZoM6HIK7A==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxpju26-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 20:15:57 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b42ebf632cso2646903a91.2
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 12:15:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797279357; x=1797884157;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hQlXqb74EkWbgghjEFphY4qGGMIlZwCzslzwyY67ahg=;
 b=KQJuibXf5kOjC2aeymimrzJPvnP4QvJaSdhF3y7weL+7WIJCj3QEOqu4RHYt05AXmy
 JKdcsk4pHrb5YaFZlDOOlNz9qCFAyyti7kGuM2eAQulX8gN+6JYma9rUsqS1vCpa3L2F
 8avI0jkGZ2+ZYcuWZxkSIYrxHmHmnaZ47ER3CXq7z1JWWcIfpM4VUyPlAeBgPM570CJb
 jatDXxP/2NvvFGe3EmUDZrEnGKg7BmSppoQX/3KYwqOWHwq0q1EMkGhRWo8AaOXK1ABo
 5kkgbX7tJmqfnzC3kd8IYCR7X8ZXzIcGEuVjWgk2+rnX5K5NHn5Fm4lWh8gIOBbc1/HW
 Q5og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797279357; x=1797884157;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=hQlXqb74EkWbgghjEFphY4qGGMIlZwCzslzwyY67ahg=;
 b=J2oIpR2ZVqqEHYonRIUAa1K4DX7w4+67Qsoe20ChxuMEL0pz16ZY28aNZt8FDDg5tO
 PYEf8e3EZGfJKSOeJOskFQFTmoCLgGNqxHH+QL1oUbzO9AcfHt0kX652u/6srunlt/Sy
 e/e1Rq0U85VE4Yyvhbva0jTHI5g9METoer7Xnu8c9XVmzLrc85GKvhCvxh8C7T33wcc6
 geRZ8dTxZDH3S/+sFYNAT5K7M/CJAM0tsu3tpU7lVVTC4KJRovvuDSHIRJROpkGwiJBB
 /tKl8VTe1SGNajuyj7SA0/5IaqvrmmjG5VC8uuwk+Z3QqPUQHgjpeM08mx0BAKIC/PLW
 3+hg==
X-Gm-Message-State: AB4q+uEqcFhuce8xWGdtZJPZhO6LGZ8RXpmL5MW0D997Ve7TTrjvMKkZ
 ZH02HEOCmDffOfWrRvjgmTK3amwYAYBZnmDmyKg+5Pk5dy+Nz/Qtlwg6kQNq/uQ+Db0s/oiW9Dh
 27QpCn5ZJ/jN3JnlxXgBQXQsP9yB1rCPo/2S98MoJVumhSK27Y8f/nQ+5/YKnU13Ni74I7zRH5l
 ryZ54=
X-Gm-Gg: AZFdTZfOrT2z247uQZWE1NngP4EXDL9kc2UeUEumTy03g6qw/STZZXzlCMNvLGlRFit
 SQ9z6HojawuG+d845IZas8RDiB/UG0g8Grz45+HSvQFB5bZatHNJX9go7zeQKDlRnleOhgK5R/r
 9qKi6sIb39WGUupP8cbRd9TlWPH85cp2t7CaH/YALla+X07KvtA9wAS5v7GWyRkHO1nDXFoqTQi
 RMtN4NQHpoSjC6QYOj34UYdXpMnKPZVZd9D/JS+yEapkiKwCP9uR/I2/ED/LGK6HNHmH1PGhmfI
 ye2wf9/4kh7hN/RHqiXUn9JIux348us7DYxph08DwNMdm4U08RwYGJz2Xt8lqmTlKNeZ/B8/4pL
 cJpqEySY1sUkNx5StuR3ZcjbCiEqO//vYl8bm4jk3YwNCmD9M/D5p+0wvU0XSzTQhm2T30uex2T
 ObxrKr8Ckd5xGZtuSrotmxh5+iiC6p9PW9oLKLsQukrGzR6uyq5SVgTGwPqMUC
X-Received: by 2002:a17:90b:3944:b0:3ad:3e8:12 with SMTP id
 98e67ed59e1d1-3b9314c8fadmr69963a91.48.1797279356866; 
 Mon, 14 Dec 2026 12:15:56 -0800 (PST)
X-Received: by 2002:a17:90b:3944:b0:3ad:3e8:12 with SMTP id
 98e67ed59e1d1-3b9314c8fadmr69947a91.48.1797279356405; 
 Mon, 14 Dec 2026 12:15:56 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b92b61f468sm1366910a91.11.2026.12.14.12.15.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 12:15:56 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Daniel Almeida <daniel.almeida@kernel.org>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>,
 linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK),
 linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK), 
 linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v4 2/7] dma-buf: Add some cleanup
Date: Mon, 14 Dec 2026 12:15:37 -0800
Message-ID: <20261214201546.1569466-3-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214201546.1569466-1-robin.clark@oss.qualcomm.com>
References: <20261214201546.1569466-1-robin.clark@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfX5cTncKmjRgLb
 h+2pdlZoqVNIcJZeTvV8394X6c8M7+rdJsc+hbAzAcEtuWi4XA8AGYkda/xH0mMrXDHIhrFOC2K
 4yIsKN4pMj44RwNqgCORGsM0/PK09C0Olr1Gux3UUQvVjQtByJ/nYwdfVe3tlIoFDiSZ7rxxeOb
 h7S86SlNwMtg/LezIJTsc5MC6FSNsCQMI2WpknhIoNQRzg7u/UDCIQLcNpVgDMufQlbuxGFX+TU
 KU2OvyZwY0weCbWz6oeFL33AyFFUtfbKtIkrE+vdY4QQ/f2BfcpBh7+hT2posE415z60N5N9/PV
 ujnx7QooIaGV2723PYlk1A1Dry867rgUM47G0uX9badbbPIUoRv69EsNFapSiEM1ZmNYm4vn1sF
 YhFuOsht6HyuVu6/8AEPHjgIJ7oXTHhn+g/GLXac4zz0gDuYG3h+rHAwbc9q4UbM4OkGMtusv2S
 8grkkBH0/n8wf1CoS5Q==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b204e7d cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=VOolQKjqcHa52rGnd3QA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: MSUOO_AcjeYR3AzneU37M0De90n0XAGC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfX06aCxr0sgK0h
 /mYYtfd216i2gszK1U1i+QmJFe/i6mAmkGnqZc8opYsAwWyt1rAP3/z1o1P5C0lrufOpoz+vN8q
 ZmGaLTfzGbVbz9L6ofV/IlvUx28RFW4=
X-Proofpoint-GUID: MSUOO_AcjeYR3AzneU37M0De90n0XAGC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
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

So we can use __free(dma_buf) for automatically dropping a dmabuf
reference when it goes out of scope.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
---
 include/linux/dma-buf.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/include/linux/dma-buf.h b/include/linux/dma-buf.h
index d15b2b31d3c9..16c026524578 100644
--- a/include/linux/dma-buf.h
+++ b/include/linux/dma-buf.h
@@ -571,6 +571,8 @@ void dma_buf_fd_install(struct dma_buf *dmabuf, int fd);
 struct dma_buf *dma_buf_get(int fd);
 void dma_buf_put(struct dma_buf *dmabuf);
 
+DEFINE_FREE(dma_buf, struct dma_buf *, if (!IS_ERR_OR_NULL(_T)) dma_buf_put(_T))
+
 struct sg_table *dma_buf_map_attachment(struct dma_buf_attachment *,
 					enum dma_data_direction);
 void dma_buf_unmap_attachment(struct dma_buf_attachment *, struct sg_table *,
-- 
2.56.1

