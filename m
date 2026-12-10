Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF40A606A335
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 18:19:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BPNYEMUD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4D18310ED78;
	Thu, 10 Dec 2026 18:19:51 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8466210ED78
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 18:19:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id AF9DB61B71
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 18:19:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51E861F00A10;
 Thu, 10 Dec 2026 18:19:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796926783;
 bh=k1fT9Rw5KxaQzE6AUKlvB4ll0EcLBe1LVuUcpPE1u8c=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=BPNYEMUDpM/DGZaWJoYwYOwS8p5ch90ZDJM+uB7i35bjj4slFpwHAikJHigUPmNDK
 PaJfc4YMtJNo8iX8lqwOdQ6w0onBoiMLWLJenW+ZeRiATto1O08n0csyXmrMuNuG7w
 mtEWQgfzWhEFef4w+pu/9UAHtUdmxs/1KSshsOvD60bJAKNiCtV99n7VfoH5KF5Trb
 e1ZaO7kJR4+FJYA31iu7CkcTNKkLbQjthNTUytKcZO24CcaJFLvHHmLDYIOIjEUgMU
 aLkDSLeiZY9UNxpVqbM9gbUFS6QFTdhhHJtOJaHnlgZO+OqGyw/CGCQmGtNYaZBqvp
 SVyoz5xZfNz3w==
Message-ID: <sashiko-outbox-261828@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 14/16] drm/msm/a6xx: Wire up IFPC on A615-family GPUs
To: "Konrad Dybcio" <konradybcio@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261210-topic-a6xx_ifpc-v2-14-84b7f1c14eef@oss.qualcomm.com>
References: <20261210-topic-a6xx_ifpc-v2-0-84b7f1c14eef@oss.qualcomm.com>
 <20261210-topic-a6xx_ifpc-v2-14-84b7f1c14eef@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 18:19:42 +0000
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
- [Medium] drm/msm/a6xx: QoS register mismatch between
  a640_pwrup_reglist and hw_init()
- [Medium] drm/msm/a6xx: lockless pwrup_reglist update races with SQE
  IFPC exit
- [Low] drm/msm/a6xx: data race on ifpc_counter_last and ifpc_count
--

commit 7bff543244218a5ae3dc3c605570aa11787499ec
Author: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

drm/msm/a6xx: Wire up IFPC on A615-family GPUs

This commit enables ADRENO_QUIRK_IFPC and wires up a630_ifpc_reglist and
a640_pwrup_reglist for the A615-family entries in a6xx_gpus[].

> diff --git a/drivers/gpu/drm/msm/adreno/a6xx_catalog.c b/drivers/gpu/drm/=
msm/adreno/a6xx_catalog.c
> index 2a09a8a8de2a9..256eb56308040 100644
> --- a/drivers/gpu/drm/msm/adreno/a6xx_catalog.c
> +++ b/drivers/gpu/drm/msm/adreno/a6xx_catalog.c
> @@ -1015,7 +1015,8 @@ static const struct adreno_info a6xx_gpus[] =3D {
>  			[ADRENO_FW_GMU] =3D "a630_gmu.bin",
>  		},
>  		.gmem =3D SZ_512K,
> -		.quirks =3D ADRENO_QUIRK_4GB_VA,
> +		.quirks =3D ADRENO_QUIRK_4GB_VA |
> +			  ADRENO_QUIRK_IFPC,

[Severity: Low]
Can enabling ADRENO_QUIRK_IFPC expose a data race on ifpc_counter_last and
ifpc_count introduced by commit "drm/msm/a6xx: Expose GMU IFPC entry count =
in
debugfs"?

a6xx_gmu_pm_resume() calls msm_devfreq_resume() while gpu->needs_hw_init is
still true, so periodic devfreq polling can run concurrently with hw_init():

CPU0                                CPU1
a6xx_gmu_pm_resume()
  msm_devfreq_resume()
...
hw_init()
  /* holds gpu->lock, gmu.lock */
                                    msm_devfreq_get_dev_status()
                                      /* holds df->lock */
                                      a6xx_gpu_busy()
                                        a6xx_ifpc_count_update()
  ifpc_counter_last =3D gmu_read(...)
                                          ifpc_count +=3D cur - ...
                                          ifpc_counter_last =3D cur  <-- ra=
ce

A stale update from a6xx_ifpc_count_update() can overwrite the fresh baseli=
ne
from hw_init() and corrupt subsequent deltas with bogus wrap-around jumps.
In addition, a6xx_debugfs_init() exposes ifpc_count via debugfs_create_u32()
for unlocked reads concurrent with non-atomic updates in
a6xx_ifpc_count_update().

[Severity: Medium]
With ADRENO_QUIRK_IFPC enabled, can a6xx_perfcntr_configure() race with an
in-flight SQE IFPC exit on the shared pwrup_reglist?

This was introduced by commit "drm/msm/a6xx: Restore perf selectors after
IFPC".  msm_perfcntrs_stream_release() leaves the previous stream's SEL
entries in lock->regs[] and included in lock->list_length.  When a new stre=
am
starts, sel_worker() calls a6xx_perfcntr_configure() without disabling IFPC,
which skips cpu_gpu_lock, lowers lock->list_length, and overwrites
lock->regs[] in place:

CPU0                                SQE
                                    /* IFPC exit starts */
                                    reads old lock->list_length
a6xx_perfcntr_configure()
  lock->list_length =3D offset
  dma_wmb()
  perfcntr_select()
    *(*reglist)++ =3D new_reg
    *(*reglist)++ =3D new_val
                                    reads (old_reg, new_val)  <-- torn pair

If old_reg belongs to a counter group not included in the new stream, the
ringbuffer commands emitted by a6xx_perfcntr_configure() never rewrite it,
leaving the wrong countable programmed in that selector register.  Acquiring
cpu_gpu_lock or holding guard(ifpc_disable)(gpu) during the update would
prevent concurrent SQE traversal.

[ ... ]

> @@ -1024,6 +1025,8 @@ static const struct adreno_info a6xx_gpus[] =3D {
>  			.protect =3D &a630_protect,
>  			.gmu_cgc_mode =3D 0x00000222,
>  			.prim_fifo_threshold =3D 0x0018000,
> +			.ifpc_reglist =3D &a630_ifpc_reglist,
> +			.pwrup_reglist =3D &a640_pwrup_reglist,

[Severity: Medium]
Does assigning a640_pwrup_reglist to the A615-family entries mismatch the Q=
oS
register programmed by hw_init()?

The only difference between a630_pwrup_reglist and a640_pwrup_reglist is th=
at
a640_pwrup_reglist saves REG_A6XX_RBBM_GBIF_CLIENT_QOS_CNTL instead of
REG_A6XX_RBBM_VBIF_CLIENT_QOS_CNTL.  However, hw_init() routes A615-family
GPUs (ADRENO_6XX_GEN1) to the VBIF register:

drivers/gpu/drm/msm/adreno/a6xx_gpu.c:hw_init() {
	...
	} else if (adreno_is_a610_family(adreno_gpu) ||
		   adreno_is_a640_family(adreno_gpu) ||
		   adreno_is_a650_family(adreno_gpu)) {
		gpu_write(gpu, REG_A6XX_RBBM_GBIF_CLIENT_QOS_CNTL, 0x3);
	} else if (adreno_is_a7xx(adreno_gpu)) {
		gpu_write(gpu, REG_A6XX_RBBM_GBIF_CLIENT_QOS_CNTL, 0x2120212);
	} else {
		gpu_write(gpu, REG_A6XX_RBBM_VBIF_CLIENT_QOS_CNTL, 0x3);
	}
	...
}

a6xx_patch_pwrup_reglist() then snapshots the unprogrammed
REG_A6XX_RBBM_GBIF_CLIENT_QOS_CNTL value and omits
REG_A6XX_RBBM_VBIF_CLIENT_QOS_CNTL.  Because a6xx_has_gbif() treats A615,
A618, and A619 as GBIF GPUs, memory client QoS arbitration is either lost
after the first IFPC collapse or never initialized to 0x3 before being
restored on every IFPC wake-up.

Should hw_init() include adreno_is_a615_family(adreno_gpu) in the
REG_A6XX_RBBM_GBIF_CLIENT_QOS_CNTL branch, or should these six entries use
a630_pwrup_reglist instead?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-topic-a6xx=
_ifpc-v2-0-84b7f1c14eef@oss.qualcomm.com?part=3D14
