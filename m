Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CF73606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 03:58:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g2eq4ycb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ux3PJcnT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1108B10E0C1;
	Mon, 30 Nov 2026 03:58:23 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CA1F810E0C1
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 03:58:11 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AU0krEk217011
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 03:58:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=G7XS2+/tmvypvMDSlw4swzZo
 qEbERm2ixD+cPF53TDw=; b=g2eq4ycbQ1zRCfJZobuCIoRmnIOPBKwxWbfqhB/y
 bpNQo53C2IwNfoda/znRPIv0DTN0w/TI3iKpD6WROenKcl+251VeqbwKaf2Y7WMO
 cPP6XBpELmJwh13kRALWGz75495BYyEorRzaMomkqd8eyuriCI0t0Rv2HNMZIZnP
 NYVpop0zqs6Q0prd3XDmmIsxdQnvigePYPJ6pLSF8CB3isHiHxyLVhbq/B+7czrw
 wM8KGxCsuGDLMuwSeBfpt++hrgp3gX4AyYwKAVvAGh5uBOfXCe0M05SC30HWJ6Gr
 VXgpyONDIUw2dFOt/j5zywPCfrBqhDexNi/AI3Fi8MyQzg==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r89cbkd-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 03:58:11 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id
 a92af1059eb24-16bc6f3fdb1so6629417c88.0
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 19:58:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796011091; x=1796615891;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=G7XS2+/tmvypvMDSlw4swzZoqEbERm2ixD+cPF53TDw=;
 b=Ux3PJcnTTBdyhm4OKPA7wcLnXwl9b8EfJnZEick1Wl3+m2tCVrfezVCUUT4DXKmEGa
 ajkjr9fg9cp8Y/vBWG1VLz49ukxvLmlL1w4w1xmWSxwn1OG3ldgXJgSrUZet7p+yVZgX
 DCz9inq/Mx9FsOtm3w4APYR7Vgy8oJz0/860STo8kCTGbAyDEVqIueLsNtvinoP1wYD+
 wASxqG6/RNu8VzHvMYopqLoiNbgoDCXKt1Zr4Itf4VFpS2jSPX/xyvjwb5g10/0XXe47
 YD99nPjednsLinEen0oIJ0OCKtiE7yHmySEwjY9PRz3HIC4/dXWhgnO8tGZtZYvH7sDH
 yolg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796011091; x=1796615891;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=G7XS2+/tmvypvMDSlw4swzZoqEbERm2ixD+cPF53TDw=;
 b=Z0gW1qnYhVHv0Kk05WGuGnWrSuZzlZz/5P9xdmtZM/mzIopdx9gHUuhAnp1jqvO5iM
 8T4X6WnTK0Gr0V7lbHBXp+SMRnH6CCk3Jwa7MthQNCmHU9JvX6l5CbU9HYXgmrRm+lOH
 ujvvqGrDrlL4GEDOpmiqzFXz1p9UpCILD0N8WKNymebdD4JwxRr2lrsV2pwssO7NkFBK
 8UhnFD+DKdsLLiU0Nv3pnrwDD0IHD4EJupSlN/3iPeFKFC0SWlbHUZyHyH9B5mNrplUw
 2jB8+lxod41KX1lIbcs4l/9X+lB4IYbBUtmGkZxVurbSehmzwPU3zfwDtlCoOZKkRMAt
 uBPA==
X-Forwarded-Encrypted: i=1;
 AL+hErHlGvhvEX9meaKYd9uE9EZtkeNpCR63ckfo8/AtjNP1dOKS9j/N0g7+GOliUZQM/nAtXfCfqDXtlSk=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8BaMc4ULar8z73rQmDMOIuNOh3pWu39r7RPtADOkeqDTfBP7bs
 54YskbdHyIHsGTJd0NCLuanF3XHjx17gUJAjrGXsBt7M209kDdKhzd5S7/lim3a5BIuthjjLwRU
 0Th7v4MniqH6tk4RUnmM9RLSlcsVBEORCeQFS1f9nM6Uu8+Ccx6mqZ659nhYtSdGPv/b52Is=
X-Gm-Gg: AZFdTZe9urJDteVqU86lTEd+RB1xoHqAwmU/FHtRkIz5vkR+S7X1OJNhYSvpJPuDaV2
 NPzIMT1U4bekWwOc5IM55CWLsWhkAVj/TqmVtGp7GZnhkGHFZbfy2fbpT+MVhO65BUYbXxexPLX
 R2rVKKFz7P3ifnsW7IOflCLqPWyphfOmfKqA2mCQ40UzgP8SBalxVcfvgd/NxlcpQi+Xu+/FzJv
 KleQiJAfFg/K5QqhFtQc6WeFRE+ntF1iEhGPQdFfRyJ6cfN1EGGqoi99BvPKd1JXysrWxie5Ua4
 rDMFgRCPPVC46jq1Y7s9U+6G/WMZ1sDH8jRGOx6qgH2ZPm24vNucEAVb8bnAI9PlcqOyikqrH9Q
 /QNmL5AQDgnk1e7MFjVASk9BeyYpHzcHDadf893+9RF3YCjU3m/6dOoDBaa2/UhNhpve0t7YXZL
 F8cDhPVA2zQ2q1VoaD
X-Received: by 2002:a05:701b:280c:b0:1b5:6441:a323 with SMTP id
 a92af1059eb24-1b56441a60fmr21127589c88.9.1796011090223; 
 Sun, 29 Nov 2026 19:58:10 -0800 (PST)
X-Received: by 2002:a05:701b:280c:b0:1b5:6441:a323 with SMTP id
 a92af1059eb24-1b56441a60fmr21127564c88.9.1796011089517; 
 Sun, 29 Nov 2026 19:58:09 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5568592adsm72008731c88.15.2026.11.29.19.58.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 19:58:09 -0800 (PST)
Date: Mon, 30 Nov 2026 11:58:04 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
 Amol Maheshwari <amahesh@qti.qualcomm.com>, Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@kernel.org,
 Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: Re: [PATCH v2] misc: fastrpc: fix context leak and hang on
 signal-interrupted invoke
Message-ID: <awz0TMG1-NdBWqyZ@QCOM-aGQu4IUr3Y>
References: <20260701-master-v2-1-566bf8b7bd16@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20260701-master-v2-1-566bf8b7bd16@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: wF7K_NJbfoPuF_pvbVV1lSPlh0K5MRB0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAxNSBTYWx0ZWRfXygXP5/BeTL+O
 PXG3jwXZZwQfzbZOqsTogjo2wEOgORvBfKg+/63DpRWKXPIr1ISbcFDj9Ry4GW1xH/ZEVTlghxA
 Xh6dfrtGmHiDaEvB8ud+c3a0pQv4zXM=
X-Authority-Analysis: v=2.4 cv=Eedd0/mC c=1 sm=1 tr=0 ts=6b0cf453 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=yMKP8dSb_V_plQyUy90A:9 a=CjuIK1q_8ugA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAxNSBTYWx0ZWRfX1R+3V84zZRpa
 GldDlDLGiTwR1sPAxYLLw4d1dZPpcop2Qu8O52Fdj2TARqkz/is2bEvBPkPt7kBZVfGTPXFBRVT
 dlYqAdjlr/nrncyY0JfDO0ipCueivJAbBUjCk6grDHXvdzAHZw/cvVdoK7Uws34/mySik6w6Yxx
 wVcIYFwFyrnHsi+mGnxcH3+7Oo4r0JlPQdeb6dtRyoncVWr6FgN2U8bh3+m1WebdG8osyiw0kcp
 oknX/bu0KvmBFLgQxbtIPwD6ioEWEfaO6vlADyTp3T+y8Txogyafszfo37//tW1mSmuXBlS2HAT
 Y1VMGDsAKl8nlpivDuRNyV6jbSrIUk7RQf4iX7zvjhQMr5++GwD+g1j+zM3yGk9qOGVGo0PX0j6
 oY4bQtscn+l32XhDFgWKMKtus6fpadsr6Vrf9mTzhxAqHp1akrMNhHoSW5jVMHygh37B6aY3IDm
 qrJbNyG6nkO/MLHj+qQ==
X-Proofpoint-GUID: wF7K_NJbfoPuF_pvbVV1lSPlh0K5MRB0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_01,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 spamscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300015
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Jul 01, 2026 at 01:41:25PM +0530, Anandu Krishnan E wrote:
> fastrpc invokes work by sending an RPC message to the DSP and blocking
> in wait_for_completion_interruptible() until the DSP responds. If a
> signal arrives during this wait, the syscall returns -ERESTARTSYS and
> the invoke context which holds the in-flight DMA buffers and
> completion state is left stranded in fl->pending.
> 
> On the next syscall attempt (either auto-restarted by the kernel via
> SA_RESTART or manually retried by user-space after EINTR), a fresh
> context is allocated and the RPC message is re-sent to the DSP. This
> has two consequences:
> 
>   - The original context leaks in fl->pending until the file is closed.
>   - The DSP receives a duplicate invocation. If the DSP was mid-way
>     through processing the first request and had issued a reverse RPC
>     call back to the host, the retry sends a new forward request
>     instead of the expected reverse-RPC response. The DSP thread
>     waiting for that response is never woken, causing a hang.
> 
> Fix this by saving the interrupted context to a new fl->interrupted
> list on -ERESTARTSYS. When the same thread retries the invoke with a
> matching sc, restore the context and jump directly to the wait,
> skipping context allocation and message re-send.
> 
> Three additional bugs are also fixed:
> 
> 1. fastrpc_context_save_interrupted() did not drop the extra kref that
>    fastrpc_invoke_send() took, so the worker's put only reached 1 and
>    the context was never freed.  Drop the reference in save_interrupted()
>    so the worker's put reaches 0 and triggers context_free.
> 
> 2. The bail path skipped context cleanup on -ETIMEDOUT, leaking the
>    context.  Remove the -ETIMEDOUT exception so timed-out contexts are
>    freed like any other error path.
> 
> 3. fastrpc_context_free() did not remove the context from fl->interrupted
>    before freeing it.  A context freed via a racing channel removal left
>    a dangling node in the list.  Add list_del_init() guarded by fl->lock
>    before releasing resources.
> 
> Also drain fl->interrupted on process exit, complete any sleeping
> contexts with -EPIPE and schedule put_wq to drop the worker ref when
> the rpmsg channel is removed, and add dev_warn() on TIMEOUT and
> ERESTARTSYS to aid post-mortem debugging.
> 
> Remove the obsolete invoke_interrupted_mmaps mechanism from
> fastrpc_channel_ctx; context resources are now kept alive through the
> context refcount rather than by migrating mmaps to a channel-level list.
> 
> Fixes: 387f625585d1 ("misc: fastrpc: handle interrupted contexts")
> Cc: stable@kernel.org
> Co-developed-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> Signed-off-by: Anandu Krishnan E <anandu.e@oss.qualcomm.com>

This causes a regression on Nord with stopping adsp, and I sent a patch[1]
fixing it.

root@qcom-armv8a:~# cat /proc/asound/cards
 0 [NORDRIDE       ]: nord - NORD-RIDE
                      NORD-RIDE
root@qcom-armv8a:~# echo stop > /sys/class/remoteproc/remoteproc1/state
[   69.280356] rcu: INFO: rcu_preempt detected stalls on CPUs/tasks:
[   69.286634] rcu:     6-...0: (1 GPs behind) idle=6fec/1/0x4000000000000000 softirq=1101/1102 fqs=1051
[   69.295836] rcu:     16-....: (5256 ticks this GP) idle=6b9c/1/0x4000000000000000 softirq=444/444 fqs=1051
[   69.305493] rcu:     (detected by 9, t=5259 jiffies, g=769, q=3680 ncpus=18)
[   69.312480] Sending NMI from CPU 9 to CPUs 6:
[   79.317699] After 10 seconds, these CPUS still haven't responded to the NMI: 6
[   79.325126] Sending NMI from CPU 9 to CPUs 16:
[   79.329707] NMI backtrace for cpu 16
[   79.329718] CPU: 16 UID: 0 PID: 965 Comm: adsprpcd Not tainted 7.4.0-rc4-next-20261127-00140-gff94c7cf1444 #14 PREEMPT(full)
[   79.329721] Hardware name: Qualcomm Technologies, Inc. SA8797P Ride (DT)
[   79.329721] pstate: 01400005 (nzcv daif +PAN -UAO -TCO +DIT -SSBS BTYPE=--)
[   79.329723] pc : queued_spin_lock_slowpath+0x248/0x340
[   79.329733] lr : _raw_spin_lock+0x5c/0x70
[   79.329734] sp : ffff80008555bbe0
[   79.329735] x29: ffff80008555bbe0 x28: ffff800083d35010 x27: ffff0008ada7ef00
[   79.329737] x26: 0000000000000000 x25: 0000000000000000 x24: ffff0008ada7ef4c
[   79.329739] x23: 0000000000000000 x22: ffff0008aad45b00 x21: ffff800083d35028
[   79.329740] x20: ffff0008aad45b74 x19: 00000000ffffffe0 x18: 0000000000000000
[   79.329742] x17: 0000000000000000 x16: ffffa854539ee710 x15: ffff800083d35200
[   79.329743] x14: ffff0008811e9080 x13: 0000000000000206 x12: ffff0008811e90a0
[   79.329745] x11: 00000000000000c0 x10: 074fe19dde1917a1 x9 : ffff0008aad45b76
[   79.329746] x8 : 0000000000000000 x7 : 0000000000000000 x6 : 0000000000000000
[   79.329747] x5 : 0000000000440000 x4 : ffff008fa85dbd40 x3 : ffff008fa85dbd40
[   79.329749] x2 : ffffa854544a9d40 x1 : 0000000000440101 x0 : ffff0008aad45b74
[   79.329750] Call trace:
[   79.329753]  queued_spin_lock_slowpath+0x248/0x340 (P)
[   79.329756]  fastrpc_internal_invoke+0xa8c/0x13e0 [fastrpc]
[   79.329764]  fastrpc_device_ioctl+0x6e8/0x10c0 [fastrpc]
[   79.329766]  __arm64_sys_ioctl+0xa4/0x100
[   79.329771]  invoke_syscall.constprop.0+0x40/0x100
[   79.329776]  el0_svc_common.constprop.0+0x38/0xe0
[   79.329777]  do_el0_svc+0x1c/0x28
[   79.329779]  el0_svc+0x38/0x1d0
[   79.329783]  el0t_64_sync_handler+0xa0/0xe4
[   79.329785]  el0t_64_sync+0x198/0x19c
[   79.493951] rcu: rcu_preempt kthread starved for 2542 jiffies! g769 f0x0 RCU_GP_DOING_FQS(6) ->state=R ->cpu=4
[   79.504231] rcu:     Unless rcu_preempt kthread gets sufficient CPU time, OOM is now expected behavior.
[   79.513615] rcu: RCU grace-period kthread stack dump:
[   79.518819] task:rcu_preempt     state:I stack:0     pid:16    tgid:16    ppid:2      task_flags:0x208040 flags:0x00000010
[   79.530163] Call trace:
[   79.532694]  __switch_to+0xfc/0x1e0 (T)
[   79.536656]  __schedule+0x3dc/0xe20
[   79.540250]  schedule+0x34/0xdc
[   79.543489]  schedule_timeout+0x80/0x104
[   79.547540]  rcu_gp_fqs_loop+0x10c/0x450
[   79.551586]  rcu_gp_kthread+0x108/0x128
[   79.555537]  kthread+0x10c/0x120
[   79.558869]  ret_from_fork+0x10/0x20
[   79.562567] rcu: Stack dump where RCU GP kthread last ran:
[   79.568216] Sending NMI from CPU 9 to CPUs 4:
[   79.572757] NMI backtrace for cpu 4
[   79.572770] CPU: 4 UID: 0 PID: 0 Comm: swapper/4 Not tainted 7.4.0-rc4-next-20261127-00140-gff94c7cf1444 #14 PREEMPT(full)
[   79.572774] Hardware name: Qualcomm Technologies, Inc. SA8797P Ride (DT)
[   79.572776] pstate: 61400005 (nZCv daif +PAN -UAO -TCO +DIT -SSBS BTYPE=--)
[   79.572780] pc : cpuidle_enter_state+0xb0/0x380
[   79.572792] lr : cpuidle_enter_state+0xa8/0x380
[   79.572794] sp : ffff8000801a3d90
[   79.572795] x29: ffff8000801a3d90 x28: 0000000000000000 x27: 0000000000000000
[   79.572800] x26: 0000001286e2f8d2 x25: 0000000000000000 x24: 0000000000000000
[   79.572803] x23: 0000000000000001 x22: ffff000884942080 x21: ffff008fa84a17f8
[   79.572806] x20: 0000000000000001 x19: 0000001286e7cf05 x18: 0000000000000000
[   79.572809] x17: 0000000000000005 x16: ffffa854539ee4e0 x15: ffff008fa84a1b34
[   79.572812] x14: ffff008fa84a1870 x13: 0000000000000000 x12: 0000000000000002
[   79.572815] x11: ffff008fa84a1b30 x10: 0000000000000001 x9 : 0000000000000001
[   79.572818] x8 : ffff000884811438 x7 : ffff583b53ffa000 x6 : 0000000017f84251
[   79.572821] x5 : 00ffffffffffffff x4 : 0000000000000015 x3 : 000000000106cd38
[   79.572824] x2 : ffff583b53ffa000 x1 : ffff008fa84a2f80 x0 : 0000000000000000
[   79.572827] Call trace:
[   79.572829]  cpuidle_enter_state+0xb0/0x380 (P)
[   79.572832]  cpuidle_enter+0x34/0x48
[   79.572841]  do_idle+0x148/0x300
[   79.572847]  cpu_startup_entry+0x34/0x40
[   79.572849]  secondary_start_kernel+0x13c/0x15c
[   79.572857]  __secondary_switched+0xc0/0xc4

Shawn

[1] https://lore.kernel.org/all/20261130035246.4119744-1-shengchao.guo@oss.qualcomm.com/
