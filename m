Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E35D7606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 02:11:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=evA85rCt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cBd8tbWP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 490BA10E10E;
	Tue,  1 Dec 2026 02:11:10 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5BD3010E10E
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 02:10:59 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B10WnEF3847353
 for <dri-devel@lists.freedesktop.org>; Tue, 1 Dec 2026 02:10:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 8S3Cgh/lcIPw/WVVZiOfptj2cwLbTLMgd1PDxNcNh5w=; b=evA85rCt7A787y+F
 VpORousXhm2qhDpKkfXvhtVreCskoYc7PZT17P3TgRpS/wlQl2EelH9DLw0sqdbL
 Q17m98fTqXICMKyeUT6Ie8YaAivZ0WLH611TVUIBPzNO5bEdX4XYmKypyblT+4F2
 0Bu0muzdd4Jr6uSNT5j8Iefddj+wQTr8wOafqL93BiICGumQtkdJcE5SEGY2cFMs
 vTG1vEqeaOTxzdHLRWpU241RciXTq/I2XRdjRTNua0QGM6SOyvSQlZHRrL1O7Daq
 7Sl3SExiqnD1df+N/MGx2fYtgFPbg7+ckShFaMZShCTGER+ToNaxbMXYGFP66Z+U
 wKHOMA==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793kjp8-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 02:10:58 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id
 a92af1059eb24-1b53bfc9534so4831379c88.0
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 18:10:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796091057; x=1796695857;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=8S3Cgh/lcIPw/WVVZiOfptj2cwLbTLMgd1PDxNcNh5w=;
 b=cBd8tbWPIQhZYpMy3eZMVpOt8wjmBM7XmyAUlPzCZWBSpGIaaIXmMNbkpWrUvTDanR
 vWGHcH98nNNT964TZ9ip67I9Mmk3i+ak1o2MPp5nSijTO63/OW9up1jWqCXkeLmMpe7i
 1i5aX9kvBRSK1xexeolgbyhzJFsVcFvE7LSbhipks6uvwGNbyeSUcGm8tyiztXKLrI8J
 dg1ExDOXj+UqE4pvfFvg28B6jhcsuNlTlufsUKn0mHJFTD6zPEQViKyXsoB7n3ZgUFmu
 xhDwyGltE9tXRMi0j7SPnldBaBnBX/oWeqvAoGj5p7xUmaqBbX2usHY86XBgSsvaRT09
 rwGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796091057; x=1796695857;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8S3Cgh/lcIPw/WVVZiOfptj2cwLbTLMgd1PDxNcNh5w=;
 b=H6uZCTWB6+FD5a3VyeIZwo5PIAsyKnVeVQvRbv01GFV1fFhsQDMP4YBEl7Dlf4PrHj
 Vek18r+aT+RCsx9c4y5SBC0/buhrKTQ9AkdZeH91n2cqFmzX7/onLPu/tS1W0VF1wZkk
 tsdGp4bZKEzUtWm6GQH5Mo+QqxFn1mTjdykDuOb3UgZN2p+ps+aATbRvG+kWoxFlKl0B
 mwoGjSz1jVGUfbWgSh+Nxv1CQdwra5bZscRlgNNFKBicltxg/MZS5nfWDIyIvkwUtm/H
 iO2/GxEddVDkwvn++dx3F2IxYK5gQIPEpoxV3eT7SzWquZGjs4Cn5V46vZeg9jJ1ZrzA
 Z6kw==
X-Forwarded-Encrypted: i=1;
 AL+hErHk414tLsyHeGQmuK4WmD3eVJ2PK+Ky3HLbiYtJZBQF+eKt7r/uErSB7X1hw2B8mGbpC5qvWcdJj0I=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+f2PgZCK5Z3ZPhhd6uYZQMx3xQd140ZRjW3mGRXKPLDfISLb6Q
 qki+0uLmMMWTnai2Gn6OT75SjqBAeIAiwBOt/1FI98dS4Jq8yHDbIfVhenrKs/G7mzGtEt6vpoH
 8l3xZ2VAT+VMJZMTFfrdegVFTpdzDKCNTuwxniiak+9aixdAplBJJ749dSrGC3f1bKJ3WsHU=
X-Gm-Gg: AZFdTZdNOSecWTatlzpBQ2rO1Uruea7cRl+6/OXVtMJ/AvoYKsqAs7BC2KjCsuCWlue
 yNRdIqJATfOuqkE21mI7RNY/bw+iR1EUGWExW9Vbk2dCCmiDUhptA/RSvrBUq/hUKjtwFP9zNpJ
 Amk+p4sHVt9s3yPIUtjMfZYP4hHM8syBRj5n1ulKm/rgy0DNxOdAg1IVOBSOSyob6swdYuobW7k
 wJeBYov+Fx1I5EjoFm/+VIvu4zXtjjCGosQsqKmVwgwyV5jm+Lzq+v35rLzkPyW8i1eww1tQJ0k
 Y7+K7jsCkSZjiJhdMjFyZ65TS746hsltl9kAhtP6YFiqMt1yEjkeuqurRzZLM7Y+eT6Da2ZFp94
 1keeiNECRWoqWgU1S8MyPnzVDBj49Zo7vrh7xNgcQrNJRDmqXoPfeeczh50gAhLZYCjLKi+ZW/t
 KT+tyyWZ2eyLAqbnECyoArttA=
X-Received: by 2002:a05:701b:450f:10b0:1b5:22fb:848d with SMTP id
 a92af1059eb24-1b56f87ae7cmr26575272c88.16.1796091057227; 
 Mon, 30 Nov 2026 18:10:57 -0800 (PST)
X-Received: by 2002:a05:701b:450f:10b0:1b5:22fb:848d with SMTP id
 a92af1059eb24-1b56f87ae7cmr26575253c88.16.1796091056720; 
 Mon, 30 Nov 2026 18:10:56 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5568592adsm78813762c88.15.2026.11.30.18.10.55
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 18:10:56 -0800 (PST)
Message-ID: <3c308428-58e9-46a0-9cc5-6d99870accbb@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 19:10:55 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] accel/qaic: hold the dma_resv lock when mapping imported
 buffers
To: Wang Haoran <wanghr2026@mail.zgclab.edu.cn>,
 carl.vanderlip@oss.qualcomm.com
Cc: ogabbay@kernel.org, sumit.semwal@linaro.org, christian.koenig@amd.com,
 phasta@kernel.org, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-media@vger.kernel.org,
 linaro-mm-sig@lists.linaro.org, linux-kernel@vger.kernel.org
References: <1795076088845-1-b103cfa7@mail.zgclab.edu.cn>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <1795076088845-1-b103cfa7@mail.zgclab.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwOCBTYWx0ZWRfX5VFNbREJPqRx
 GYTc+u8gnPSAiciHhIX/qplg4GXJxbHTfIUlA+OY+1i39HS1PmkSUl+Hcq9ZTb9inDsC15ZmiNr
 ZKlwz5qdoDz9zJWQobGeLdnqBF+J2EM=
X-Proofpoint-ORIG-GUID: OK56o5G5pqPrnT1iK9XzXy1VtCqd5kOO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwOCBTYWx0ZWRfX8os757nKV2Co
 FMNOfh80DL54EXyZj6DDB6VeQBuUUKMkAXNszOL8+umAdS9V0yArqeHdHjn2WIORUTZnkDMrsZb
 qBg0F6/KgVCD1I2TmiQsDeV+zMpEZpWzeKvOEFtbdEQZG6GRLmiWSXM+RZBQoQf7bK2vsdUG/3f
 9E9BrDQUlRmVK8k/WW6IFvuKwFe24K6l4CCWDDCPe0z/yWXGPnLN0KArLtA8kBM/JKnwMJ59FHB
 q/2MKjxPUxGq1QWD02DPhK/NfnSLrhO0pwz6vUX5eUSRgjWHlYkXZgIKTHTN9wFjVGgNVsUt2S4
 jy7rDVlsfVaVVhavSQaI5XL+9cxPrIRQzR8iEsJmnF/fUW4g8DX/1zWFP4EBdVZV9hVlmDCkIA3
 rKgt0EsN2NYSN1KiitOrzroM9vUquARnOISslvhzmQP+gcyGKnWledTjQk0KM3ppN4Bf+TdwBOH
 7JuSVrp2c45Z9PwSaag==
X-Proofpoint-GUID: OK56o5G5pqPrnT1iK9XzXy1VtCqd5kOO
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0e2cb2 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=UuN_9RbnIQ-5dlSAKtMA:9 a=QEXdDO2ut3YA:10 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010008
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/19/2026 1:14 AM, Wang Haoran wrote:
> qaic_prepare_import_bo() maps an imported dma-buf with
> dma_buf_map_attachment() and qaic_unprepare_import_bo() unmaps it with
> dma_buf_unmap_attachment().  Those are the locked variants: the dma-buf
> locking convention requires importers to hold the buffer's reservation
> lock when calling them, and both assert it via dma_resv_assert_held(),
> i.e. lockdep_assert_held() on attach->dmabuf->resv.
> 
> qaic calls both without holding the reservation lock, so on a
> lockdep-enabled kernel every slice attach/detach against an imported
> buffer trips the lockdep assertion (a WARNING with a backtrace).  The
> reservation lock also serializes the importer against the exporter
> moving or invalidating the buffer's backing storage for a dynamic
> attachment, so an unlocked map can race that move and use a stale
> sg_table.
> 
> Hold the reservation lock around the map and unmap calls, which is
> equivalent to the dedicated dma_buf_map_attachment_unlocked() and
> dma_buf_unmap_attachment_unlocked() helpers.
Why not use the unlocked() helpers in this instance?  Your proposal 
grabs the lock to call the function, and then immediately unlocks it. 
Seems like less effort to just use the helpers that you point out are 
equivalent to what you are doing.

-Jeff
