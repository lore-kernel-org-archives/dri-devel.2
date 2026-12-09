Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D279B606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 02:11:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lhGW8QJ0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RCICWZgA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3AA9A10EBB8;
	Wed,  9 Dec 2026 02:11:16 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6EE9310EBB8
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 02:11:04 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8KkMBW3770232
 for <dri-devel@lists.freedesktop.org>; Wed, 9 Dec 2026 02:11:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=liMVXtTwbvI/XGt+3p6J6E6V
 17Hfj7cGAc8oUFJ67aA=; b=lhGW8QJ0YrA8uoeqqc4TdrRAyzkApJjaZD+O1kE1
 uFV/eGfvNykExelDZQNQtOCgKSwL9p0vYuxSWPGK+PgM0z8eduDYEESnsLOFB4WT
 QmsuQSqpmyr4K9eg4ReZ7erHm0FGBHolUjsLN2ah7/iMDOj8WPuNPiXkUjB0XFzL
 LsTM2rcqlzyF2MXIkFT8Xnneb5x3VbnyO+aJjFua/P6ooh/MnH9auGibUPUv9aRp
 qmoNB2WaiTUA+i5EB+Fl4Pi7rYHfPzN6yxWxNAw51zwOgZttd7nHl5LqtobbhCEs
 cKKr8UFWR5CHvqA2CPcBfdXsNqX2wPK9YqSpkhFAA4w/hQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeres96r9-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 02:11:03 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-341eff9e381so867461eec.1
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 18:11:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796782263; x=1797387063;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=liMVXtTwbvI/XGt+3p6J6E6V17Hfj7cGAc8oUFJ67aA=;
 b=RCICWZgAqdW0juJXVmPRGN8CwF8ldOZ09jFhueN1yY/0S+qufvS7W51tOzfoRG01Yo
 uJLP+T6nPuDnO7Dwpb70KumOm0Au1R4z4MjGtpriDcoD6MkLp+Jq7KZTIS5hHyT++1+H
 VIu8t6YIqvVSLjS8KE2aP5Fm/+CC7U+HRuFx90JxVf6qqIy/Ob4jnL9n97r0CHoKdIWl
 NSRtvPcGqrs7/Opnns9JeMVgnLAquv2vP146t45hRe4/OoRv8bZtDA20744ieTuX1yfz
 CUM1jlXpxDmbf730FFX+oIg31DdL1Aec3+eMZjZrqu9KBQC4lZF2170EmbCzqoyMJkW1
 jL9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796782263; x=1797387063;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=liMVXtTwbvI/XGt+3p6J6E6V17Hfj7cGAc8oUFJ67aA=;
 b=is0P/YA7yHAXY9Rkmt/TanjUSY4+ZhfkqjAA7PZ9WoqOY0qJxzdmMyX0mcJwkmCQuJ
 1+LT6tOGWSAoqbnHo5IDKhtFFZ1Ercb1So3Csd8JrxSSJ1b9yH3MM0JmnFOjtfO7ltIx
 VeC2AbBb69YC+uTRgogjoft1laDBmn+V/vkMIxqK82omi7/Q2Ia8P3Yprog7lWlvuEFc
 djV24K0+2LoG5veCWogDaiZuNLjdS2VC30hzupn9ZyT1IGAlCrCu969iUMwgR806AYrr
 D/jTQ9chWdkJWdvD4/nW7xr9/8jW+ntE+M+n0Sa05OnTarbTRMtCERr5LxCRFt6VYNWN
 h/PQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEXRU+bu/bXpZf0Tis9WwebHRDeQD7rrPPcK7xwV6PJVatRyGIS+4olWEBRDwqB3cP0JKFUt3v/klA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGw9qB/tuZTVfilBxU08SLa305+rRNSf3i8vzi7GQiYRkWdXkHc
 UC/SAzuCq7GpVt0RoR/8PuBwpxrSt9vCzbng6iiIE/sFtoXItGNozVgGzoVCXQIIWZ+ddPbTHz2
 kcCSkuOZ3AhVi5axcSb4tbxAdccO/lT+xxcUUnONuHBs/S0R7NJvsdjhAC1H3lhCUnWiv6Oo=
X-Gm-Gg: AZFdTZcqkFyFpRYks7TvhLsXUORQQ/nL7ooE4zLG+rMV3GnJPpH3xXzxjz5rm1zSXvJ
 E0Kv/J8FZTPQa6SxGzbMQ3Kzbzs83pPuBFDP1yeje0d7RTG1d7rGCFiAmf3eHSIvMvr+6H5EIbf
 CZAb5senvm3nAnr8zZOAYVM1pYW4JcBsqBedWW93GNNONw7wsXs12mbVPm2a35WBgfkenbITs5f
 d8JKCefHgdF6x5L3UdAFrXmIUZ5OsMWEtptYRiyFYuYzDxGWgwQYvDyYnCqXYUh5PJS7BCVKbGT
 pbd5eL4Dpwk3NAVJmYeYHtYGJf+CQD17N+1XfPFlnjlx4o4HXcs3PQ0/RrmKzfGjjYRRK3H22+1
 o/FlL8yee7ttbxaxMCjpGSg9N4z8mGmm7yohH2vRk1zf8+O42FMnW5sK3JoBx67O0xfevzJlsGr
 jDq6w50G/QYUKwNw==
X-Received: by 2002:a05:7300:e9c7:20b0:387:702a:f166 with SMTP id
 5a478bee46e88-389bc35210bmr1354054eec.18.1796782263049; 
 Tue, 08 Dec 2026 18:11:03 -0800 (PST)
X-Received: by 2002:a05:7300:e9c7:20b0:387:702a:f166 with SMTP id
 5a478bee46e88-389bc35210bmr1354022eec.18.1796782262307; 
 Tue, 08 Dec 2026 18:11:02 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389befdf9b1sm2869305eec.27.2026.12.08.18.10.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 18:11:02 -0800 (PST)
Date: Wed, 9 Dec 2026 10:10:56 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, quic_bkumar@quicinc.com,
 quic_chennak@quicinc.com, amahesh@qti.qualcomm.com,
 Tyler Baker <tyler.baker@oss.qualcomm.com>
Subject: Re: [PATCH v4] misc: fastrpc: map ADSP remote heap into remoteproc
 IOMMU domain
Message-ID: <axi4sLQDNI_wisPI@QCOM-aGQu4IUr3Y>
References: <20261201-fastrpc-kvm-iommu-v4-b4-v4-1-b83c79d2c541@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-fastrpc-kvm-iommu-v4-b4-v4-1-b83c79d2c541@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfX9EUW4yIC4rfe
 7EbJHsJZudhYjecVGQzYeo9XPtgfNMv7Ud2/ktPCTCYwsnuzoYv2toi7tyF7zt2SzjUgimrGah6
 tmHCmchD6qV3dxEu6BfQBSvFQHI6kjE=
X-Proofpoint-ORIG-GUID: AvZX0wJJqhqhKFEXUYowgh18CsPY2EHy
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b18b8b7 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=kgexbQJi7rUOJ39mBU0A:9 a=CjuIK1q_8ugA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfX1n23p3NSc+x6
 tpaBNqmmWgUU0KdObTSumoRojNmBlAkqei+8m2Ppm3s64I2j055LPh8XAK+uPcSDZ0GhpHtGf+W
 0c3UJzUhT3RTyjGiCa6rtprCmV8IHxUysgR1cZuWz+SbWSXk0PjFknH++yAndZrAzsXtzuyLIys
 ti6zEAVEjGgFgXbkDV/NC4Pb7O3MymgmS4OX+0lAoFmHq0QuD0vjn+kvxnsT5oUDjnD9DULZiBt
 O5ZPinRelAMhgnMkNvxjjvF9VTIz+kCmIlWd9/jRCGS/4PfRW3Ih9jwL8TQfh0wHnFInaDaDlDJ
 OyB64DkcYUksI/BU2dG+b9S3EKq2yh/tiKQ0C+uAjNdzTtlEDg18tDORPwO+oS6MuriyZY4rLuS
 fgZcR2BiPMtD3o9gzZdFksQHhY+GRGP6CuF6G6Z8KxnANWQJUK4VAt4zVmdaxSnFQa5VeMUwKus
 nhyXEDSQkK2hzXJXUsw==
X-Proofpoint-GUID: AvZX0wJJqhqhKFEXUYowgh18CsPY2EHy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090006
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 07:40:02PM +0530, Anandu Krishnan E wrote:
> On Qualcomm platforms without Gunyah/QHEE, the kernel runs at EL2
> without a separate hypervisor to manage inter-VM memory access
> control.  In this configuration the remoteproc is assigned its own
> IOMMU domain, and any memory carveout the DSP must access requires
> an explicit mapping into that domain before the DSP can reach it.
> 
> The existing code calls qcom_scm_assign_mem() to transfer ownership
> of the ADSP remote heap carveout from HLOS to the DSP VM.  This SCM
> call is only meaningful when a separate hypervisor (e.g. Gunyah) is
> present to enforce inter-VM memory access control.  On platforms
> without such a hypervisor, the carveout must instead be mapped into
> the remoteproc's IOMMU domain via an identity mapping (IOVA == PA)
> using iommu_map().  Without this mapping the DSP triggers an SMMU
> translation fault when accessing the remote heap during audio PD
> static process creation.
> 
> Detect whether the remoteproc has an IOMMU by checking for the
> "iommus" property on the remoteproc DT node and store the result in
> a new use_iommu_map flag in fastrpc_channel_ctx.  When the flag is
> set, map the carveout into the remoteproc's IOMMU domain instead of
> calling qcom_scm_assign_mem().  Introduce fastrpc_remote_heap_map()
> and fastrpc_remote_heap_unmap() helpers to encapsulate the IOMMU
> domain lookup and map/unmap operations, and a shared
> fastrpc_remote_heap_release() helper that tears the mapping (or SCM
> assignment) back down, used both from fastrpc_rpmsg_remove() and
> from fastrpc_rpmsg_probe()'s error path.
> 
> Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com> # Eliza EVK, EL2
> Signed-off-by: Anandu Krishnan E <anandu.e@oss.qualcomm.com>

It fixes an EL2 boot issue on Nord, so

Tested-by: Shawn Guo <shengchao.guo@oss.qualcomm.com> # Nord RRD, EL2

It seems that an earlier version of this patch appeared on next-20261127
but later disappeared since next-20261201, so to me it fixes a linux-next
"regression" :)

Shawn

[   26.909752] rcu: INFO: rcu_preempt detected stalls on CPUs/tasks:
[   26.916028] rcu:     15-...0: (1 GPs behind) idle=96cc/1/0x4000000000000000 softirq=736/737 fqs=1051
[   26.925146] rcu:     (detected by 1, t=5255 jiffies, g=-711, q=2926 ncpus=18)
[   26.932215] Sending NMI from CPU 1 to CPUs: 15
[   36.940398] After 10 seconds, these CPUs still haven't responded to the NMI: 15
[   36.947921] rcu: rcu_preempt kthread starved for 2495 jiffies! g-711 f0x0 RCU_GP_DOING_FQS(6) ->state=R ->cpu=5
[   36.958282] rcu:     Unless rcu_preempt kthread gets sufficient CPU time, OOM is now expected behavior.
[   36.967663] rcu: RCU grace-period kthread stack dump:
[   36.972871] task:rcu_preempt     state:I stack:0     pid:16    tgid:16    ppid:2      task_flags:0x208040 flags:0x00000010
[   36.984212] Call trace:
[   36.986751]  __switch_to+0xfc/0x1e0 (T)
[   36.990709]  __schedule+0x3dc/0xe20
[   36.994310]  schedule+0x34/0xdc
[   36.997560]  schedule_timeout+0x80/0x104
[   37.001606]  rcu_gp_fqs_loop+0x10c/0x450
[   37.005653]  rcu_gp_kthread+0x108/0x128
[   37.009611]  kthread+0x10c/0x120
[   37.012946]  ret_from_fork+0x10/0x20
[   37.016640] rcu: Stack dump where RCU GP kthread last ran:
[   37.022286] Sending NMI from CPU 1 to CPUs: 5
[   37.026790] NMI backtrace for cpu 5
[   37.026793] CPU: 5 UID: 0 PID: 0 Comm: swapper/5 Not tainted 7.4.0-rc5-next-20261201-00010-gcd5c361aeab7 #22 PREEMPT(full)
[   37.026795] Hardware name: Qualcomm Technologies, Inc. IQ10 RRD (DT)
[   37.026796] pstate: 61400009 (nZCv daif +PAN -UAO -TCO +DIT -SSBS BTYPE=--)
[   37.026797] pc : cpuidle_enter_state+0xb0/0x380
[   37.026799] lr : cpuidle_enter_state+0xa8/0x380
[   37.026800] sp : ffff8000801c3d90
[   37.026801] x29: ffff8000801c3d90 x28: 0000000000000000 x27: 0000000000000000
[   37.026803] x26: 000000089ef7b4af x25: 0000000000000000 x24: 0000000000000000
[   37.026804] x23: 00000000ffffffff x22: ffff0008015ec080 x21: ffff008f328bb9f8
[   37.026806] x20: 0000000000000001 x19: 000000089ef7f807 x18: 0000000000000001
[   37.026807] x17: 0000000000000004 x16: 0000000000000000 x15: ffff008f328bbd34
[   37.026808] x14: ffff008f328bba70 x13: 0000000000000e99 x12: 0000000000000002
[   37.026810] x11: ffff008f328bbd30 x10: 0000000000000001 x9 : 0000000000000001
[   37.026811] x8 : ffff000801510c38 x7 : ffff3ab7868a4000 x6 : 0000000014c1f3d0
[   37.026812] x5 : 00ffffffffffffff x4 : 0000000000000015 x3 : 0000000000c5ae48
[   37.026814] x2 : ffff3ab7868a4000 x1 : ffff008f328bd380 x0 : 0000000000000000
[   37.026815] Call trace:
[   37.026815]  cpuidle_enter_state+0xb0/0x380 (P)
[   37.026817]  cpuidle_enter+0x34/0x48
[   37.026821]  do_idle+0x148/0x300
[   37.026823]  cpu_startup_entry+0x34/0x40
[   37.026824]  secondary_start_kernel+0x13c/0x15c
[   37.026827]  __secondary_switched+0xc0/0xc4
