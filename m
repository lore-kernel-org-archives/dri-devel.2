Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53BBB606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 10:49:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=erolvCMM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HsbOLYlF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A4D0310E379;
	Mon, 21 Dec 2026 10:49:09 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F3A2B10E379
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 10:48:57 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL9nb8W3015877
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 10:48:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 rNB+XyeGTR/1XQNhUTTLqhN/rn8+vFVmBoFzRaeTLrk=; b=erolvCMMJ583DHzj
 EHh/UMzMDp1ogQJgZz/dHE7/zLnLRoPaFrmXbJZsU4hlLTVDpd8SqKXH224fLEtL
 JfCPhuqFfwc778PC4cf0duYCtp/9x/7JW/WoskUEEVL1b4Py7yLG1t/GsMPN57S3
 2r3JaxWDlxgpNETAs9ixBI6Za9GFI9G9fPuk3iA5pcsbhXREOXYyLLfGo/99czCw
 FbfTPDnb5S3Bnagwl4JqTJHq2Fjpn7W8jDG81zb7uKe1bx/PvgCadj3Xa+3xKucX
 PViXBc/79wyl5liJYaP1lRoZT79fK25wLYN2Q5mv53t73krGARchdvvWkB3ljhHG
 MlzVig==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy188vje-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 10:48:57 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3bb813188f1so727257a91.3
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 02:48:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797850136; x=1798454936;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=rNB+XyeGTR/1XQNhUTTLqhN/rn8+vFVmBoFzRaeTLrk=;
 b=HsbOLYlFlysoBrFlOcmdEphmV8a0F6ocFlPFrXx+VmLzgKVUN/x9snJXv15GRSr4gZ
 yyOcVjIRwHCp46MWMUm+kFxNcocfmLLB+KFEQH4X1MiJBr7gERzorPbVL9lhEJTpeTlx
 M5rh/T2Br1cDeH6DDfLf5xiHPS/P2mcCN067OpETHCtC6yaosiFjOAR9m8rt71uCuE7W
 Gr4DkvWIERNDOQ3VjfICafDjsXXvEcPqDaRU3UOiZjb4pD42qbsj/aw5RMKPvNPl+CZO
 Da/9LJ8eo4V+5pbqGK8Aq7bb+m0UKjYwGowDGTMco3fOXuXuzJMMOlPVarvNP+FvBa3M
 A8kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797850136; x=1798454936;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=rNB+XyeGTR/1XQNhUTTLqhN/rn8+vFVmBoFzRaeTLrk=;
 b=YuLBk9pn2Gk4fCnOEm+z8aG4ZOZP8v03sRM7F00HfRjsKCZATxHNOzMKz/WDVtPI4f
 cF1rFpdy60AQkHdKlQB/UOPP0Rw7DfizHYin3cj0MMXy2q05fC4MHawP91158rf05wnK
 xJbbgOTNWZ5AsuVQfkeN5Zvfxcvf24lZfzBcRbjuEt9D7yYRnl4pY9KuRFbAjBew+3F/
 tNDwzfsOHygzR8i3tjmSE0V0iC4X6bvGEd/KfHyh26OWOq/wIcJkmX9rbXliVGszW6UB
 +Oxos/J0O8rpr2XrhApEvT2Pr2MveXpfS0BbHMlQNvZc/szk23tpqG94X18RblaUexye
 6d6Q==
X-Gm-Message-State: AB4q+uHYD1JYqzDwaAitpI19l96OKicVdF6FqMJFWouW7M4fwVFcO9xW
 R/+gR8kpEpZ7gdFkgNt47RE04tc+pYHZhuLXJAl8iWEjxFbDqMiSvF23gSq2aiHufJwNMlT6AF8
 RqKpC6X+DwTTRPfokZXCzht48zpnSWzbPGVmR37bpWJPWISFU8JdI6pFqhHqxi6RKHly+Smc=
X-Gm-Gg: AZFdTZcHqa+/Q9l0USi0HHA0Bhp7VjpL1Ze3IwHf6ot7Y8vccA3shKC6khMbkxkkjEW
 URNIyk7kcDvmOwIZEcXyoCPWeKRrkMHr+5fR7DwzCEd/1UET3pvVCvcI2JnWCSUju5g9NWJLkjg
 8qeaepPF7KzPOtaZUsSwc7a6LWZQAKFjm74RFkPcqloI4pQiBD/KqzEjv+TbxgMK8pYxNmoIwBR
 ieT0dB4AHA48wLRPw0rvvG3bu/Zm+GvDBr2yyptf7i0w3sOqfDG2K0Cz1SVtQTmcK21/hCYbwRl
 wbMTa9DCWS6j5xFWU7qFuhpTGfjlijw9STmZfB84xVm+3kFdZqZtu2bECrH0SHqx0Pyi4kGVwWY
 6pZIn43DJ8BVjP0ZCONpfHf8C+JjOWb1jfLzsMheFyROmguugGPF93AAVwJjGhCpl4IGbKT78F/
 eF66zRD5loOGj/fjJXm8Mc7g5ShKYKatBBs0xF4IEN
X-Received: by 2002:a17:90b:3b8b:b0:3b4:1ada:3c81 with SMTP id
 98e67ed59e1d1-3b9b6936af1mr6111588a91.34.1797850136390; 
 Mon, 21 Dec 2026 02:48:56 -0800 (PST)
X-Received: by 2002:a17:90b:3b8b:b0:3b4:1ada:3c81 with SMTP id
 98e67ed59e1d1-3b9b6936af1mr6111572a91.34.1797850135815; 
 Mon, 21 Dec 2026 02:48:55 -0800 (PST)
Received: from YUANJIEY2.ap.qualcomm.com (i-global254.qualcomm.com.
 [199.106.103.254]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24629fbd3sm5142084b3a.54.2026.12.21.02.48.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 02:48:55 -0800 (PST)
Date: Mon, 21 Dec 2026 18:48:50 +0800
From: yuanjiey <yuanjie.yang@oss.qualcomm.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v3 6/9] drm/msm/a6xx: don't leak pwrup_reglist_bo
Message-ID: <aykEEvVHQ1JTAEsQ@YUANJIEY2.ap.qualcomm.com>
References: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
 <20261221-dpu_unbind_rebind_display-v3-6-edc3853202f8@oss.qualcomm.com>
 <sashiko-outbox-281341@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-281341@kernel.org>
X-Proofpoint-GUID: 1BjxBam6dSouAL4_KgBFaSJe8HlztrCJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfX82wMgyr9uS3O
 RWzbGgonCvMl7zbLqnt4Zga1yngDl7U8kAJgQi6/08GDpf/F10ivhM9CLlLBWSp7SpwdGvVabYU
 MG/9h7WPMsjiN+Hhm3QTwaBEGNaVirg=
X-Authority-Analysis: v=2.4 cv=CK6/zhrD c=1 sm=1 tr=0 ts=6b290419 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=iIFxUrQywUmhJ_FvgekA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: 1BjxBam6dSouAL4_KgBFaSJe8HlztrCJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfXzrghX6AWmzNS
 B/klrGPHAWSa7gROGOrKxOe3zmPyhbpgs9WPR2qPQTEJJjPu/lChgCmnuVU7J3WmdKUNo5Nhfdg
 +fEjtmWibC2+KssJYb53ZjaYaVkFUAgISOQdNJvrjS2ZCgQx+VhRDjyyQTHVTx1dSZ8UWA5qk+V
 VbahKE2ccTj/ejQ+NHUtZPSOUhtLVy6w81lP87Zxb04g+rpYpr1iCwqrLYf/b6ErTRWBHi//3qN
 g+6ZBDfdXixOzqIvnc4/f7/Ilmtg0KBACeWgKhKS/wWUqkbnwALUX/qLCmzsNIrMND+/uVVcacl
 AgXbISEYLJPrDyWzp0z/jFcdFchja8vomkhaMhY+2347hj2QUKbxy1JUqNnU676ojxz5I+Sd6VG
 32i2BxbtUcZfPS+tzo5pESdMukJ7easogjUQ1TtA+g8GS5RWcRTWlf/BsuvgVz8nErwonRLK0jy
 uFDqyc2GHQmG9E7JJjg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210027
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 09:30:05AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/msm: a6xx_ucode_unload() frees pwrup_reglist_bo racing
>   sel_worker()
> --
> 
> commit 96c14fa1286180c6cb9b55efde9832588477b772
> Author: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> 
> drm/msm/a6xx: don't leak pwrup_reglist_bo
> 
> This commit frees pwrup_reglist_bo and clears pwrup_reglist_ptr and
> pwrup_reglist_emitted in a6xx_ucode_unload() so they are released on load
> failures and during GPU teardown.
> 
> > diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
> > index d419287c53f6b..6dc8a36d70487 100644
> > --- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
> > +++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
> > @@ -1078,6 +1078,11 @@ static void a6xx_ucode_unload(struct msm_gpu *gpu)
> >  	msm_gem_kernel_put(a6xx_gpu->shadow_bo, gpu->vm);
> >  	a6xx_gpu->shadow_bo = NULL;
> >  	a6xx_gpu->shadow = NULL;
> > +
> > +	msm_gem_kernel_put(a6xx_gpu->pwrup_reglist_bo, gpu->vm);
> > +	a6xx_gpu->pwrup_reglist_bo = NULL;
> > +	a6xx_gpu->pwrup_reglist_ptr = NULL;
> > +	a6xx_gpu->pwrup_reglist_emitted = false;
> >  }
> >  
> >  static int a6xx_ucode_load(struct msm_gpu *gpu)
> 
> [Severity: Medium]
> Can freeing pwrup_reglist_bo here race with sel_worker() during GPU
> unbind?
> 
> a6xx_destroy() calls a6xx_ucode_unload() without holding gpu->lock or
> gpu->perfcntr_lock, and before adreno_gpu_cleanup() drains
> ring->sched.submit_wq via msm_ringbuffer_destroy() -> drm_sched_fini().
> 
> CPU0 (unbind)                     CPU1 (submit_wq)
>                                   sel_worker()
>                                     pm_runtime_get_if_active()
> msm_perfcntr_suspend_locked()
>   cancel_work(&stream->sel_work)
> a6xx_destroy()
>   a6xx_ucode_unload()
>     msm_gem_kernel_put(...)
>     pwrup_reglist_ptr = NULL
>                                     a6xx_perfcntr_configure()
>                                       lock = pwrup_reglist_ptr
>                                       lock->ifpc_list_len  <-- use-after-free
>   adreno_gpu_cleanup()
>     ... -> drm_sched_fini()
> 
> Because msm_perfcntr_suspend_locked() uses asynchronous cancel_work() and
> leaves perfcntrs->stream set, an already-running sel_worker() is not
> waited on.  Since gpu->needs_hw_init remains false across suspend and
> unbind, sel_worker() proceeds into a6xx_perfcntr_configure().
> 
> On A7xx and newer targets, a6xx_perfcntr_configure() then hits
> WARN_ON(!a6xx_gpu->pwrup_reglist_emitted) and dereferences or writes
> through pwrup_reglist_ptr, causing a NULL pointer dereference or
> use-after-free on unmapped vmalloc memory.
> 
> Synchronously cancelling perfcntr work before a6xx_ucode_unload() runs in
> a6xx_destroy() would close this race.
without release this memory pwrup_reglist_bo don't have this issue.
It should raise other patch to fix this.

Thanks，
Yuanjie
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com?part=6
