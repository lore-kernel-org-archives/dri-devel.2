Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ABE8606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 21:41:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y1t7RQqG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MkT4ztH2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9B8AF10E658;
	Sat, 12 Dec 2026 21:41:40 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A621B10E658
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 21:41:29 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BCIaQKd864555
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 21:41:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 9/wB3CXrB6fldfc7nV+DEXps7rgjDUyHsD8PIBgpkKk=; b=Y1t7RQqG/dspTIbM
 ctNFNOR3KiAr8RS/mmqXMQNOILYdPrdt27Qg11Im+96ES0MnA5ttALhhtaK2m4hK
 28DjH6JH/vVpUDXXOeam2y8RALRoEmgqBouwM8vY+58bfaPWzrjaCDRTLrz+O6XM
 JxyExcqoNL4xGn9Xx7QZZnXk3xX2XbRrtqNs5dGSKnFrXYOw/Oyf/CHXTqi5UlPM
 JH6v2Q90YikzLPg3DH/3eJMZjcxgqQt1UmvK8IqHFlOizKU4Z6wAZMvwuMgeWlwn
 iYisat3B9/NVFYI27+nnM7fXAaA7r9cI++WRZHtzq6mPVjAJKoeaFst9a0QedFvJ
 w1abog==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykv9gjr-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 21:41:29 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-30bcb065bfdso2798764eec.0
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 13:41:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797111688; x=1797716488;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=9/wB3CXrB6fldfc7nV+DEXps7rgjDUyHsD8PIBgpkKk=;
 b=MkT4ztH2b0ytlCn6J9tDYCjLCKNziU7tPeiyl+7z27Nwzg+h3lASur4xJX5T4Sa4Ni
 15S//+2AVGp43ey0zDfEvkWZvO06srdgTb9MAtWNUDHY4ahTM8dRkwzy2FnG7U24DFGN
 Sy8NO5H7G5OzlgVn/IeZc605ElWeroobGcET1UUY9L6Z8rwbhtr8pC1iPktIrE/Ym2+c
 F18cNXwNa28UWijPhNy5ViMazYvJXPLP8991fD0ezoy25x92PWd7/+8hdvThr/vZRh9w
 iRpPIai3awVoRHMiDwbzvE7jfhltGmVLweocdNbR4YWrx6LexvWJYu9Pf7gBdIw4g6ec
 3VuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797111688; x=1797716488;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9/wB3CXrB6fldfc7nV+DEXps7rgjDUyHsD8PIBgpkKk=;
 b=VmUNJF2nAgK8plXcQfxKHb1Ix9iUJbzQ3RDB9vEXGOslZOZPNkQHt1ExzP83QBMJkU
 /dHtLFGyI2CGzfsgURh1XGVMohWhVeqXAE0Tkn9J97VUuywh0aLHg3VtYDYmbPQzIxJz
 mF5eNrALlIamTIeL00j0+PadIXzaT8VQJ8txEupFf+ioQ7MIJIT69eyDWoKY60IwmFOj
 PG+Och5acDnf71Tx4ft78rHzSlWiHG5olmmSrXl6XWa0SU1+tniRIw8t768HFU1wv7VS
 0fGjGxGDe1TrWXxIa4MiIBHnOnwSOi0spT8uIvtyTFC0DdyOCgnbULf9vXKra1rXtNn5
 6f2g==
X-Forwarded-Encrypted: i=1;
 AL+hErEBvgeXA1RamI+DXjcM9G0aY3/fKmAReAibdG0yZvVM83j9c9E/K82QxVTExJYuX4qi3qD0v9ZqQk8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHN2xNGawKWdLml3IWbNdXz+ngM86Xxy95tO5t/0mPbqKwr6Hnb
 1EP6LzZ8dYSO0y/eR16aBhj52x6r7t0dV1mHgYYwHIRAdqWFGOGKSf67rhSAXrE76pn8g9iLJQV
 49fhyKYRuZ8k4j89we2dvbEAz+1w5PyDlpTE9Z3RdpIEWpArga1mNjF33jaZwNSGuryI+J+Q=
X-Gm-Gg: AZFdTZd5C+dL2qfBhaB0XyusFpNkTVcuRnBcG68IAfI6+rMguMuttaeUPaZp8vwFMDr
 Ivbg7F6K5jtkIQW2bLmoEsnvL/38eDZYbjHVfJX3whnwEvmBdy44dVl/FuTUqmLYEcLyFcvukyi
 144D++JH3N0PQpUQ11edPPZ1D82z47XbhJgx5g9a5cs8FfzbMtw0neSeKIwlvGozKWqC6v8DCj1
 pcKZOAvG5IFjLUjJhggaPZI5rjhQR2jajxck7UzPPcFIh00Y/kAV0VUIPUlmznYvyf8TP5iom1n
 NUJ3H1bh2adt/sfCtP9v7pKknwTJJwt6rPAt5y7ihMjEjMpPK33XRnWNNAvVBp+8E5gyZpjT2eg
 fhAbBpnOv7Ifkj2xrczkc3PGWQ/LwAVKqE4lJQP8F/Po3uX3+3D3He8aM91k3pwWsbGSAnIj8RP
 xnyE5R/BjArf6ALE+sCisyw1k=
X-Received: by 2002:a05:7300:80ce:b0:386:b7d0:adb3 with SMTP id
 5a478bee46e88-389f6452f4dmr2915703eec.30.1797111688431; 
 Sat, 12 Dec 2026 13:41:28 -0800 (PST)
X-Received: by 2002:a05:7300:80ce:b0:386:b7d0:adb3 with SMTP id
 5a478bee46e88-389f6452f4dmr2915682eec.30.1797111687875; 
 Sat, 12 Dec 2026 13:41:27 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f7702c4asm10787237eec.22.2026.12.12.13.41.26
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 12 Dec 2026 13:41:27 -0800 (PST)
Message-ID: <cefb3816-c935-44d6-81c1-4c0c73bc1a27@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 14:41:26 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] accel/qaic: hold dma_resv lock when mapping imported
 buffers
To: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>,
 Carl Vanderlip <carl.vanderlip@oss.qualcomm.com>
Cc: Oded Gabbay <ogabbay@kernel.org>, Sumit Semwal <sumit.semwal@linaro.org>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-media@vger.kernel.org,
 linaro-mm-sig@lists.linaro.org, linux-kernel@vger.kernel.org
References: <179620523445.1748.9890336734113660703@mail.zgclab.edu.cn>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <179620523445.1748.9890336734113660703@mail.zgclab.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA4NiBTYWx0ZWRfX/hS5Z/01keXa
 hZoOs8d92e7cR1Oq3VB+eXnjzEQzyesDibeZjOUmWD3qKzW/6Qvwq43cKlMRP/woo5a+0mFq1dU
 e13MC/YuQ+y/ADpqzBKSkrvNVDa6CLs=
X-Authority-Analysis: v=2.4 cv=c/8+0h9l c=1 sm=1 tr=0 ts=6b1dbf89 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=8oOGF9vb3mp8QmWEN_QA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: Xj5dBeeXPXPEkhJM7ybGwzANTb8hbWwf
X-Proofpoint-GUID: Xj5dBeeXPXPEkhJM7ybGwzANTb8hbWwf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA4NiBTYWx0ZWRfX5eVA/B1nwo0G
 gL8/RQicxpRMymMUJA8PX1pTxgpTUmgKw05DXVbyFFUVYEha+iWych9U5kJ+rgo6Y0tD0z04Fgr
 M39SDSVoiGlM/TcZcK6SmdIo+bgTwr1tuvee3V2i+3X1H51zIKAhq881XASexdj5byKpW2PJLTJ
 rQii2gmGjO3PJb6d1fTWb8wXL4msjCT6bXIE2L/rjZl36hSaPnQ+Slj+rPV1PLMSBOSSA3BZe56
 zJlJmI5m86ZH25PC9+moDtsyfWbMrnaUQE+YAbE9iin5Jkkaq4lqBTu5cSBuxoh46jLDohIOBnq
 WIJiKP/13Yo1m9FaXNCP5uDSIFQ0ABVy1XxMTesMYlQ+N5l4++jJKuTZgRnRt8gJ2ZCRinhwiOB
 pQLnB5MGNppgyXvEvqGWbhJSYclfmBW5psmeqi99SNWq0nWkHoQaf+NaN/jf8uTWqNe1zXgRqLQ
 iPTXqP7Ju80mfBARwqg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120086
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

On 12/2/2026 2:53 AM, Haoran Wang wrote:
> qaic_prepare_import_bo() maps an imported dma-buf with
> dma_buf_map_attachment() and qaic_unprepare_import_bo() unmaps it with
> dma_buf_unmap_attachment().  Those are the locked variants: the dma-buf
> locking convention requires importers to hold the buffer's reservation
> lock when calling them, and both assert it via dma_resv_assert_held(),
> i.e. lockdep_assert_held() on attach->dmabuf->resv.
> 
> qaic calls both without holding the reservation lock, so on a
> lockdep-enabled kernel every slice attach/detach against an imported
> buffer trips the lockdep assertion (a WARNING with a backtrace).
> 
> Use the dedicated dma_buf_map_attachment_unlocked() and
> dma_buf_unmap_attachment_unlocked() helpers, which take the reservation
> lock around the map and unmap calls.
> 
> Fixes: ff13be830333 ("accel/qaic: Add datapath")
> Signed-off-by: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
Applied to drm-misc-fixes

-Jeff
