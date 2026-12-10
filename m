Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E104606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 14:47:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n+zBKDuU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LQAsbxO1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8CB2610E948;
	Thu, 10 Dec 2026 14:47:12 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 42EFC10E948
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 14:47:01 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BAD6BHh3749601
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 14:47:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=ifklJpDv1ttZy3P4QHtW1tqy
 YG39bir1bstlWNdqWrY=; b=n+zBKDuUeM/Pfgx43xOAT5xK1ajaYAxWRGE8aCzM
 sd7aKEVw3zvF6jUUTTirVBslu7GCioJNAhRaX+nOABPCGgFf/GA145ftDKu4NMrK
 FnGiP2Ci/ligheKMqkZMl4h1qATsx5eKQkFcZlquKKPAH6d/ksBq+X4JxjhLFhAK
 1y6u+UjtD8KTUrEADrNntV1RjMWKSTNDgh6NcmLV4hH/sKO62Y57kbtFFn7BkPAU
 OueoYyoz3QvWAB0bCgMdctpfj7MCeQ77bY9jlZPezvKsy4YmCpcv0OgKuUhvTb74
 g8dgJwqOzfb3VgCBq3lZgaB8mXmf1JRNKXYNWrYsAp1iCw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnphn4a-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 14:47:00 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b60de2726bso832083a91.3
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 06:47:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796914019; x=1797518819;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ifklJpDv1ttZy3P4QHtW1tqyYG39bir1bstlWNdqWrY=;
 b=LQAsbxO1wG2ymWcpBd8xMqoIKcSZ8Ap5+bmZ+d2J3elCS/7lAZMyjzC+tfHtuNaQUe
 uWaEZOhO6ehvj7d1grjZwYBjKDLk9PCQRTYvYHYW+eV1uCy/u9BJTtMmqbMcaNV4Wlfl
 0RxtO/vqD50jr3Xt4YCuy10rzXV60iVm+5hfO228WVubgh7+9Vtaw92K2+3eqAhWryTW
 DRloNKYlRGJh985IyHc7l7bQcXzQGop1QEtYE665kmQtgY0tnDib6VBJYz+ItIjS6q9R
 gOwFgUcbyOAur2IEnJkO/22mfpDcMb/g4b12I0Gny1y/bB0eP464uBMPIl/JAdgXjgjk
 UvWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796914019; x=1797518819;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ifklJpDv1ttZy3P4QHtW1tqyYG39bir1bstlWNdqWrY=;
 b=OReQSqkCpHipUIJiPG2LvTE6T8ipQhK3MFurK97VWXmvjbVSZuPayHtN9A3r4C/aZC
 ih1vys0MAH7zlbufODdOoleVrl/jVkPjKjty82dwdusBDrTAMslwr8Uo+xKE6T7jfxj2
 SNNrCux2bwWMm/av4svCViveGjl+gieU1pS3IcEneWN9tuY+2DwXmaTOsqgHKy4XPm+U
 4WhLcDaImqqDnLftJ+26QV7RAR6D7rkQZeqEQSrBnW7weSA782ypEe9buu8rd4siZ/E7
 AsIu7uqdDiBi9iyyjg7GtA/KI5wQHrEXwqHrs2f/aFSBTeTW15gpq37v5oPXC8GkQoGW
 lcug==
X-Forwarded-Encrypted: i=1;
 AL+hErFsaQhjTdKHBDXB9WnfwTUgEh/IapEY2VVJIXCnI18gXtEarEFgVofRe9TSR0uKzRtJ+EI0gBCxG8Q=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGNpM073lGiRgGZmv7t60N52hpdVj1frVQFo455S4/9MqF3x7fd
 ZLrX75ZpLtIhRnGzG2yvpxxs3I23iIzHsG8EOw40P5YdCHK2vRpur32J+AkbBAfCNDkKbdYTaqO
 kOQF5QcEGvZRTrUclCVgq317c9P3zhpZP4OP9bhPmYyt+WU5jxYoPmEsks8smjYrMS02IiNA=
X-Gm-Gg: AZFdTZcy0t46J+nWj9q/8Gqw5NwJPvLqZoAubTO9QiOFAiDXrHuhFQ6hAp3Kmnooyaa
 nnf9DJR650vh6DKBdqfx7qCIeLrnskLu9jdSaXm8ML+yJ0uMdtgMbcWzLu0Afg69qs18LK09ABb
 iZfhRhBSjIN1RdoPEpZjXw8SgZz6tEobUS0rDOjvElqfnIHIHWphqYI+Si6WVwFKKbT9NGj6UP8
 uNMPkv+FKNerff7ZXM1yPr6PXiM96SaCJdNITkyTvovMwSvQuuZPANP0g48GZ2uCMbZOnU4DAH8
 e3ZFS+vyhL31T41rzgGpsS0c/5NDRjlooAPLU7kPAPHHkEWhNIS/WcBzzjolFNoW2ywaJEYPYsR
 DUCuo35r/De4U5PrEMv3bIEjkBkJ/nnWnrPGxALnG2rP70ZOgbzl7eJPAZbt9pNinM6frHrCMc4
 bG2/ta3spseijSFCw=
X-Received: by 2002:a17:90b:4acb:b0:3b5:9d6a:ff85 with SMTP id
 98e67ed59e1d1-3b86f5037f8mr6403493a91.60.1796914018902; 
 Thu, 10 Dec 2026 06:46:58 -0800 (PST)
X-Received: by 2002:a17:90b:4acb:b0:3b5:9d6a:ff85 with SMTP id
 98e67ed59e1d1-3b86f5037f8mr6403453a91.60.1796914018350; 
 Thu, 10 Dec 2026 06:46:58 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e4fcb54a48sm4080304b3a.53.2026.12.10.06.46.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 06:46:57 -0800 (PST)
Date: Thu, 10 Dec 2026 22:46:52 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Andrey Derkach <gabin278@gmail.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] misc: fastrpc: Keep compute-cb devices across channel
 removal
Message-ID: <axq7XNVnJUJFzsjK@QCOM-aGQu4IUr3Y>
References: <20261201084430.398721-1-shengchao.guo@oss.qualcomm.com>
 <20261209200535.4083406-1-gabin278@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209200535.4083406-1-gabin278@gmail.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1OCBTYWx0ZWRfX/nqwhodbStvC
 MMIyxrRAiqfdWJd9+vVKN8IL77g4+t0N5448tK0o6dlwVLM55CY6Y/7DMsU0gx6GYh1jmpQ6YAT
 YBKymgaMeXfjfKO/YtcLaAHZDrax1scshvCF/I5exmPysaoZJ4BOXUY+sgP5FSGyyuS6bqgEtrx
 P9BLNA6O3fYyVBcpGofBgwPOrIoTA10StXkl7WxuuENXb2LtamPFr8fOAe32tv6aGZ28zjzkLIx
 Xdd/XkEATMr63WU0u4neVJDqMMj2avrcSU8Dfv+Vs9+bPMGQ0hIGX5KwAQtlWhVZHXHZJaOlwc5
 eYIii25jN42cRasOSP5jL3tg1Y4FW7v+Or/Ek4OZbKzwX/HCTFV5Ikcdi8fq5GgPWT4xff/7v1/
 wK+YK6qGXE7gHK0e+lMD9Z5JfAxRAxOUDcV5x6+jq6cPvQz/qziy+sIXMveO9ooe2iNs/SggpVq
 oB4ZkqOMlZIZOkHDYKg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1OCBTYWx0ZWRfX77+AOoWGqGWH
 c7Nn3+3KPvivULeNQlOTbE56bgqCWsqSVVqJPqlXf/EQi2w1uM5nStDToC04WrcJdZm+rJVX2VB
 6iloV5Zj2bsEhA6gd60nqGnIlAFuWbo=
X-Proofpoint-ORIG-GUID: IplcG5PlSsA5xMszkY8OLoSajI2trBSa
X-Authority-Analysis: v=2.4 cv=QtbLTlyd c=1 sm=1 tr=0 ts=6b1abb64 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=1MYZmqk13_TOz4GYvY0A:9 a=CjuIK1q_8ugA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: IplcG5PlSsA5xMszkY8OLoSajI2trBSa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100058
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 10:05:35PM +0200, Andrey Derkach wrote:
> On Tue, Dec 01, 2026 at 04:44:30PM +0800, Shawn Guo wrote:
> > The memory of an exported dma-buf, of an invoke context and of the init,
> > map and mmap buffers of a fastrpc_user is allocated against a compute-cb
> > device. Userspace may release it only after the channel has been removed,
> > e.g. when a fastrpc daemon closes its dma-bufs in response to the remote
> > processor crashing, but fastrpc_rpmsg_remove() destroys the compute-cb
> > devices right away.
> 
> I hit the same on an SDM712 phone (Xiaomi Mi 9 SE), without an exported
> dma-buf. With "misc: fastrpc: drop the DSP-response reference on channel
> removal" (5cb8f2410bee in linux-next, Cc stable), an invoke that is in
> flight when the channel goes away no longer leaks its context, so the
> context and then its fastrpc_user are freed after the compute-cb devices
> are gone. Stopping the ADSP while a FastCV client waits in an invoke
> with dma-buf (system heap) arguments:
> 
>   cma: 151 pages are still in use, not freeing CMA region!
>   cma: 1024 pages are still in use, not freeing CMA region!
>   Unable to handle kernel paging request at virtual address fffeffff7fffffc0
>   Internal error: Oops: 0000000096000144 [#1]  SMP
>   CPU: 1 UID: 0 PID: 8249 Comm: fastcv-test Tainted: G           O        7.3.7-sdm670-gb65b5a2fdccf #9 PREEMPT
>   Hardware name: Xiaomi Mi 9 SE (DT)
>   pc : dcache_inval_poc_nosync+0x28/0x54
>   lr : arch_sync_dma_for_cpu+0x2c/0x38
>   Call trace:
>    dcache_inval_poc_nosync+0x28/0x54 (P)
>    dma_direct_unmap_sg+0x100/0x228
>    dma_unmap_sg_attrs+0x28/0x58
>    fastrpc_unmap_dma_buf+0x2c/0x38 [fastrpc]
>    dma_buf_unmap_attachment_unlocked+0x5c/0xb0
>    fastrpc_map_put+0xa8/0x190 [fastrpc]
>    fastrpc_user_put+0xd8/0x224 [fastrpc]
>    fastrpc_device_release+0x134/0x174 [fastrpc]
>    __fput+0xf8/0x2dc
>    ____fput+0x14/0x20
>    task_work_run+0xa8/0xc8
>    do_exit+0x1f4/0x7d8
>    do_group_exit+0x70/0x98
>    get_signal+0x524/0x558
>    arch_do_signal_or_restart+0xa4/0x13e4
>    exit_to_user_mode_loop+0x78/0x14c
>    el0_svc+0x78/0x94
>    el0t_64_sync_handler+0x68/0xdc
>    el0t_64_sync+0x198/0x19c
> 
> The same test without that patch doesn't oops: the context keeps its
> reference, and the user and its maps leak instead.
> 
> This was on 7.3.7 with the five fixes from "misc: fastrpc: fixes for
> v7.4" (all but 6/6) and "misc: fastrpc: make put_work scheduling
> lock-free" backported. I couldn't test your patch, as that tree doesn't
> have the fastrpc_cb_devices_create() rework it is based on.
> 
> As the channel removal patch is going to stable, it looks like this one
> has to go there with it.

Agreed. It isn't only exposed by that patch, though: an exported dma-buf
held across a remoteproc restart is enough, which is how I hit it on
Nord. I'll add Fixes and Cc stable in v2.

Shawn
