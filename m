Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 474F8606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 09:52:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hvidmvap;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YoAYKXMq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7EF1F10E226;
	Tue, 15 Dec 2026 09:52:04 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E12FC10E226
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 09:51:52 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF7cuJn3917746
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 09:51:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 D+cf8wSl+50ZSojSKY+tB/++yFlgMcFfxyPeTWA5Ous=; b=Hvidmvap1IZsbWRF
 bjFcawVJ9BzpaMCyRtZE0rvIS4pTwrPk9PRjnEkgN1n0l0LX5vHgfWUDHpdGgSW2
 /FxJtbGXPL3KqXY0eLiFnkVY1XVo660EuEfF9i9qId4OlqTZ7uSkTCT4MVbzKRN8
 plJt79OGpweQDfsUF1KC4JV9qHpBa7QfLBf2tjIj+aChZKeaHHzdEUTvQpXVwT+L
 3LW5DLWg1+onNf3E2Wr6FyH7E9ZBDqJyrTVus+uwjdf/9jz7iuk/4+QrtPLt88rL
 JxaSuznG8LhhFQWA8HHmMe1TmIr9l0tSdVVWGsz2UUJxk0mo1UwZtdDc49cSaqbw
 5DcRxg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgrmbf-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 09:51:51 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-55eafd730b4so724261cf.3
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 01:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797328311; x=1797933111;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=D+cf8wSl+50ZSojSKY+tB/++yFlgMcFfxyPeTWA5Ous=;
 b=YoAYKXMq/9Mv2YMRaj1prNw9fgNLN/Hsad4hbAKf6blhyQ4oADRGOpUHUR+nIzzdLN
 NeQR8JSt/Fo9Mz8wQHUrOSdnlTj0MAcwRKiaW4DAGbSCalCD+ZUHWtqHmCh1a6O1Y8Kc
 9uuk3XsxWnAPJ7ItHZg5Xtodk+S3dyvJc/wAuh2aVyEFyXUgJCLzPsFSObeiHW6kM1+H
 Vmz8JCdD09AhI8MhpdjU798UoFvCWoaLBRtYFuPl496tXW758ctHaYcYf1w+tUdjuT7g
 aMU4OXn+k/YWN8miuqyP/86pOO1GS9jMrrM25FFrPkoCTm0HXlod9DSXn/PnTNmmun6m
 dy6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797328311; x=1797933111;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=D+cf8wSl+50ZSojSKY+tB/++yFlgMcFfxyPeTWA5Ous=;
 b=g45egGzfSCQv82VLOno8GYY5VvbRFnTlxYymH55c0xMLtve7qr3aDZG00nbREAFC4q
 IbnnKh2lwyXObLmCr+bVM1xDCbK7liAkqKQkCUd7MR7ZDFmRWJ0BxFcDmIxlTdddWZlu
 Be3t+VsOUNg+Dmf3dlim7lonmeCYAVWRQv7XUURQMkxgCfejFQdEOzuuQIapSuop4L7K
 fkjMo8Ft8Iw1Bpr1gVmomdAWf6V4Y5tiiaThF8tPj+soXHHry0XTN3FsQX1Ph0i2yKQf
 bc223A+BAWNXNhuZSY6sZmYeMpVStcNTO/ntUX6AhtkFbEk6Y1tjs5xrFSTnQFaW+//s
 8M3w==
X-Forwarded-Encrypted: i=1;
 AL+hErGdXlClSpbcxpuKKWQSI+xT66Y35bBVt60k/5JSYuUiBHaLkMNbKoyrZ4y7UFAJX5n+LPWhU0uC8ek=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9x9sJ/sDGi6M37QJ5saFdGqCQs4QAhQDR6hy9o2LChTTskxBGp
 hbgv1LI/orFwd+K8EgO+KgYU9Ra8KiItMECJPSdms9m3RdSJy5YGvUcOotJXg4+4nl8/AJ55Ej3
 lXP4IPat0eN3PrFKYqc8PvBzHRjDE2smupImQkwEDt1aI1jjg1Du4cDuHtktTkX5mjxRy+vw=
X-Gm-Gg: AZFdTZeVoLTWMb02tRWe8WD0cQuSursKd8uug46EWduEiqZGJyWQYpIZWTx/l0lVfE8
 RPYxRBbmtw4lAROIC98c6faY30ko+Ijsn/B29e/cGDGwcGST9M5vL2E8y5kWq9jYYAWAspFd0Cl
 TLqkeBtDvjwiSTUxRRtwGKOKWg6KhJfQdoTJeWhFHmC4bLtaRm/yEL7gO2zcyJxT9H8DSQSlLTe
 2TJviENqJXGvjUa83vLoVC6Ral2W08A+IceJOi8CDk2TNwME5Ng6q39MCJQyxEM+rsFcWzF38oh
 0GzlRdk7MoqJ5HRdwaffglzrpBvJl8L5RFDgv+uvrbIBVsvJfQ7qCKyRjL20X75J/v7xBfnzVso
 Jv5G+4BiAKucdzBckJ8fbyErC9VNaisMnIUVi0+d09vG74jFF8oYHg4P535BGUxVqnEyJSAo=
X-Received: by 2002:a05:622a:7390:b0:560:370d:1426 with SMTP id
 d75a77b69052e-560370d1628mr1689681cf.3.1797328311269; 
 Tue, 15 Dec 2026 01:51:51 -0800 (PST)
X-Received: by 2002:a05:622a:7390:b0:560:370d:1426 with SMTP id
 d75a77b69052e-560370d1628mr1689231cf.3.1797328310622; 
 Tue, 15 Dec 2026 01:51:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c56578d48e5sm38287066b.74.2026.12.15.01.51.48
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 01:51:49 -0800 (PST)
Message-ID: <9a38c0f7-c238-4563-bd30-c3fcf8102153@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:51:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/msm/adreno: skip duplicate debugfs_init on unified
 debugfs root
To: devopenm@proton.me, Rob Clark <robin.clark@oss.qualcomm.com>,
 Sean Paul <sean@poorly.run>, Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar
 <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org
References: <20261214-b4-adreno-debugfs-dup-v1-1-0884deeac6b1@proton.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-b4-adreno-debugfs-dup-v1-1-0884deeac6b1@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 71H3q3tp_E8Xhth0Rl-Pnqjhj9ovvcVQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOSBTYWx0ZWRfX/SkckRh7RqsF
 HGssv+J3FoLUBxRmN5jYzwwQaPmXRUoBRibeyetY3s1KlT9kv62u0TgMSyhN41HPL9DSYfzXm/R
 PK4e2Kii6+plhKmARDxJU2m8GKlqvAU=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b210db7 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=qORhRPawmhYCLg-kTQEA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOSBTYWx0ZWRfX+ZQAtAioc/kq
 qaN1GuJcMPr18FpAFvO7XdMTBFlAR8+k6/F2Zq531FMRIjZtzhGqKF5Ue9sw8tR4c5+5t/J8tFz
 6plkhFlbF33GYXo06zS+DKrEHC4vCEik6vGw6OsSgZTRU6lxiQND41qqBeGKX2iaL/vWLuIPZRV
 mC9raL6Q0q9hpFUUPSFHBVNNvGjiEaboB+yZ0FcumK3KBGxJ/eNeOi0BW/EFiHmh3bGCrJBipDg
 pRvbAzh9+9bZsg6M6XxErko7d56Emnq2qPv06Uso2Nt0OBOCF+h/+AHGa8xMK8AH2diVUnlXXUF
 Whl73wsAXee2pE5G44N0MQn1kzaa+tGvC9goK6G7cr25fA29esv+p3wcs+KR3b5Zm08yntSBbd5
 ua/J7muDWenpziveeEPpG0sexN07EJ27BdpSxtqcEavmrUEPgbeU2IKbXvCQrWS/xsazU/0HEjz
 aSu7rqVZ61m+D/e1j2Q==
X-Proofpoint-ORIG-GUID: 71H3q3tp_E8Xhth0Rl-Pnqjhj9ovvcVQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150039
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 12:15 PM, Devon Openheim via B4 Relay wrote:
> From: Devon Openheim <devopenm@proton.me>
> 
> Since DRM unified minor->debugfs_root to point to dev->debugfs_root,
> dev->primary->debugfs_root and dev->render->debugfs_root reference the
> same dentry.
> 
> Calling gpu->funcs->debugfs_init() unconditionally for both
> dev->primary and dev->render causes duplicate debugfs file creation
> warnings (e.g. pfp, me, meq, roq, reset) during probe on Adreno GPUs.
> 
> Skip the dev->render debugfs_init() call when dev->render is NULL or
> shares the same debugfs_root as dev->primary.
> 
> Signed-off-by: Devon Openheim <devopenm@proton.me>
> ---

This is fixed on -next already

Konrad
