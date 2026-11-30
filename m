Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DFEE606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:11:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mf8IZrXo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WwNhZtUi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 887E010E761;
	Mon, 30 Nov 2026 08:10:52 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9794610E761
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:10:41 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AU7DmUd265338
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:10:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 AQn/ZX9hSYmtgu9T1Km8o2S9lNroS6eLW62MIHZROrc=; b=mf8IZrXoALy/fniV
 gKr4aQResKTtHwBmZmj7Ay0Yqax7G+Of5fdMfvf7xy9Qj3I/gh69DvUS3vhBWFpx
 onsBr0Ley2MeZdQvS7QUEXp7ZUYMA0oE40thOG1gX1lFcB6W7OGgn/VIpsdbBIoX
 qz09Q+kKNveC5fCAdHrebH897hFVHK7xJJ7NAQeR/omSVY7VBoTgM72JS9UmUxXC
 GmtnFYwOvZOFqVGt9LbRKJ7bz6sCD2BCxtEV+t4LWhhVpooI18ysI+l/IyQ5jyu1
 BZiUkESbaBCT+2SfoIFNtiGF5zVlKvHRfNp7ml27B+TQPtCSdRpLK/WY5OvTICl6
 G7gNqQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com
 [209.85.210.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrg6mw-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:10:41 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id
 d2e1a72fcca58-8a073778890so7584514b3a.1
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 00:10:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796026240; x=1796631040;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=AQn/ZX9hSYmtgu9T1Km8o2S9lNroS6eLW62MIHZROrc=;
 b=WwNhZtUilQm9TpeAkTZImqgHz5VZUOVKZlc90nknqvi7PyMMrkaJu/Ys0ulf9YH4hT
 w/XergdFJwojOiVciwzNRdDbONIG72RAEdda3lQegFqLVhJH5O0twE8hIL7nkyUpSSQU
 9QRMRPwjI6j0lxMB4akJZ7u6B5eGTTtO304K0TOwHjGkdUdp0JCB8rrgeMuzX7RP/LYl
 AJAQsT/9Z+g0OzuZFszcEYcwGgOlCAnYEV9Ta/MGAu1s1gnExnIw0MC8zhWI6QMg59Ok
 CNhRTiuBzV857FVNZ0qMaZ8Y/uKXmRCAHZDZsgvi4CorVfhSBh0p/xDgfojuWbaMbomM
 4G4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796026240; x=1796631040;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AQn/ZX9hSYmtgu9T1Km8o2S9lNroS6eLW62MIHZROrc=;
 b=LRS+M3Df/F5CuV/lN7ZaVCEYdoH/Jwxjh6EXok4C/v7erbpuT4ArKMEFPDqmnGyiqy
 24nGPch3ckrb+lYBt7de22hz/GcMbSKMInQC1DXeFZu0xzREuUM5kQj+JQ5JIpeK37wL
 mSp2p3uF8FJ/JSIP7Z6+0IwE8liPhED5AZggsfpVDYhBEwDCKjXtjtIQ1nVhm/LhW9Y6
 kZWYc1Gy0Yetar/YHhlMwPYi9snF6CHv/Ucavx0mO69Aqd6zyTF129CamRknSI7I0t+E
 QtjMYzCl+YY/llnlOjipknxUSoyRNpOjBrABVzHaLTBSJAdHO2uj2t7J/N0DsZk55QkW
 Zu0Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFxGnpgQ3TBuo5nwNXINP2ORGTY3VVi+c625u3Z6GDACPygGuoyM7u0lUsxurVm4dYLsFNZCp5OR8Y=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8iTPKmHwbxxoWqbYocb/qSzeXwtL/KjLHv6KMWEHKp5SMDvhll
 Dr4x1//o7OZV/O8Y37xZMu/m5DY4V/CEh+qFd6wk+MsIfW60VKTGn1nIGxMSOZTRKp1fgKQRTuZ
 Zw4924G7FStvU0rw+p5SxJu4sMZHA448TKWngBwVwr8E2qkwVfc+SUbUkzWAXt5vOYvVptV4=
X-Gm-Gg: AZFdTZdWjPAQght6KQKpiuNmVHPUn5Ze64o1Y1nwRCbVhdRFKoGsx8nXAtGG9i1kJGX
 jYvdgixR3x2KNx8vhv6Wk7FTirs8ARQJ3YMWUdmOHMZqDrmemJB34aTWy8w9SDjoSIXLz4v6ua5
 I3zaRwxwPoSjUsGZyT8Iv8p78D7W0pL42VibvZ179TgZR7NG02tytxnyk3A/4+IsEnsWAvVjbD5
 Y0ZpDgqVMpL/JFFQJzHwgzxKOcxRbCns8KQ0B54+NTmhwyo28dDydzD8TAq8EzCojCjwoOiDiqB
 Z9Z/9A9mhiriLr1cvQI1m5i7e/O4PNzDVpi8XZcTgPaSuzof6NUcUqQ1vFfV7RjSrNbe8rRFWu6
 ZRw6HPEqNqhcLmQVATXn/W3lyiHwlKyquqN9swBT/jV+8DL8hjd3ZgERtTDLBUVhf050hCIUW+B
 x/Ng==
X-Received: by 2002:a05:6a00:368d:b0:8b0:5457:9477 with SMTP id
 d2e1a72fcca58-8c876739fb1mr29997086b3a.0.1796026240269; 
 Mon, 30 Nov 2026 00:10:40 -0800 (PST)
X-Received: by 2002:a05:6a00:368d:b0:8b0:5457:9477 with SMTP id
 d2e1a72fcca58-8c876739fb1mr29997070b3a.0.1796026239812; 
 Mon, 30 Nov 2026 00:10:39 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c86d821637sm17631033b3a.0.2026.11.30.00.10.36
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 00:10:39 -0800 (PST)
Message-ID: <bc85a7b5-887b-43e6-b929-ea7ffafb153c@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:40:35 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] misc: fastrpc: fix self-deadlock in fastrpc_notify_users()
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
 Srinivas Kandagatla <srini@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261130035246.4119744-1-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261130035246.4119744-1-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfX5AqLfpi8iR1l
 5H6G2amrHFxdHhhryMNhxe62csuPfJALYejOFaMwfLaN4H9lRzRyH2Nu6I6Kq8jdTmZBtU6bQw3
 JJ1XLABfdnTFT9XgxngSk5EcvKpbWyNzxmIDlSq/ND2TBwQ4FQGKpXgCY4OnVvwN5hKA+V9c5AP
 Wkpyq9OARFhH8PF3idcClkXN3XY1hP3wT4TOzZAAMZU2VjtyHMsEkIDg6RF7uQEqG2mK5SWEdlx
 oMoBIo/nRjUdO6LdIjpVUIKL5oUujTASHNVhUlgSfY/FuDPhlrrvwwrSe55X2pjNQsm2FE/ywwY
 isTevVHpOEiiAghKWxqLYdUT4dFfPWNvOVjje9UOfam2Rx0TTWj291Y1WFgZlUcT5iNFNmVIt+e
 Od7y6yR9EGkNUQBrcGgmtCGrEJM1Is0DlSmYzO1lkwzS3Okqglo/LrdxdZblv+k6i6yRxCJnIUW
 DNJ7SRPZTJhzN+TVRfA==
X-Proofpoint-ORIG-GUID: 9nDmh1p5Tmw8XYox98Wl4eVpfXQrijA4
X-Proofpoint-GUID: 9nDmh1p5Tmw8XYox98Wl4eVpfXQrijA4
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d2f81 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=g--68duIi62PeIg6pEMA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfX6prb+4sjbgg1
 oUTLWbhof9CvrJenNV/tfw2w63prL6yfa/rv2MyoxzyCAAqFbGQr2GeicXIqY8hVdsqdWM5DAjf
 oj0wDt+7wC/FNsQOG7RrY1XdwzO95Hs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300032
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 30-11-2026 09:22, Shawn Guo wrote:
> fastrpc_notify_users() holds user->lock while it walks the pending and
> interrupted lists, and calls fastrpc_context_schedule_put_work() for
> each context. That helper takes ctx->fl->lock, which is the same lock,
> so the CPU spins on a lock it already holds. Since the caller,
> fastrpc_rpmsg_remove(), also holds cctx->lock with interrupts disabled,
> the CPU is stuck with IRQs off. Any invoker woken by the preceding
> complete() then spins on fl->lock as well.
> 
> This is hit on every remoteproc stop of a DSP with an active fastrpc
> user, e.g. on Nord Ride:
> 
>   echo stop > /sys/class/remoteproc/remoteproc1/state
>   rcu: INFO: rcu_preempt detected stalls on CPUs/tasks:
>   ...
>   Call trace:
>    queued_spin_lock_slowpath+0x248/0x340 (P)
>    fastrpc_internal_invoke+0xa8c/0x13e0 [fastrpc]
>    fastrpc_device_ioctl+0x6e8/0x10c0 [fastrpc]
> 
> Add __fastrpc_context_schedule_put_work() for callers that already
> hold fl->lock, and use it in fastrpc_notify_users().
> 
> Fixes: 3f645f6884b5 ("misc: fastrpc: fix context leak and hang on signal-interrupted invoke")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

I believe this[1] addresses the same issue, can you have a look at this?

[1]
https://lore.kernel.org/all/20261127-fix-put-work-irq-deadlock-v1-1-3aa66fe4f2c9@oss.qualcomm.com/
