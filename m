Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1C3C606A69B
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:42:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a2cBfEqJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 48D5B10EBED;
	Wed,  9 Dec 2026 16:42:16 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 528D510EBED
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:42:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8342E618BC;
 Wed,  9 Dec 2026 16:42:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27D9E1F00ACD;
 Wed,  9 Dec 2026 16:42:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796834528;
 bh=o1tW0vEccd8zLqYkO8fciI8FwVSpWV06JBM1rlTWVq4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=a2cBfEqJqSltsHrucGSW5zPoLD6p3puU44N/b47iBVdJv1LsJT1Tg9cf7msiGxEbL
 1SB7sW/XcWbFaCCbTXHVD94wADQxLnJJ1r+GSrRkBaVvs4uaxcT6czpGrk79xM8adi
 H61rz3yNXb0fdhPL5FiI5dJNUeBc02GC7gA7ildzD0ByP0LDG/pnXzZlE6L/OlQRv3
 7ifLMnUy1Hc6qnMcmoPn2Zq1nLGBF4DjTFz6cYg5OEjD8EDNMeJqlpPG9eKFUJRjiI
 GqkA93UUIXULyztkM7d+mGwrJOFcADnRg/n6ey/+TRvrz9v/P5/LMw5ZOSdq3XAA+O
 wcYxf+toec9YA==
Message-ID: <sashiko-outbox-259179@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 07/17] drm/panthor: Route arbitration events
To: "Karunika Choo" <karunika.choo@arm.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261209161518.3540772-8-karunika.choo@arm.com>
References: <20261209161518.3540772-1-karunika.choo@arm.com>
 <20261209161518.3540772-8-karunika.choo@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 16:42:07 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/panthor: missing runtime PM refs during arbitration cuts
  off active AWs
- [High] drm/panthor: PART_STATE_RESET return 0 drops commands or wedges
  scheduler
- [Medium] drm/panthor: unthrottled retry loop with no timeout in
  arb_sched_retry_work()
- [Medium] drm/panthor: panthor_arbitration_sched_on_request() drops
  requests on close
- [Medium] drm/panthor: unratelimited dev_warn() in IRQ on guest
  arbitration messages
--

commit 0c96299453a209027b3b7e466a9fdedcb5136a69
Author: Karunika Choo <karunika.choo@arm.com>

drm/panthor: Route arbitration events

This commit wires resource-group messages and partition reset-done
notifications into the arbitration scheduler, and connects the scheduler
grant, stop, and close callbacks to partition control.

> diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.=
c b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c
> index f26dcdcbc9198..48016d0d88557 100644
> --- a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c
> +++ b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c
> @@ -57,20 +57,42 @@ static int panthor_arbitration_runtime_resume(struct =
device *dev)
>  	return 0;
>  }
> =20
> +/* AW to Arbiter events */
> +int panthor_arbitration_on_request(struct panthor_arbitration *adev, u8 =
aw_id)
> +{
> +	/* TODO: AW to PC assignment */
> +	return panthor_arbitration_sched_on_request(adev->sched[0], aw_id);
> +}

[Severity: High]
Should active or queued access window leases hold a runtime PM reference on
adev->dev?

panthor_arbitration_probe() enables runtime autosuspend with a 100 ms delay
and drops its probe reference via pm_runtime_put_autosuspend(), while
nothing in the arbitration request or grant path acquires one.  When no
host gpu child holds the device awake, panthor_arbitration_runtime_suspend()
fires after 100 ms, forcibly stops any active access window, and masks
resource-group interrupts (AM_RG_IRQ_MASK =3D 0) before the parent
panthor_system gates clocks and regulators.

Once those interrupts are masked and power is off, guest VMs can no longer
raise VM_ARB_GPU_REQUEST to wake the arbiter or obtain GPU access.

[ ... ]

>  int panthor_arbitration_on_stop(struct panthor_arbitration *adev, u8 sch=
ed_id)
>  {
> -	return 0;
> +	/* TODO: AW to PC assignment */
> +	return panthor_partition_control_yield_now(adev->pc[0]);
>  }

[Severity: Medium]
Can wiring panthor_arbitration_on_stop() and panthor_arbitration_on_close()
to yield_now() and window_close() trigger an unthrottled busy-spin in
arb_sched_retry_work()?

Both yield_now() and window_close() return -EAGAIN whenever AM_PART_STATE
is not PART_STATE_WINDOW_OPEN, for example right after window_open() writes
PART_CMD_OPEN_WINDOW while hardware is still in PART_STATE_WINDOW_OPENING.
On -EAGAIN, arb_sched_stop_locked() and arb_sched_close_locked() skip
starting stop_timer or close_timer and queue sched->retry_work as a plain
work_struct with no delay, backoff, or retry limit.

arb_sched_retry_work() then re-invokes the same path under
spin_lock_irqsave(&sched->lock), spinning a kworker with local IRQs
disabled for the whole transition, or forever if hardware stalls.

Using a delayed_work with a retry cap, or arming the timeout timer on
-EAGAIN, would bound the retries.

> =20
>  int panthor_arbitration_on_close(struct panthor_arbitration *adev, u8 sc=
hed_id)
>  {
> -	return 0;
> +	/* TODO: AW to PC assignment */
> +	return panthor_partition_control_close_window(adev->pc[0]);
>  }

[Severity: High]
Can returning 0 from window_close() and yield_now() on PART_STATE_RESET
silently drop commands or wedge the scheduler?

drivers/gpu/drm/panthor/arbitration/panthor_partition_control.c:window_clos=
e() {
	if (partition_state_get(pc) =3D=3D PART_STATE_RESET)
		return 0;
}

window_open() writes PART_CMD_OPEN_WINDOW and returns immediately, so a
follow-up yield_now() or window_close() can observe PART_STATE_RESET and
return 0 without writing AM_PART_COMMAND, leaving the scheduler to stall
until its 1000 ms timer expires.

Worse, if hardware is already in PART_STATE_RESET while sched->active_aw_id
is still set, arb_sched_close_locked() treats the 0 return as an in-flight
close and arms close_timer waiting for PART_RESET_DONE.

When close_timer expires, panthor_arbitration_sched_on_close_timeout()
queues reset_work -> arb_sched_force_close_locked() ->
arb_sched_close_locked() -> window_close(), repeating the cycle and
wedging arbitration in ARB_SCHED_PHASE_LOST forever.

[ ... ]

> diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.c=
 b/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.c
> index e413cfd9e6d25..26b22461f6d39 100644
> --- a/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.c
> +++ b/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.c
> @@ -163,10 +163,10 @@ static void rg_handle_message(struct panthor_resour=
ce_group *rg, u8 aw_id,
> =20
>  	switch (msg_id) {
>  	case VM_ARB_GPU_REQUEST:
> -		/* TODO: on_request */
> +		panthor_arbitration_on_request(dev_get_drvdata(rg->dev), aw_id);
>  		break;
>  	case VM_ARB_GPU_STOPPED:
> -		/* TODO: on_idle */
> +		panthor_arbitration_on_idle(dev_get_drvdata(rg->dev), aw_id);
>  		break;

[Severity: Medium]
Can panthor_arbitration_sched_on_request() drop a valid VM_ARB_GPU_REQUEST
if it arrives while the previous lease is still closing?

VM_ARB_GPU_STOPPED calls panthor_arbitration_sched_on_idle(), which sets
sched->phase to ARB_SCHED_PHASE_CLOSING and keeps sched->active_aw_id set
until PART_RESET_DONE arrives on the separate partition control IRQ.

If the access window resumes and sends VM_ARB_GPU_REQUEST before
PART_RESET_DONE arrives, panthor_arbitration_sched_on_request() returns
-EEXIST because only ARB_SCHED_PHASE_STOPPING is exempted, not
ARB_SCHED_PHASE_CLOSING or ARB_SCHED_PHASE_LOST.

rg_handle_message() discards the error, leaving the access window stalled
until its 5 second request timeout expires.

>  	default:
>  		dev_warn(rg->dev, "Invalid message (0x%llx)", message);

[Severity: Medium]
Should the dev_warn() calls reachable from guest messages in
rg_handle_message() and panthor_arbitration_sched_on_request() be
ratelimited?

rg_handle_message() runs in hard IRQ context from rg_irq_raw_handler(),
and panthor_arbitration_sched_on_request() logs an unratelimited
dev_warn() under spin_lock_irqsave(&sched->lock) on duplicate requests.

An untrusted guest VM can spam duplicate VM_ARB_GPU_REQUEST messages or
invalid message IDs to flood the host kernel log and stall hard IRQ
handling and other VMs' arbitration.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209161518.3540=
772-1-karunika.choo@arm.com?part=3D7
