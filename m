Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C58B606A681
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 18:18:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LaHmGT7q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E643010ED8D;
	Thu, 10 Dec 2026 18:18:51 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D4793112D93
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 18:18:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 74FB944849
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 18:18:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4553B1F00936;
 Thu, 10 Dec 2026 18:18:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796926724;
 bh=SW/DOfnJbSxidlU+hJipnEh+QoS/wvy0SAspBmjN/e0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=LaHmGT7qs8ww2gqX4L/CEz9QY+TDSxMrmC+/lukQvhuclDmKPFT/q8zHPE/GJI5NG
 kVWNKrlzoDXkRu0lpRZQOzG0ir56vKpEBZhUyPzvXl5Ak4Wa84Z3/2lJMe/dLiir9v
 QOkc+CSmQeES+4XN1M5vx1uBUeDFD+kp/xj5MLyY9P4InIFvtP5bheA1LKOlH5bdWY
 lIn+avcnxNbtH2KzeEi89KK3Hxl2wK0FIeApWq6XKPojj5EqKmrhtH3aCdhQn3wsC4
 7chgSz2d8RcgwNEmW9ZwTwMzmFyxTeCSrXijyph81MkElJ6VDfEIXWoBa04+WRGSqr
 Ge2gk658tOrWw==
Message-ID: <sashiko-outbox-261825@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 12/16] drm/msm/a6xx: Add IFPC tables for Adreno 640/680
To: "Konrad Dybcio" <konradybcio@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261210-topic-a6xx_ifpc-v2-12-84b7f1c14eef@oss.qualcomm.com>
References: <20261210-topic-a6xx_ifpc-v2-0-84b7f1c14eef@oss.qualcomm.com>
 <20261210-topic-a6xx_ifpc-v2-12-84b7f1c14eef@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 18:18:42 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/msm/a6xx: a640_pwrup_reglist_regs omits
  REG_A6XX_RBBM_NC_MODE_CNTL
- [Medium] drm/msm/a6xx: lockless pwrup_reglist race in
  a6xx_perfcntr_configure()
- [Low] drm/msm/a6xx: data race on ifpc_counter_last and ifpc_count
--

commit 9f0269fc41cd51da6fbd20e0ad8ccb161000d529
Author: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

drm/msm/a6xx: Add IFPC tables for Adreno 640/680

This commit adds the a640_pwrup_reglist register table and enables
ADRENO_QUIRK_IFPC along with the IFPC and power-up register lists for
Adreno 640 and Adreno 680 in a6xx_catalog.c.

> diff --git a/drivers/gpu/drm/msm/adreno/a6xx_catalog.c b/drivers/gpu/drm/=
msm/adreno/a6xx_catalog.c
> index 4f28ecafd6e34..e3e4f17efeede 100644
> --- a/drivers/gpu/drm/msm/adreno/a6xx_catalog.c
> +++ b/drivers/gpu/drm/msm/adreno/a6xx_catalog.c
> @@ -816,6 +816,43 @@ static const u32 a630_pwrup_reglist_regs[] =3D {
> =20
>  DECLARE_ADRENO_REGLIST_LIST(a630_pwrup_reglist);
> =20
> +static const u32 a640_pwrup_reglist_regs[] =3D {

[ ... ]

> +	REG_A6XX_UCHE_MODE_CNTL,
> +	REG_A6XX_RB_NC_MODE_CNTL,
> +	REG_A6XX_TPL1_NC_MODE_CNTL,
> +	REG_A6XX_SP_NC_MODE_CNTL,
> +	REG_A6XX_PC_DBG_ECO_CNTL,
> +	REG_A6XX_RB_CONTEXT_SWITCH_GMEM_SAVE_RESTORE_ENABLE,
> +	REG_A6XX_UCHE_GBIF_GX_CONFIG,
> +	REG_A6XX_UCHE_CLIENT_PF,
> +	REG_A6XX_RBBM_GBIF_CLIENT_QOS_CNTL,
> +	REG_A6XX_RBBM_PERFCTR_CNTL,
> +};
> +
> +DECLARE_ADRENO_REGLIST_LIST(a640_pwrup_reglist);

[Severity: Medium]
Should a640_pwrup_reglist_regs also include REG_A6XX_RBBM_NC_MODE_CNTL?

On Adreno 680 (SC8180X, UBWC 3.1), a6xx_set_ubwc_config() programs
REG_A6XX_RBBM_NC_MODE_CNTL to the non-default value 1 alongside the other
four UBWC registers already listed here.  In a6xx.xml, RBBM_NC_MODE_CNTL
(0x0534) sits in the same 0x05xx RBBM range as REG_A6XX_RBBM_PERFCTR_CNTL
(which resets to 0 on IFPC per commit 6c6915bfea21 ("drm/msm: add
PERFCTR_CNTL to ifpc_reglist")), and all A8xx IFPC reglists restore
REG_A8XX_RBBM_NC_MODE_CNTL.

If REG_A6XX_RBBM_NC_MODE_CNTL is lost during GX collapse on Adreno 680, it
reverts to 0 after the first IFPC cycle and leaves the GPU macrotile
configuration inconsistent with hw_init(), display, and userspace.

[ ... ]

> @@ -1117,7 +1154,8 @@ static const struct adreno_info a6xx_gpus[] =3D {
>  		},
>  		.gmem =3D SZ_1M,
>  		.quirks =3D ADRENO_QUIRK_HAS_CACHED_COHERENT |
> -			  ADRENO_QUIRK_4GB_VA,
> +			  ADRENO_QUIRK_4GB_VA |
> +			  ADRENO_QUIRK_IFPC,
>  		.inactive_period =3D DRM_MSM_INACTIVE_PERIOD,

[Severity: Medium]
Can enabling ADRENO_QUIRK_IFPC on Adreno 640 and 680 expose a race between
a6xx_perfcntr_configure() and SQE reading pwrup_reglist?

a6xx_cp_init() passes CP_ME_INIT_0_REGISTER_INIT_LIST_WITH_SPINLOCK, so SQE
acquires struct cpu_gpu_lock, loads lock->list_length, and walks
lock->regs[] on IFPC exit or preemption switch.  When a global perfcntr
stream closes, msm_perfcntrs_stream_release() releases its counters without
resetting lock->list_length back to dynamic_sel_reglist_offset, leaving
those SEL entries active in pwrup_reglist.

When a second stream runs sel_worker() -> a6xx_perfcntr_configure() (added
in commit "drm/msm/a6xx: Restore perf selectors after IFPC"), it neither
acquires cpu_gpu_lock nor holds guard(ifpc_disable)(gpu):

CPU (sel_worker)                  SQE (IFPC exit / preemption)
----------------                  ----------------------------
                                  acquire cpu_gpu_lock
                                  load lock->list_length (Stream 1)
                                  walk static reglist entries...
a6xx_perfcntr_configure()
  lock->list_length =3D offset
  dma_wmb()
                                  read regidx (old_regidx)
  perfcntr_select()
    *reglist++ =3D new_regidx
    *reglist++ =3D new_countable
                                  read val (new_countable)
                                    <-- torn SEL register write
                                  release cpu_gpu_lock

Stream 2's ringbuffer packets only program Stream 2's own SEL registers, so
an old_regidx clobbered by SQE (which may already belong to a local
ctx->perfctx context) is never restored.  Acquiring cpu_gpu_lock or
disabling IFPC around pwrup_reglist updates and resetting lock->list_length
on stream release would close this race.

[Severity: Low]
Can enabling ADRENO_QUIRK_IFPC on Adreno 640 and 680 trigger a data race on
a6xx_gpu->ifpc_counter_last and a6xx_gpu->ifpc_count?

During runtime resume, a6xx_gmu_pm_resume() calls msm_devfreq_resume()
before hw_init() runs.  Devfreq polling then invokes
a6xx_ifpc_count_update() under only df->lock, while hw_init() writes
ifpc_counter_last under gpu->lock and gmu.lock:

CPU0                              CPU1
----                              ----
a6xx_gmu_pm_resume()
  msm_devfreq_resume()
... -> hw_init()
  [gpu->lock, gmu.lock]
                                  msm_devfreq_get_dev_status()
                                    [df->lock]
                                    ... -> a6xx_ifpc_count_update()
                                      if (cur >=3D ifpc_counter_last)
  ifpc_counter_last =3D gmu_read(..)
                                      ifpc_count +=3D
                                        cur - ifpc_counter_last
                                        <-- data race / underflow

Because a6xx_ifpc_count_update() reads ifpc_counter_last twice without
READ_ONCE(), a concurrent update from hw_init() can underflow the
subtraction and corrupt ifpc_count, which debugfs_create_u32() also reads
without synchronization.  Protecting ifpc_counter_last and ifpc_count with
a shared lock (or READ_ONCE()/WRITE_ONCE() as appropriate) would prevent
the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-topic-a6xx=
_ifpc-v2-0-84b7f1c14eef@oss.qualcomm.com?part=3D12
