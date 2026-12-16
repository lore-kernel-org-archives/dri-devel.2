Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51B1F606A322
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:37:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dCAofuy0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D6B6C112581;
	Wed, 16 Dec 2026 08:37:43 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 177E111256D
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:36:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9235D61F70;
 Wed, 16 Dec 2026 08:36:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 176541F01562;
 Wed, 16 Dec 2026 08:36:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797410162;
 bh=putpm4UhUIktYjFSLcYu5QEzcCcX7MZnpdyWUM6WZ1c=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=dCAofuy0MjxmFXdv1gGJE5FaFr4hWkQsc9VG8mJq1FCLRXO56SGDnRiBMZyDRhh5h
 cgSrd8IaixAgbTRD11/OSx0ZXvU065TnyG8ydxwC8aZoqZPf8EP4ffIBVUg+Z7u/L2
 5pGrMTBZuhLHJa3+7K/pu/uRuKBGH0vKi3e7QPqlPN3gPFLE3HlRQFrFWstq6ddwip
 gN0q1KXMOo2s7U8Q5/wrO9Jq7gy03grext47q+HM8P45kCW7ILtkzEWm7lZJ2ErSbF
 C9sNXk4aNlONX2bi5tV3r7wowKXSSzOfIsARb6rIlH2D8vuqn7ArdLejlwOtvpvcXr
 ngnBqjxw1vEaw==
Message-ID: <sashiko-outbox-272523@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/13] accel: rocket: Reset the NPU before detaching the
 IOMMU on timeout
To: MidG971 <midgy971@gmail.com>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216081143.2332759-10-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
 <20261216081143.2332759-10-midgy971@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 08:36:01 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] accel/rocket: concurrent IOMMU/NPU MMIO accesses during
  rocket_core_reset()
--

commit c2bc1d581de840f4b9a239bfc9cf456ad3875508
Author: Midgy BALON <midgy971@gmail.com>

accel: rocket: Reset the NPU before detaching the IOMMU on timeout

This commit moves iommu_detach_group() out of core->job_lock and after
rocket_core_reset() in rocket_reset() so the NPU AXI master is reset before
the IOMMU stalls transactions.

> diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/roc=
ket_job.c
> index 454d465a39e37..9bc66dbdc36e0 100644
> --- a/drivers/accel/rocket/rocket_job.c
> +++ b/drivers/accel/rocket/rocket_job.c
> @@ -424,14 +424,18 @@ rocket_reset(struct rocket_core *core, struct drm_s=
ched_job *bad)
>  	scoped_guard(mutex, &core->job_lock) {
>  		put_job_ref =3D core->in_flight_job;
> =20
> -		iommu_detach_group(NULL, core->iommu_group);
> -
>  		core->in_flight_job =3D NULL;
>  	}
> =20
> -	/* Proceed with reset now. */
> +	/*
> +	 * Reset first: a wedged AXI master would make the IOMMU detach stall
> +	 * time out.  The reset also wipes the page-table base, so the attached
> +	 * domain is dropped below to force re-attach.
> +	 */
>  	rocket_core_reset(core);
> =20
> +	iommu_detach_group(NULL, core->iommu_group);
> +
>  	if (put_job_ref)
>  		pm_runtime_put_autosuspend(core->dev);

[Severity: Medium]
Can rocket_core_reset() now race with concurrent IOMMU and NPU MMIO accesses
while the AHB/AXI reset lines are asserted?

Before this patch, iommu_detach_group() unlinked the IOMMU from
rk_domain->iommus and masked RK_MMU_INT_MASK before rocket_core_reset() ran.
With the detach moved after the reset, the IOMMU stays attached to the
client's domain and runtime-PM active across the 10 us reset pulse:

CPU0                              CPU1
rocket_reset()                    rocket_ioctl_create_bo()
  rocket_core_reset()               iommu_map_sgtable()
    reset_control_bulk_assert()       ...
    udelay(10)                          rk_iommu_zap_iova()
                                          pm_runtime_get_if_in_use() > 0
                                          rk_iommu_zap_lines()
                                            <-- MMIO write during reset
    reset_control_bulk_deassert()
  iommu_detach_group()

Because RK_MMU_INT_MASK also stays enabled on the shared IRQ line, an IOMMU
fault interrupt can similarly enter rk_iommu_irq() and
rocket_job_irq_handler() while srst_a and srst_h are held asserted.

Issuing MMIO accesses to the IOMMU or NPU register block while their reset
lines are asserted violates hardware reset sequencing and can stall the SoC
interconnect or trigger an SError.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216081143.2332=
759-1-midgy971@gmail.com?part=3D8
