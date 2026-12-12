Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D96B606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 21:31:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g0oE62ha;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FZZ03Kf/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 71E3E10E3C4;
	Sat, 12 Dec 2026 21:31:05 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CB4FC10E3C4
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 21:30:53 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BCKVw6U734213
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 21:30:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 7OpmNdCMmu7tlMoet4JK9rLsgE6Aq3R69IjYihC9TVQ=; b=g0oE62haiSoG/hUb
 C0dI4Ty3gsBO+dL6WiNWLS5cqNzwnaQkRAQPYj9lhLHibSSEe/CqPoKKe/4IWkVb
 t4mpH50qGfDYNOwEzkoAVJfEQ00eZaAzfm+lrQvl9xUK2LU9e7e9DlurWauqYy/Y
 UY7MdTKm8XMn6v72i9tJFf6YPmm8rFHHlL42Fy5EQqIjJ8gCydcTudOq6xUm732X
 yUQVHB754hA/X6c8j7uxFp5FyN/0d+NoQfeBNDVvWSwfkmXOsyGjvGaIakSx/wxO
 MjlQ5/YZ0rugCeNoyBbxgwLS+9ogkmMe9kRj5jTsulIm9SXQqvLIO058wn7x5QVB
 VZ9DkQ==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykt1fns-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 21:30:53 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id
 a92af1059eb24-1b5d5f0e191so1508737c88.0
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 13:30:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797111052; x=1797715852;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=7OpmNdCMmu7tlMoet4JK9rLsgE6Aq3R69IjYihC9TVQ=;
 b=FZZ03Kf/O9hOD4i4HF1cneTXecxJStTTyAuVaivRARxAcw8BiCvpaAQRXEVrbmXtsj
 8qyffIfkqOIN8Dpg0HFwu83wcB5ZiRBDi6J5EM4fYrIIwuhsvSXNXK8i+7jEZ8iJNLu5
 oaRA4QAnCgwTe8Py2ybEHwNvFSAoOPswPHcvSNxLhKAvi9eR7AwJI0kbQDLYavseSYhF
 gGIUkX3kT6YQxJmHM3URNFku/KbRldpEkM+Sgz7Bo4UdyogWjG8Fj5qd4wSmyuKO8kaL
 Rq8PVZw6Q0cuESq4M1CpBXiOGStYCostB+QqIJ5SfHDSnvpLgB/c0bHlAgLhmZj4Knz9
 y4LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797111052; x=1797715852;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7OpmNdCMmu7tlMoet4JK9rLsgE6Aq3R69IjYihC9TVQ=;
 b=WJOVnzuFSSrwSaWBkCIQPPF5+kdjpcqW7F4NrgtkzxAg+7xfDbj4wdSU9yhSzCWfjQ
 Y2E6V2ObmvDhFeLm2oZbjdAn0Bq3z5QNCo63WbtmwgOYfhdrbUQBPCZNC2c6RE+btmgO
 mTo4+he2gW0IXdXAYO2xMko79gFsDHikQumRNJICjUcUJCz3OpK4gWBJmrWu4PefuG27
 PwPTSmHCbeNwviXA95bJvmGbEPfLYkQH6yPregysrjYK3pBKsv63ikyDkwNasNR74GPl
 bLgUEQYM2LBUNW87uY3noZmPaNmEwjoDKmLCaF7lcNqTDQDqjLX7QwNhNdduTQWJW02s
 SZJg==
X-Gm-Message-State: APuU4Z+SSzLsOijEQGDI9/07qYVzavSX6fbC/ecovDL2bq8i3lZwEY2R
 usfPiO1xCr2Us1n0kSZVnz/6qaaCN+AheKyZAJtk0s4cQQUqYNeXQ3c9qqRhcePdktDEi5ICEnX
 sUs3mQNnnLH6d2kA7+og2ulrki7QYVmDK049OpWDpFbCYkIDdUv3eDpWd+ZyJXchdWpKt0c4=
X-Gm-Gg: AZFdTZfZhdxL01dPWS39tQy7jyIo/cds5JmghHRL+or/6faQYveX0HgejAf4ES/Gr0i
 pbX6dny58ZdE4FgrcbSgo8a5MKnt0QXEJz2SzxAXkAjgvBmDUHhBcQgXf8tX50QKcN21rla1yEi
 vsUD1ePYTPis2lnyVdL9sJ2cYohbBtsKEY6lgv/NDK5fRb0+RenbbZX/fqhjg9gSnwdWnRb2ZcS
 N00xqp8Ucp5LbxpINaKjo93s3Rqt/j/kwNw1O6OguTJL/5ipfV1Yd68WH0zzrmXF4f3T5iooOkk
 RRfRqEW/c0GOJkv+GZdwQTnocoN1QDnL7m9qsluGHLpMPUQ+8RIAeFigQd8ocX/ckhkhVr1xa84
 BGuDysOCjxI3Q/u99X5zIuytISpjdCZO2sfQnNtYryMjVppWlsi0cg38MmvuIPEAUrhnVSbqiWb
 6ArfvEfFSZKX8Rfq5vYVVnQaI=
X-Received: by 2002:a05:7022:b198:20b0:143:3c9f:10a6 with SMTP id
 a92af1059eb24-1b621a3cd69mr1702377c88.4.1797111052500; 
 Sat, 12 Dec 2026 13:30:52 -0800 (PST)
X-Received: by 2002:a05:7022:b198:20b0:143:3c9f:10a6 with SMTP id
 a92af1059eb24-1b621a3cd69mr1702365c88.4.1797111052001; 
 Sat, 12 Dec 2026 13:30:52 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b62212227dsm9519486c88.4.2026.12.12.13.30.51
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 12 Dec 2026 13:30:51 -0800 (PST)
Message-ID: <a6b7ddb8-49e9-49d4-8d57-de7985258e31@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 14:30:50 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH drm-misc-fixes] accel/qaic: Use
 dma_buf_{map,unmap}_attachment_unlocked()
To: Li Sheng <wirsbf@gmail.com>, carl.vanderlip@oss.qualcomm.com,
 ogabbay@kernel.org
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261206031632.531961-1-wirsbf@gmail.com>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <20261206031632.531961-1-wirsbf@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Zs14uN7G c=1 sm=1 tr=0 ts=6b1dbd0d cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=pNuz0br_H15m1eeQ-OUA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA4NSBTYWx0ZWRfX86l4+sj7Rv1a
 vSeZA5Nrj5YQq5TcO4Kh+6hOMpag3lFhwWtpp7HYr6Hhkk9w8cOzfNxIGT+ToyR/J8Uh7fplHDC
 P9na9eg8kcwrZDV6Z8w1WCKTwsY1RImZzycBeEqEiNwxDNK+67JMxl9jItachBwpPSyGKWUXEiF
 t49VxPUIpLew0UVaK4oBQFSPxw4CcodEWNP08zs/3ucIbgo+bXXbekj+qjniKiJLKNjP0UqGEuH
 Pp2oKPfvSv5vnIvylzDS8C023jjefAMzGWJvqgtSjmGfOI+bdb2rrBA7wd8wNpvmNTeQcu6NykA
 1D0KHccMwcBs1X28jHxb9DAVFb1l3cR85qcbGRxN3xSefXMse+YP3uKtc5np/DkFOBVpa/hNH1a
 vlOXXZmbmhyhzRGe1qoVgPlXGC36+zpryTBRjbiQfwY9L9Iep5BSHuFJH4umcx7Vw7s0s/vH6UN
 RKQhI1JgLhpXPiVDEjg==
X-Proofpoint-GUID: agafmJ_y96nso0C6-n1D4MkTi0_lqjWV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA4NSBTYWx0ZWRfX5QlHmrfo9UYZ
 waPpxeQA69iXxuj49tpvDWbhnIvkF/ZmTusLHS0ooz77Yw1o2vRSyMshFf9DKgR3ZDKA8DA0crR
 0dcTtut+Ap2QYOhXdp8/7+PPUdC+n+s=
X-Proofpoint-ORIG-GUID: agafmJ_y96nso0C6-n1D4MkTi0_lqjWV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120085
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

On 12/5/2026 8:16 PM, Li Sheng wrote:
> qaic_prepare_import_bo() and qaic_unprepare_import_bo() call
> dma_buf_map_attachment() and dma_buf_unmap_attachment() without holding
> the dma_buf reservation lock. Since commit 47e982d5195d ("dma-buf: Move
> dma_buf_map_attachment() to dynamic locking specification"), both helpers
> assert dma_resv_assert_held(attach->dmabuf->resv). Calling them unlocked
> triggers lockdep warnings and risks racing with dynamic dma-buf exporters
> during buffer migration or teardown.
> 
> All callers (qaic_attach_slice_bo_ioctl(), qaic_detach_slice_bo_ioctl(),
> and release_dbc()) execute in sleepable context without holding spinlocks
> or the dma_buf reservation lock. Switch both call sites to
> dma_buf_map_attachment_unlocked() and dma_buf_unmap_attachment_unlocked().
> 
> Compile-tested only (no QAIC hardware available).
> 
> Fixes: ff13be830333 ("accel/qaic: Add datapath")
> Cc: stable@vger.kernel.org
> Signed-off-by: Li Sheng <wirsbf@gmail.com>
This is a duplicate of [PATCH v2] accel/qaic: hold dma_resv lock when 
mapping imported buffers

-Jeff
