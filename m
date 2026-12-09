Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 104D5606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:35:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mMPAx1OK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 71A4B1123E7;
	Wed,  9 Dec 2026 16:35:16 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E3A811123E7
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:35:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2EC31612F8;
 Wed,  9 Dec 2026 16:35:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8FA81F0092B;
 Wed,  9 Dec 2026 16:35:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796834109;
 bh=V2RGVl76uk+q5NU6uO5R5RsaHbaxcxtcEArp6aEC8yI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=mMPAx1OKDeMhQJqzcAduWBAqL1L5m+XcqAsOA3GXVpkSRwr2MlAtZL2EgoPRQ3Oye
 A2unOIOc92hnNfiV4unR3EYPGn74Lj23zgzwgZjK3oJl9/XT6/tgSnhiCnnTaH2Rze
 73MPfeiBqoS2ZxFcbHX2WD6pTVtKTGQIzvvNQaCbhPRoqVA3JBgKhEn6Y+gCBezqvj
 oZp1Tde5rt0weMzTt1LU4UYueiFp8yFbXefaWneW890iIFHTqC0+fpr+B2tGLcZVBg
 asyHet+xUvpbfE20NSOp7eD2kvfxd4Xl6jHLKZZ70Bsr5FiXQRMkeILuUPtU8f9XIr
 l+u3HpnV2ekdg==
Message-ID: <sashiko-outbox-259168@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 08/17] drm/panthor: Add AW assignment tracking
To: "Karunika Choo" <karunika.choo@arm.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261209161518.3540772-9-karunika.choo@arm.com>
References: <20261209161518.3540772-1-karunika.choo@arm.com>
 <20261209161518.3540772-9-karunika.choo@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 16:35:09 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/panthor: unratelimited dev_warn() under assignment_lock in
  hard IRQ
- [Medium] drm/panthor: unsynchronized pending_aw_request_mask replay
  during probe
- [Low] drm/panthor: initialize __free() variable config in
  arbitration_dt_parse_assigned_aw()
- [Low] drm/panthor: remove stray trailing semicolon after
  to_assigned_sched_idx()
--

commit 19724d3724e05595bf9cd63210d1d5c85ff68d6a
Author: Karunika Choo <karunika.choo@arm.com>

drm/panthor: Add AW assignment tracking

This commit parses arm,partition-assignments and arm,access-window-mask
from the device tree to map access windows to schedulers, routes AW and
scheduler events through that mapping, and tracks pending requests from
unassigned AWs until assignment completes.

> diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.=
c b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c
> index 48016d0d88557..737dad522503b 100644
> --- a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c
> +++ b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c

[ ... ]

> +static int to_assigned_sched_idx(struct panthor_arbitration *adev, u8 aw=
_id)
> +{
> +	int idx =3D -1;
> +
> +	lockdep_assert_held(&adev->assignment_lock);
> +
> +	if (aw_id >=3D AM_ARB_MAX_AW_COUNT) {
> +		dev_err(adev->dev, "Invalid AW ID (%u)", aw_id);
> +		return -EINVAL;
> +	}
> +
> +	idx =3D adev->aw_sched_map[aw_id];
> +	if (idx < 0 || idx >=3D AM_ARB_MAX_PC_COUNT || !adev->sched[idx]) {
> +		dev_warn_ratelimited(adev->dev, "AW%u not assigned to any sched", aw_i=
d);
> +		return -ENOENT;
> +	}
> +
> +	return idx;
> +};

[Severity: Low]
There is a stray trailing semicolon after the closing brace of
to_assigned_sched_idx().

[ ... ]

> +	for (int i =3D 0; ; i++) {
> +		struct fwnode_handle *config __free(fwnode_handle) =3D NULL;
> +		struct fwnode_reference_args ref;
> +		u32 pc_id;
> +
> +		ret =3D fwnode_property_get_reference_args(dev_fwnode(adev->dev),
> +							 DT_ASSIGNMENTS, NULL,
> +							 1, i, &ref);
> +
> +		if (ret =3D=3D -ENOENT) {
> +			if (i =3D=3D 0)
> +				return dev_err_probe(
> +					dev, -EINVAL,
> +					"%s requires at least one valid entry",
> +					DT_ASSIGNMENTS);
> +
> +			/* Dense list. If we hit -ENOENT, we assume end of list */
> +			break;
> +		}
> +
> +		if (ret)
> +			return ret;
> +
> +		config =3D ref.fwnode;

[Severity: Low]
Can config be defined and initialized in a single statement at
config =3D ref.fwnode?  It is not referenced earlier in the loop body, so
declaring struct fwnode_handle *config __free(fwnode_handle) =3D ref.fwnode
there keeps the same scope and follows the Cleanup API convention.

[ ... ]

> +static void arbitration_retry_pending_requests(struct panthor_arbitratio=
n *adev, u32 mask)
> +{
> +	unsigned long aw_mask =3D mask;
> +	u8 aw_id;
> +
> +	for_each_set_bit(aw_id, &aw_mask, AM_ARB_MAX_AW_COUNT) {
> +		int ret;
> +
> +		if (!test_and_clear_bit(aw_id, adev->pending_aw_request_mask))
> +			continue;
> +
> +		ret =3D panthor_arbitration_on_request(adev, aw_id);
> +		if (ret && ret !=3D -EEXIST)
> +			set_bit(aw_id, adev->pending_aw_request_mask);
> +	}
> +}
> +
> +static int arbitration_resource_init(struct panthor_arbitration *adev)
> +{
> +	struct panthor_arbitration_dt_info *dt_info =3D &adev->dt_info;
> +
> +	/*
> +	 * If arm,access-window-mask is not defined or set to 0, assign AWs to
> +	 * PC0 by default.
> +	 */
> +	if (!dt_info->default_aw_masks[0])
> +		dt_info->default_aw_masks[0] =3D AM_ARB_MAX_AW_MASK;
> +
> +	for (int i =3D 0; i < AM_ARB_MAX_PC_COUNT; i++) {
> +		unsigned long pc_aw_mask =3D dt_info->default_aw_masks[i];
> +		u8 aw_id;
> +		int ret;
> +
> +		if (!adev->pc[i] || !adev->sched[i])
> +			continue;
> +
> +		scoped_guard(spinlock_irqsave, &adev->assignment_lock) {
> +			for_each_set_bit(aw_id, &pc_aw_mask, AM_ARB_MAX_AW_COUNT)
> +				adev->aw_sched_map[aw_id] =3D i;
> +		}
> +
> +		ret =3D arbitration_sched_try_start(adev, i);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	arbitration_retry_pending_requests(adev, AM_ARB_MAX_AW_MASK);
> +
> +	return 0;
> +}

[Severity: Medium]
Can concurrent VM_ARB_GPU_REQUEST interrupts race with
arbitration_resource_init() and arbitration_retry_pending_requests() to
replay a stale pending request?

panthor_resource_group_init() unmasks RG interrupts and initiates the
handshake before arbitration_resource_init() runs, so rg_irq_raw_handler()
can set a bit in pending_aw_request_mask while aw_sched_map is still -1.
arbitration_resource_init() then publishes aw_sched_map, drops
assignment_lock, and starts the scheduler before calling
arbitration_retry_pending_requests(), which tests and clears
pending_aw_request_mask outside assignment_lock.  Because
panthor_arbitration_on_request() never clears pending_aw_request_mask for
an assigned AW, a live request can be serviced first and then replayed:

CPU0 (probe)                            CPU1 (<hardirq>)
arbitration_resource_init()
  lock(&adev->assignment_lock)
  aw_sched_map[0] =3D 0
  unlock(&adev->assignment_lock)
  arbitration_sched_try_start(0)
                                        rg_irq_raw_handler()
                                          panthor_arbitration_on_request(0)
                                            sched_on_request(0) -> granted
                                        ... AW0 completes lease -> IDLE ...
  arbitration_retry_pending_requests()
    test_and_clear_bit(0, pending)
    panthor_arbitration_on_request(0)   <-- stale replay grants GPU again

If AW0 is still queued or granted when the replay runs,
panthor_arbitration_sched_on_request() emits a spurious warning; if AW0 has
already entered ARB_SCHED_PHASE_STOPPING or returned to
ARB_SCHED_PHASE_IDLE, the duplicate check does not match and the stale bit
triggers an unrequested GPU grant.

In addition, panthor_arbitration_on_idle() does not clear
pending_aw_request_mask, so a VM_ARB_GPU_STOPPED from an unassigned AW
leaves its pending bit set to be replayed on assignment.

Also, arbitration_resource_init() passes AM_ARB_MAX_AW_MASK instead of only
the newly assigned AWs to arbitration_retry_pending_requests(), which
transiently clears any pending bit for an intentionally unassigned AW, logs
a spurious warning in to_assigned_sched_idx(), and re-sets the bit.

Transferring pending bits for pc_aw_mask into the scheduler under
assignment_lock while the scheduler is still disabled, before calling
arbitration_sched_try_start(), would avoid these races.

>  /* AW to Arbiter events */
>  int panthor_arbitration_on_request(struct panthor_arbitration *adev, u8 =
aw_id)
>  {
> -	/* TODO: AW to PC assignment */
> -	return panthor_arbitration_sched_on_request(adev->sched[0], aw_id);
> +	int idx;
> +
> +	guard(spinlock_irqsave)(&adev->assignment_lock);
> +
> +	idx =3D to_assigned_sched_idx(adev, aw_id);
> +
> +	if (idx =3D=3D -ENOENT) {
> +		set_bit(aw_id, adev->pending_aw_request_mask);
> +
> +		return 0;
> +	} else if (idx < 0) {
> +		return idx;
> +	}
> +
> +	return panthor_arbitration_sched_on_request(adev->sched[idx], aw_id);
>  }

[Severity: High]
Can a guest VM trigger an unratelimited dev_warn() flood in hard IRQ context
while holding the device-wide adev->assignment_lock?

panthor_arbitration_on_request() is called from rg_irq_raw_handler() on
every VM_ARB_GPU_REQUEST message written by a guest to its Access Window,
and now holds adev->assignment_lock with interrupts disabled across
panthor_arbitration_sched_on_request():

drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sched.c:panthor_arb=
itration_sched_on_request() {
	...
	if (test_bit(aw_id, sched->queued_mask) ||
	    (sched->active_aw_id =3D=3D aw_id &&
	     sched->phase !=3D ARB_SCHED_PHASE_STOPPING)) {
		dev_warn(sched->dev, "%s: AW%u already in request queue.",
			 sched->name, aw_id);
		return -EEXIST;
	}
	...
}

Because that dev_warn() (introduced in commit "drm/panthor: Add arbitration
scheduler") is not ratelimited and rg_irq_raw_handler() clears the IRQ
without throttling the AW, a guest that repeatedly sends duplicate
VM_ARB_GPU_REQUEST messages can flood the host kernel log and serial
console with both adev->assignment_lock and sched->lock held and interrupts
disabled, stalling arbitration dispatch across all AWs and partitions and
risking host lockups.  Switching panthor_arbitration_sched_on_request() to
dev_warn_ratelimited() would prevent the log flood.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209161518.3540=
772-1-karunika.choo@arm.com?part=3D8
