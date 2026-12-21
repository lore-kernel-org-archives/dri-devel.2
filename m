Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57B3A606A335
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 10:39:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c3L6ou9Z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RdoNvSd9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C013610F517;
	Mon, 21 Dec 2026 10:39:23 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6CB9D10F52D
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 10:39:12 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL9nfgJ1058921
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 10:39:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 oz/O2fnxz0zOUaTH6ck6cqwGBsgu1k61DNMxLeheFRQ=; b=c3L6ou9ZL/y4XCat
 vd6Y4TVrzWy2R+o3QjQVKuLbNRMR/6sIHikukfrCpp9Y7zdPQ4lx6XN0+bAEmzcg
 Y/V9uDBPG0kDqFfo9NNf54c1/z5gr/WPTqVF+Jvcgoje3nVndMKjpqMM9g/G3eFV
 uehngO/fG9Pv9nafcQjQPTBbZb6Mhe4fNFRFYWZSndezzjsnqrfI2xUTJNVwnUIP
 QPGvb5eIp+cgrzG8/sPaK5Dj4PF3PmioXprfvjn1UsLQOGqilqZqjdPIMnkPsUcU
 5pHeGIggGYGbITUvn5bFOnvIMccdba2/j6EPzo9UbioWNRK2nLCB8WY6I+E6qR43
 hW2LNA==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq0vx8ddv-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 10:39:11 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-9248f737ee2so679866d6.3
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 02:39:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797849551; x=1798454351;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=oz/O2fnxz0zOUaTH6ck6cqwGBsgu1k61DNMxLeheFRQ=;
 b=RdoNvSd9a0KHkeRzeVzUhHAAPuQPb6oD18+eIXrMpjdyq4js2si6TU9zG01uePd8me
 4AY5u9tmPJRzFzqDuDqGgjsW9zU5i0ou21VIZXc0VKuMddhce3n/aVAaiYRmVGqPc5dl
 8ZQbHMt9as9NfzkwccVSQWDOs+thyYT9jN2Pb4jZmciPTg98xDji+7Su/1P28jiAwE3N
 vXR9et8RC/eLYnjRe6+CHqjLT+MiBQGR4P6AFN3CY/K40sr+1tmxiN2RypBd6AAu5Jl9
 trYSQbFz+fbzI0lV37Em76Xy92W8dg9+R22oCdk8dxgX7xrwmX85rskrlQQBN5o5t7j7
 W6oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797849551; x=1798454351;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oz/O2fnxz0zOUaTH6ck6cqwGBsgu1k61DNMxLeheFRQ=;
 b=FwwhrTd/9aCYnIDv/ZMv8dHXqD1UcXOB8mQdKN4EzLxrd0lBJVCcOA+z0Xck3NsbaV
 GzDaUiA6XuH1zFChlCrsq38Kre26n01kjBmkTQJqrmWr0WwF13hgz2A59HelyrxqhjF+
 Gsj4qUUKqymSODf/ZGIofdNMycPKl6/wEq8oNe8dzfFlaNXUnAeRYsbO0NpiqoU8hyhE
 eZHDpMmCKuLwVY43ELbF+KU2kRKegnL6eBo0brPzwEhGfumHhmdPHo9G5PJ4k2UNwNWg
 u0d2e8qzAw4PE6thXbpxDTu3YOYh6DjISYt1ovkBHwJX72jbMn03HZnwdv7OXDhOXx84
 gcwA==
X-Forwarded-Encrypted: i=1;
 AL+hErE1mHwUW6cWkzyXBCcjM51elFg6JDg1g6yBTAa+BXUtiKNM2n54PnB2/jd90FKgDFg4XPnoWEmQH/M=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEaOAoLy+jpIfNNgJ45qoU3UlMMoFX+OTwINIiIZJkoNocQzASx
 bjdMjYjZImIa6o3YwK5RnKHQh953b7zKqSxq/faHG5TA/kYcCUutzZDrGhpzKBBlk6eu8M4WGx0
 jv2vAUL6QxsVdUq3Sh0PC9d6LltONe+vhrSRJ7JLbIk6uLVa2SYCGL2yTCfi/UZd93L7F/4s=
X-Gm-Gg: AZFdTZdBZHFXRoU0g4hJTl7FBqpfB+bK809r0gJEJfVFx4fLW9tAMMmX9tgpnrvddCe
 EXpwFl07Nw34UHMpK/6wiklS0fTR49KyR+nH2CFq3hVYiSf0RPrpWYPXWbswDwWbLnooU0UWkF0
 EAFJZ7maQDsY1EBKTA2+l0WfZ4BzBfZmaEXadk1jbXioS0lq1aWRCSlB27OKgJUg+Msz4aK5eep
 jP8ZCh7Jpys/2/hdvrgLDpkx3V6MLEJXoeUfz6cASh+HKFSFmPS+JIjTPE6qrku9LuZ8XiyvhHY
 MF1aZjH8zBHtf6qpD6RWWJGPWFLS1sNsTCVvyTZ9ctWWtr9isTKPyA9bpkMgimPaL461Lcf111E
 SDpECklj/DnHAbhZLSv/9Q750BL/rzPVJmgicZd6C4AHXK9arnsy+qOOdAEOC6j0M958aqvv6gx
 OvxwWKIA==
X-Received: by 2002:a05:622a:a911:b0:560:7b8d:15cb with SMTP id
 d75a77b69052e-5607b8d1892mr59737231cf.4.1797849550994; 
 Mon, 21 Dec 2026 02:39:10 -0800 (PST)
X-Received: by 2002:a05:622a:a911:b0:560:7b8d:15cb with SMTP id
 d75a77b69052e-5607b8d1892mr59736951cf.4.1797849550545; 
 Mon, 21 Dec 2026 02:39:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5f57c5sm160364266b.47.2026.12.21.02.39.07
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 02:39:09 -0800 (PST)
Message-ID: <1290a179-75f2-4269-94d9-f27dc39ce0a3@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:39:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/msm/a5xx: NULL hlsqregs after crashdumper free
To: Ziheng Wei <zihengw03@163.com>, Rob Clark <robin.clark@oss.qualcomm.com>, 
 Sean Paul <sean@poorly.run>, Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, stable@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261220093427.183398-1-zihengw03@163.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261220093427.183398-1-zihengw03@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfX8AJT5UuBktNx
 Y1pWEI8bPQctWJRglh2XOmaQK5vOhMfjmL0beY9c/BMCoknWXUOCXuQ6IHsminH0NLYVgbdh6Gf
 3BfboUT3nJaUqVzJbuy3MwhNILQry20=
X-Authority-Analysis: v=2.4 cv=a6qlZkSF c=1 sm=1 tr=0 ts=6b2901cf cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=Byx-y9mGAAAA:8 a=EUspDBNiAAAA:8 a=saiNxoTd3I62sVBXaX0A:9
 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-GUID: AW_ZVIvlbjNwjU1gqjpxV_peZQg4sMOv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfX1lDXlO4jtXwR
 7jfjxtgIjBu7E1Al3qujY4K5b+HxVe/IYcVCvkH3ycy9kwKOdLxeAbJO85YBite+l13l1cyPPG+
 vv+GR8AYz9owattY/apIK7ofzGKyEAHz8mcrTAOFtHTnoQz1U5Fm8+qE103P9AWmYokCXlqn90C
 Wj2rswf+jh1f3Vs9pwuH96EL2boMLRJ+3BBMfuc5wKJ2IFVAFIOrZFEnEGTQjJQOnOz6Z8eAOLK
 DTC+Nv2dw6s87zqxtm1lk0A7gStHki6+nVovfOJ0v4GVPFC+kc7gsy7IOSgxraugJkXJ/edKKAU
 Szd38ubGaFdz/z+DGX8uZ6/5VH19eoByi1GTuWjfWDmWmgjVWyv1XRPvGUUkIheg6X6DtwlJWDN
 XuJXFQqPB6gV/T0YMCrYLKFy4Ubr/TwfhLEVgcrvpu7MpcP0ZLibp8xkOcW6ElBTHvyos4PIAsM
 Ijk0p1sdrJZf7QtGz9Q==
X-Proofpoint-ORIG-GUID: AW_ZVIvlbjNwjU1gqjpxV_peZQg4sMOv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210027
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
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/20/26 10:34 AM, Ziheng Wei wrote:
> a5xx_gpu_state_get_hlsq_regs() allocates a5xx_state->hlsqregs and, if
> a5xx_crashdumper_run() fails, frees the buffer without clearing the
> pointer. a5xx_show() then treats the dangling pointer as valid, and
> a5xx_gpu_state_destroy() frees it again.
> 
> Set hlsqregs to NULL after the error-path kfree().
> 
> Fixes: 50f8d21863b9 ("drm/msm/adreno: Add a5xx specific registers for the GPU state")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
