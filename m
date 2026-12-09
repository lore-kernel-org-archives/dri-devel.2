Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA78E606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:33:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EQ8dR8KH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3482910EB2D;
	Wed,  9 Dec 2026 16:33:36 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1103B10EB2D
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:33:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 45560612F8;
 Wed,  9 Dec 2026 16:33:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0A5B1F00936;
 Wed,  9 Dec 2026 16:33:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796834008;
 bh=+kSN5Pl/kDtbuNkcMvIG7+iitW+Yry6lKZvJQg3qTGI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=EQ8dR8KHjBjYPBL0b4Tyg7dx3W4nFyzOh92CJzkwOw7AdiRlTEStALW9sXJUPPc/n
 M98n5MdtAVyeMVrKJCQA65qoKRONTT1oBNKr+wOnXLB0+G3gRi8h+TldFuQTKAWEFC
 YO/R1TureZXXIraM3ucr8xzbtavR+54NoLFencLiAu3ZGvalY3083ZCjICidGordHf
 NfonKk4OeDUdy21f9KEVoyGyenE1wVr0WXLQ+lGxynbPlzvnHNdh+D9UiDHS0UsbvG
 xGs7zZtK3UTPy+hosXgqPVgt53+zbWE4rbkZQRKPMAi5dRzaLB7ctpc8u7rjg88wkl
 XTGylRyX08FwQ==
Message-ID: <sashiko-outbox-259164@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 10/17] drm/panthor: Request AW to yield GPU access on
 idle
To: "Karunika Choo" <karunika.choo@arm.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261209161518.3540772-11-karunika.choo@arm.com>
References: <20261209161518.3540772-1-karunika.choo@arm.com>
 <20261209161518.3540772-11-karunika.choo@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 16:33:27 +0000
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
- [High] drm/panthor: IRQ storm retrying commands in
  partition_handle_invalid_cmd()
- [Medium] drm/panthor: yield_idle() drops YIELD_IDLE during
  PART_STATE_RESET
- [Medium] drm/panthor: zero-delay retry_work busy-loops during
  PART_STATE_WINDOW_OPENING
- [Medium] drm/panthor: panthor_arbitration_sched_on_request() drops AW
  re-requests
- [Low] drm/panthor: unreachable IDLE/GRANTING cases in
  arb_sched_retry_work()
--

commit 64a4479e9c67693b96b27156663421eb2733fb2f
Author: Karunika Choo <karunika.choo@arm.com>

drm/panthor: Request AW to yield GPU access on idle

This commit wires up panthor_partition_control_yield_idle() in the
arbitration scheduler so that YIELD_IDLE is sent to the active access
window whenever other access windows are waiting in the request queue.

> diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.=
c b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c
> index f422d2cd240c6..4bbab9c57024d 100644
> --- a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c
> +++ b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c
> @@ -318,6 +318,11 @@ int panthor_arbitration_on_close(struct panthor_arbi=
tration *adev, u8 sched_id)
>  	return panthor_partition_control_close_window(adev->pc[sched_id]);
>  }
> =20
> +int panthor_arbitration_notify_yield_idle(struct panthor_arbitration *ad=
ev, u8 sched_id)
> +{
> +	return panthor_partition_control_yield_idle(adev->pc[sched_id]);
> +}
> +

[Severity: High]
Can wiring up panthor_partition_control_yield_idle() trigger a hard-IRQ
storm in partition_handle_invalid_cmd()?

yield_idle() writes PART_CMD_YIELD_IDLE after checking for
PART_STATE_WINDOW_OPEN.  If the active AW yields on idle and hardware
moves to PART_STATE_WINDOW_CLOSED before latching AM_PART_COMMAND,
hardware raises PART_INVALID_COMMAND:

drivers/gpu/drm/panthor/arbitration/panthor_partition_control.c:partition_h=
andle_invalid_cmd() {
	...
	gpu_write(pc->iomem, AM_PART_IRQ_CLEAR, PART_INVALID_COMMAND);
	...
		switch (AM_PART_GET_COMMAND(pc->last_cmd.cmd)) {
		case PART_CMD_YIELD_IDLE:
		case PART_CMD_YIELD_NOW:
		case PART_CMD_CLOSE_WINDOW:
			if (partition_state_get(pc) !=3D PART_STATE_RESET) {
				partition_command_write(pc, pc->last_cmd.cmd,
							pc->last_cmd.aw_id);
				return;
			}
			break;

Because PART_STATE_WINDOW_CLOSED is not PART_STATE_RESET, this clears the
IRQ and immediately re-writes PART_CMD_YIELD_IDLE in hard-IRQ context with
no delay or retry bound.  Hardware rejects it again until reset finishes,
which can starve the host CPU or trip the spurious-IRQ detector.  The
PART_CMD_OPEN_WINDOW branch has the same issue while the partition is in
transitional states.

Only retrying yield/close commands in PART_STATE_WINDOW_OPEN (or bounding
and deferring retries out of hard-IRQ context) would prevent the storm.

> diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sche=
d.c b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sched.c
> index 16bd0fac2514e..f137b73deaa32 100644
> --- a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sched.c
> +++ b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sched.c

[ ... ]

> @@ -186,6 +187,17 @@ static void arb_sched_queue_retry_work(struct pantho=
r_arbitration_sched *sched,
>  		arb_sched_queue_work(sched, &sched->retry_work);
>  }
> =20
> +static void arb_sched_yield_idle_locked(struct panthor_arbitration_sched=
 *sched)
> +{
> +	int ret;
> +
> +	lockdep_assert_held(&sched->lock);
> +
> +	ret =3D panthor_arbitration_notify_yield_idle(to_adev(sched), sched->id=
);
> +	if (ret =3D=3D -EAGAIN)
> +		arb_sched_queue_retry_work(sched, PANTHOR_ARB_WORK_YIELD_IDLE);
> +}

[Severity: Medium]
Will arb_sched_queue_retry_work() busy-loop sched->wq while the partition
is opening?

On every contended grant, arb_sched_next_locked() invokes
arb_sched_yield_idle_locked() right after window_open(), so AM_PART_STATE
is typically still PART_STATE_WINDOW_OPENING and yield_idle() returns
-EAGAIN.  Because retry_work is a plain work_struct and
arb_sched_retry_work() clears pending_retry_work before calling
arb_sched_yield_idle_locked(), it immediately re-queues itself with zero
delay.

That spins the kworker at 100% CPU for the entire window-opening
transition, repeatedly disabling local IRQs under sched->lock and
pc->lock.  Using delayed_work with a short backoff, like
rg->msg_retry_work in panthor_resource_group.c, would avoid the busy loop.

[ ... ]

> @@ -382,6 +394,10 @@ static int arb_sched_next_locked(struct panthor_arbi=
tration_sched *sched)
> =20
>  	arb_sched_grant_locked(sched);
> =20
> +	if (sched->phase =3D=3D ARB_SCHED_PHASE_GRANTED &&
> +	    !kfifo_is_empty(&sched->queue))
> +		arb_sched_yield_idle_locked(sched);
> +
>  	wake_up_all(&sched->waitqueue);

[Severity: Medium]
Can arb_sched_next_locked() silently drop PART_CMD_YIELD_IDLE if hardware
is still in PART_STATE_RESET?

arb_sched_grant_locked() calls window_open(), which writes
PART_CMD_OPEN_WINDOW asynchronously and returns 0 without waiting for
AM_PART_STATE to leave PART_STATE_RESET.  When arb_sched_yield_idle_locked()
runs on the next line, yield_idle() treats PART_STATE_RESET as success:

drivers/gpu/drm/panthor/arbitration/panthor_partition_control.c:yield_idle(=
) {
	...
	if (partition_state_get(pc) =3D=3D PART_STATE_RESET)
		return 0;

	if (partition_state_get(pc) !=3D PART_STATE_WINDOW_OPEN)
		return -EAGAIN;

Because yield_idle() returns 0 instead of -EAGAIN (and reads AM_PART_STATE
twice), no retry work is queued and later requests cannot recover it once
kfifo_len(&sched->queue) > 1.  An idle active AW then holds the GPU until
grant_timer expires (1000 ms by default), stalling waiting AWs.

[ ... ]

> @@ -431,6 +447,12 @@ static void arb_sched_retry_work(struct work_struct =
*work)
>  		return;
> =20
>  	switch (sched->phase) {
> +	case ARB_SCHED_PHASE_IDLE:
> +	case ARB_SCHED_PHASE_GRANTING:
> +	case ARB_SCHED_PHASE_GRANTED:
> +		if (test_bit(PANTHOR_ARB_WORK_YIELD_IDLE, work_tmp))
> +			arb_sched_yield_idle_locked(sched);
> +		break;

[Severity: Low]
Are ARB_SCHED_PHASE_IDLE and ARB_SCHED_PHASE_GRANTING reachable here?

PANTHOR_ARB_WORK_YIELD_IDLE is only queued in ARB_SCHED_PHASE_GRANTED, and
returning to ARB_SCHED_PHASE_IDLE in arb_sched_on_stopped_locked() bumps
sched->epoch, resets active_aw_id, and zeros pending_retry_work.  Dropping
those two case labels would match the ARB_SCHED_PHASE_GRANTED invariant.

[ ... ]

> @@ -551,8 +573,18 @@ int panthor_arbitration_sched_on_request(struct pant=
hor_arbitration_sched *sched
>  	 * Grant timer for the current AW has previously expired, request it to
>  	 * yield the GPU.
>  	 */
> -	if (sched->grant_previously_expired)
> +	if (sched->grant_previously_expired) {
>  		arb_sched_request_stop_locked(sched);
> +		return 0;
> +	}
> +
> +	/*
> +	 * GPU was previously granted to a lone requesting AW, YIELD_IDLE was
> +	 * not sent to it. Send YIELD_IDLE to it now that multiple AWs are
> +	 * requesting for the GPU.
> +	 */
> +	if (sched->phase =3D=3D ARB_SCHED_PHASE_GRANTED && kfifo_len(&sched->qu=
eue) =3D=3D 1)
> +		arb_sched_yield_idle_locked(sched);
> =20
>  	return 0;
>  }

[Severity: Medium]
Can panthor_arbitration_sched_on_request() drop a valid re-request after
PART_CMD_YIELD_IDLE?

Sending YIELD_IDLE keeps sched->phase in ARB_SCHED_PHASE_GRANTED, but
panthor_arbitration_sched_on_request() rejects requests from active_aw_id
with -EEXIST whenever sched->phase !=3D ARB_SCHED_PHASE_STOPPING:

AW / rg IRQ                           Partition control IRQ
panthor_aw_handle_window_closed()
  panthor_aw_request()
    VM_ARB_GPU_REQUEST
      panthor_arbitration_sched_on_request()
        phase =3D=3D ARB_SCHED_PHASE_GRANTED
        returns -EEXIST  <-- request dropped
                                      partition_handle_reset_done()
                                        panthor_arbitration_on_stopped()

Because rg_handle_message() ignores the -EEXIST return and there is no
NACK for VM_ARB_GPU_REQUEST, the AW stays stuck in
PANTHOR_AW_STATE_GPU_REQUEST until the 5-second timeout expires with
-ETIMEDOUT.  The same -EEXIST drop also happens in ARB_SCHED_PHASE_CLOSING
and ARB_SCHED_PHASE_LOST before PART_RESET_DONE clears active_aw_id.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209161518.3540=
772-1-karunika.choo@arm.com?part=3D10
