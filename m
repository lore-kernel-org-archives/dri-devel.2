Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 185D0606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 08:52:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j3lBDMGn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QyInSfxF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 77D4410E733;
	Tue, 15 Dec 2026 08:52:19 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 782D310E6D8
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 08:52:08 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF6nGuf1748712
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 08:52:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 z5TB+TEWQRxh6hJKf1SoLSsfQiy+Y5SLobiREiQu2w4=; b=j3lBDMGnNBbgvh/F
 CK1XrxyyIq/ytZMWDEiYTDm7hDHy/0vbhAETmE+oXJgBs+BOzEjfbrhDXgyZiSIE
 6jPVTUGysCuRH7Xa9t8DeUQ0Vf8slmP92HsTqtKpNatkB1igDevIc0XcFnVe/Pm/
 nwRbznljhExBaS+SBwlGvOhwwr2kDGcU8SIEhLdAgAkvI/kqNOXNJfjmPhw4lImz
 IbR8iWNvMa4BJpu3RfP+GN/kgUbnpMnPhFE1OZHAsiDr4EDyTgfbQwmT7/I6qGvT
 eRl9+fFdCcO/EwJxn59vxC29AkGwxpjfAT9P7/CX91cMu16ZCCO7jd7oWy9NGYn8
 wrYI4g==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma0fy4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 08:52:07 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-38a4824d836so352436eec.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 00:52:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797324726; x=1797929526;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=z5TB+TEWQRxh6hJKf1SoLSsfQiy+Y5SLobiREiQu2w4=;
 b=QyInSfxFRmIk914YU9jSdXFqCbRGFE2K1uIUFLxVLH3Zw7CkvSZ8RF5oqRb5NiD1Fp
 DaUnQJHdurfddg+CgKvFDmeF69Vydk2+poZLMgrYwpcSMQo6Pt0U0WtX170rHlTAx5fE
 4hgiJ1LJBfb+GmJCfZM0FrnHAqR5l7nGQw/jI7lKurMmbTy/9AUZeJ+eDWe+dg9QOJDe
 2XtPlvU0wQIWPIUh87fmp88sgFhU/STRpgp/cONPJGvoIFybLDRTq4L9+dwsci0PO2LT
 C/+QWvBwLu4POONHqbis6IbQwTYe9ITCj6DBvyi01Lw3i3dXNrHXBBeXGsR+YmzEkTHJ
 qPgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797324726; x=1797929526;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=z5TB+TEWQRxh6hJKf1SoLSsfQiy+Y5SLobiREiQu2w4=;
 b=HLcawxVgVQM/mEMZu+8AD+1ghkDW0FmMtxuM/oF/zKRDMkiPgRIoInGaKqzvmXTTDF
 d0YyPABSAz1vRxD/pJYobtz/lLA7jAO2n3IDgoM7Da25QclfN4MwxCLqOKxq6no8h3IR
 vETpQtlQpvUFK8i3voH/Dfix8zk+8rJcFIBb0FVyGmGior92H746WtfCREVuQ+PfWUaO
 sWFyVQF05EAnnRVc8c5HzJAOXlq2ezjqlEsfnX8eQQhIw9bfNmo/z+fxQofJ5GRKOZth
 pLwspp6GO/xYfi7JVO3nqTf4zDuBBovHtSrIzIV31s08Hw6SJQ/bqs9bld69Hi6/36Lq
 N/rg==
X-Gm-Message-State: AB4q+uGWCFB27d4o4hL4849owj9S7ij2eOrVXArzdePEGDrsTVWY9FgY
 GQzttj126YByIyirXfSeU7SYw/QPFaWUWYmxYIv+iF176/AJqZu2xzcy7J9vgr/riMG1gUTqGpP
 ZarROys7W0u4HoY/Fd3i39wrY+oj5ZSIzIpYA9X7XQFNzqRwlAKKVyd0tp0phroF9OnbyNFc=
X-Gm-Gg: AZFdTZe1p5kKc0rS3xsknnEON5AlukqPTS63jRcq0UuhdrspOb3AVf+8aKw7rzJpGpj
 6eJtLpoKzMXsgqshrNPey3kJ8+Az07lnBNI6bhXgFXT9QYYN1gRjXIbI/HiRdqnkss8vBiOKMtH
 3jw1OMqamBMxFv5yKM4a+deXRrig/jjeg1E2804XHhndX0tJWwA5St8xJMmyxptCc1DkFFn+sfV
 Jsr+ICGH/gFExHAxbMZHmnI1KyHXaoyynA5944BkOgNtqrSXepDKUWzR0VzQxYNgqDeHTTHFies
 Kv5FCVBb4MJxmUJhUQw+LsD40Cn/UMfZ+bAgvEqYh0u+jGTA5ckJMAHuWUlzAjiI0qkq3g2LED6
 LhOGPUpodXBmP7SQo2G7bQVHh52zqtWSRrEoMBE0P1H0FP27KnHIIik4yd+b3dkNCp94XJ+7rvZ
 ni+epmg09IbUjofc2If4TbseILmHyE/hVJAv2ITqA1
X-Received: by 2002:a05:7300:8ba9:b0:387:27c3:7fae with SMTP id
 5a478bee46e88-389fc9756d3mr10878902eec.30.1797324726182; 
 Tue, 15 Dec 2026 00:52:06 -0800 (PST)
X-Received: by 2002:a05:7300:8ba9:b0:387:27c3:7fae with SMTP id
 5a478bee46e88-389fc9756d3mr10878879eec.30.1797324725534; 
 Tue, 15 Dec 2026 00:52:05 -0800 (PST)
Received: from YUANJIEY2.ap.qualcomm.com (i-global254.qualcomm.com.
 [199.106.103.254]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a41a9308esm3002547eec.28.2026.12.15.00.52.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 00:52:05 -0800 (PST)
Date: Tue, 15 Dec 2026 16:52:00 +0800
From: yuanjiey <yuanjie.yang@oss.qualcomm.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v2 4/6] drm/msm/a6xx: free the preemption and
 pwrup_reglist buffers on destroy
Message-ID: <ayD_sKHHlL97UG0f@YUANJIEY2.ap.qualcomm.com>
References: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
 <20261215-dpu_unbind_rebind_display-v2-4-c54133fdf882@oss.qualcomm.com>
 <sashiko-outbox-270217@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-270217@kernel.org>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNSBTYWx0ZWRfX1EZJOMIY4PX+
 jwrm1qEBM5LjC2ZOw6Tc8hzMlHKwkmrTXM98Gn7fU+eRXoRqYofUqYta1mQVjlBkpvq30BbKiPX
 nzNjI4tNta0+r6An63eN4P4kY9YpCXU=
X-Proofpoint-GUID: 5L7HsNKmY0wAnbM5pZesTWlEcXHCu2kL
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b20ffb7 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=V9B4jxtMo4bz0mkpIjAA:9
 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10 a=scEy_gLbYbu1JhEsrz4S:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNSBTYWx0ZWRfXyIAp6BX3p/2l
 w6SXqZIwBmDSwZsSHZ0Z/DLLHy+SBfWsfqlndLdW0yYPLfeXw9rodUK33Ofy2sB/ynoguv5voll
 /MBouKu3QnXvEYn4I5elokeNDfv6uRCY/jyV5GlfdpZ+MqCXwQC2qWJn7Ovh8GnLqUzEV1lA75h
 3/+1JfudarSQ+TAze4bsB7O/GwEXhQuo5+d2z6bQeb0VYTmp9Xd7hPiBsx3sHxp66tvt26NCUu/
 0j9Lf3erJDYEdUGNBTRJhd5sF+kqzQlv0rPbCnBQzPWfdDkWd4boimPN1FN+6W6Ux8DS90b+Kh3
 5u2w+DgYStSamMooKFb/UjqcF6C6NcOaQC6mScN/v3d7CnUiIUlBoHzwAlKAOtnlWAlDHGJvCcV
 aqExAizdKpgPTff0fC0MsLBz4Jl7TuwQm5sdlBGLOQGLtDeU0lONIB+O7CWbgJQTeKS8Z8sQfom
 EngXhqcAmG2znsiMwBA==
X-Proofpoint-ORIG-GUID: 5L7HsNKmY0wAnbM5pZesTWlEcXHCu2kL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150035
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

On Tue, Dec 15, 2026 at 08:33:25AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/msm/a6xx: a6xx_destroy() frees BOs while worker and IRQ
>   are still active
> --
> 
> commit 98e6962edbf79e0cae21d36d98f3aeef899f82b1
> Author: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> 
> drm/msm/a6xx: free the preemption and pwrup_reglist buffers on destroy
> 
> This commit frees all preemption buffers and shuts down preempt_timer in
> a6xx_preempt_fini(), calls it alongside releasing pwrup_reglist_bo in
> a6xx_destroy(), and avoids re-allocating pwrup_reglist_bo in
> a6xx_ucode_load().
> 
> > diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
> > index 32d09626d379d..dfdcf6c99f0b4 100644
> > --- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
> > +++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
> 
> [ ... ]
> 
> > @@ -2364,6 +2367,8 @@ static void a6xx_destroy(struct msm_gpu *gpu)
> >  	struct adreno_gpu *adreno_gpu = to_adreno_gpu(gpu);
> >  	struct a6xx_gpu *a6xx_gpu = to_a6xx_gpu(adreno_gpu);
> >  
> > +	a6xx_preempt_fini(gpu);
> > +
> >  	if (a6xx_gpu->sqe_bo) {
> >  		msm_gem_unpin_iova(a6xx_gpu->sqe_bo, gpu->vm);
> >  		drm_gem_object_put(a6xx_gpu->sqe_bo);
> > @@ -2376,6 +2381,8 @@ static void a6xx_destroy(struct msm_gpu *gpu)
> >  
> >  	msm_gem_kernel_put(a6xx_gpu->shadow_bo, gpu->vm);
> >  
> > +	msm_gem_kernel_put(a6xx_gpu->pwrup_reglist_bo, gpu->vm);
> > +
> >  	a6xx_llc_slices_destroy(a6xx_gpu);
> >  
> >  	adreno_gpu_cleanup(adreno_gpu);
> > diff --git a/drivers/gpu/drm/msm/adreno/a6xx_preempt.c b/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
> > index 1ce224a347cc2..35f6204f47619 100644
> > --- a/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
> > +++ b/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
> > @@ -368,8 +368,18 @@ void a6xx_preempt_fini(struct msm_gpu *gpu)
> >  	struct a6xx_gpu *a6xx_gpu = to_a6xx_gpu(adreno_gpu);
> >  	int i;
> >  
> > -	for (i = 0; i < gpu->nr_rings; i++)
> > +	if (a6xx_gpu->preempt_timer.function)
> > +		timer_shutdown_sync(&a6xx_gpu->preempt_timer);
> > +
> > +	for (i = 0; i < gpu->nr_rings; i++) {
> >  		msm_gem_kernel_put(a6xx_gpu->preempt_bo[i], gpu->vm);
> > +		a6xx_gpu->preempt_bo[i] = NULL;
> > +		msm_gem_kernel_put(a6xx_gpu->preempt_smmu_bo[i], gpu->vm);
> > +		a6xx_gpu->preempt_smmu_bo[i] = NULL;
> > +	}
> > +
> > +	msm_gem_kernel_put(a6xx_gpu->preempt_postamble_bo, gpu->vm);
> > +	a6xx_gpu->preempt_postamble_bo = NULL;
> >  }
> >  
> >  void a6xx_preempt_init(struct msm_gpu *gpu)
> 
> [Severity: Medium]
> Can recover_worker() still access the freed preemption and pwrup_reglist
> BOs while a6xx_destroy() is tearing them down?
> 
> When a preemption is in flight at unbind, adreno_unbind() calls
> adreno_system_suspend(), which times out with -EBUSY, resumes the DRM
> scheduler, and still proceeds into a6xx_destroy() with the GPU active.
> timer_shutdown_sync() prevents preempt_timer from re-arming, but it does
> not flush gpu->recover_work or stop gpu->worker, which is only destroyed
> later in adreno_gpu_cleanup() -> msm_gpu_cleanup().


I think this is a separate, pre-existing issue rather than something introduced
by this patch. this should be fixed by other new patch.

Thanks,
Yuanjie


> CPU0                              CPU1
> adreno_unbind()
>   adreno_system_suspend() -> -EBUSY
>                                   <softirq: a6xx_preempt_timer()>
>                                     msm_trigger_recovery()
>                                       kthread_queue_work(recover_work)
>   a6xx_destroy()
>     a6xx_preempt_fini()
>       timer_shutdown_sync(...)
>       msm_gem_kernel_put(...)
>       preempt_bo[i] = NULL
>                                   recover_worker()
>                                     a6xx_recover()
>                                       ...
>                                       a6xx_preempt_record_reset()
>                                         preempt_bo[i]->size <-- NULL deref
>     adreno_gpu_cleanup()
>       msm_gpu_cleanup()
>         kthread_destroy_worker(...)
> 
> This causes a NULL pointer dereference on a6xx_gpu->preempt_bo[i]->size
> and use-after-free writes through the unmapped vmap pointers.
> 
> In addition, gpu->irq is registered with devm_request_irq() and stays
> enabled throughout a6xx_destroy(), so a6xx_preempt_irq() ->
> a6xx_preempt_trigger() can still dereference unmapped BO vmaps and
> program unmapped IOVAs into active CP hardware.  Because
> adreno_system_suspend() calls resume_scheduler() on -EBUSY, the DRM
> schedulers and ring hangcheck timers also remain active until
> msm_gpu_cleanup() tears down the rings.
> 
> Disabling gpu->irq and draining gpu->worker and the ring schedulers
> before freeing the BOs would close this teardown race.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com?part=4
