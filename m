Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 980F9606A6A9
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:41:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KHaJbb+X
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F210F112478;
	Wed,  9 Dec 2026 16:41:42 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 94CAC112478
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:41:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 43D354573F;
 Wed,  9 Dec 2026 16:41:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 181821F00A12;
 Wed,  9 Dec 2026 16:41:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796834497;
 bh=JUvICmy90ogY8M0E+TWSzV6lifNwqQv0WRSICbuDk5s=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=KHaJbb+XsEPyyXUMwZq8SnssDPAGPak0C/UCacaHplQ8uUUnFHgIffRWsXbJGkjvL
 5vT+QPVBOifstGyOo+QLZOPs6npXeGZqulLyZniMnuRL75WdIFwaIN7YYt8Gh5Dt2d
 B/bqtB0+Qo3p/W3K+87feOAkdPf3NXDUprUv75lu0UyALpwL/lRjEnPZU32UtY1Q5S
 rhegt4mvRfgrFjwo8DFpVEf8JEjo3cjJnU2HPTXo7W8O+pCswygK8vkkFuIANVEJbh
 MBEf4Wywu3egxwjOsYWAu6Pymd1chG/wjZoEPgnDn2o7bxRaGZJ6f1A6D7nXHISS0K
 oHcySELI8m7aA==
Message-ID: <sashiko-outbox-259178@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 09/17] drm/panthor: Handle partition control
 INVALID_COMMAND interrupt
To: "Karunika Choo" <karunika.choo@arm.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261209161518.3540772-10-karunika.choo@arm.com>
References: <20261209161518.3540772-1-karunika.choo@arm.com>
 <20261209161518.3540772-10-karunika.choo@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 16:41:36 +0000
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
- [High] drm/panthor: unbounded hard-IRQ retries in
  partition_handle_invalid_cmd()
- [Medium] drm/panthor: torn double MMIO read of AM_PART_STATE in
  partition_handle_invalid_cmd()
- [Medium] drm/panthor: unassigned current_aw in window_open() breaks
  recovery
- [Medium] drm/panthor: stale OPEN_WINDOW in last_cmd on
  PART_STATE_RESET
- [Medium] drm/panthor: unlocked AM_PART_IRQ_CLEAR causes stale
  INVALID_COMMAND races
--

commit e07732250023337245c17ad8b022f911a180bee3
Author: Karunika Choo <karunika.choo@arm.com>

drm/panthor: Handle partition control INVALID_COMMAND interrupt

This commit tracks the last partition control command and target access
window, retries rejected commands from the INVALID_COMMAND interrupt
handler, and requests scheduler recovery if an open command finds the
partition open for another window.

> diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_partition_contro=
l.c b/drivers/gpu/drm/panthor/arbitration/panthor_partition_control.c
> index d8fdafbf31864..3b472403f49d1 100644
> --- a/drivers/gpu/drm/panthor/arbitration/panthor_partition_control.c
> +++ b/drivers/gpu/drm/panthor/arbitration/panthor_partition_control.c

[ ... ]

> @@ -162,8 +192,8 @@ static int window_close(struct panthor_partition_cont=
rol *pc)
> =20
>  	pc->closing =3D true;
> =20
> -	gpu_write(pc->iomem, AM_PART_COMMAND,
> -		  AM_PART_SET_COMMAND(PART_CMD_CLOSE_WINDOW));
> +	partition_command_write(pc, AM_PART_SET_COMMAND(PART_CMD_CLOSE_WINDOW),
> +				pc->current_aw);
> =20
>  	return 0;
>  }

[Severity: Medium]
Can a stale PART_CMD_OPEN_WINDOW in pc->last_cmd reopen the window after
window_close(), yield_now(), or yield_idle() returns 0?

window_open() records PART_CMD_OPEN_WINDOW in pc->last_cmd and returns 0
without waiting for AM_PART_STATE to leave PART_STATE_RESET.  If hardware
rejects that open while settling into PART_STATE_RESET, a concurrent
window_close(), yield_now(), or yield_idle() sees PART_STATE_RESET and
returns 0 early without clearing pc->last_cmd, so the scheduler does not
queue retry_work.

When partition_handle_invalid_cmd() later runs for the rejected open,
pc->last_cmd still holds PART_CMD_OPEN_WINDOW for pc->current_aw and
re-issues it, reopening the window until a timeout forces escalation or
silently losing a yield_idle().  Clearing pc->last_cmd or returning -EAGAIN
when a PART_CMD_OPEN_WINDOW is still tracked would prevent the stale retry.

> @@ -188,8 +218,8 @@ static int window_open(struct panthor_partition_contr=
ol *pc, u8 aw_id)
>  		return -EBUSY;
>  	}
> =20
> -	gpu_write(pc->iomem, AM_PART_COMMAND,
> -		  AM_PART_SET_COMMAND(PART_CMD_OPEN_WINDOW) | AM_PART_SET_WINDOW(aw_id=
));
> +	partition_command_write(pc, (AM_PART_SET_COMMAND(PART_CMD_OPEN_WINDOW) |
> +				     AM_PART_SET_WINDOW(aw_id)), aw_id);
> =20
>  	pc->current_aw =3D aw_id;
> =20
>  	return 0;
>  }

[Severity: Medium]
Do the early returns in window_open() leave pc->current_aw as
AW_UNASSIGNED (-1) and break recovery?

When the partition is already in PART_STATE_WINDOW_OPEN, both the
cur_aw =3D=3D aw_id (return 0) and mismatch (return -EBUSY) paths exit befo=
re
setting pc->current_aw.  On -EBUSY, arb_sched_grant_locked() queues
reset_work to call window_close(), which passes pc->current_aw (-1) to
partition_command_write(), causing partition_handle_invalid_cmd() to drop
any retry because pc->last_cmd.aw_id < 0.

When PART_RESET_DONE arrives, partition_handle_reset_done() also reads
aw_id =3D=3D -1 and skips panthor_arbitration_on_stopped(), leaving the
scheduler wedged in ARB_SCHED_PHASE_LOST as close_timer keeps retrying
window_close() against PART_STATE_RESET.

> @@ -201,10 +231,16 @@ static void partition_handle_reset_done(struct pant=
hor_partition_control *pc)
>  	bool notify_stopped =3D false;
>  	int aw_id;
> =20
> +	gpu_write(pc->iomem, AM_PART_IRQ_CLEAR, PART_RESET_DONE);
> +
>  	scoped_guard(spinlock_irqsave, &pc->lock) {
>  		aw_id =3D pc->current_aw;
>  		pc->current_aw =3D AW_UNASSIGNED;
> =20
> +		/* invalidate last command */
> +		pc->last_cmd.aw_id =3D AW_UNASSIGNED;
> +		pc->last_cmd.cmd =3D 0;
> +
>  		/* RESET_DONE from CLOSE_WINDOW */
>  		if (pc->closing)
>  			pc->closing =3D false;
> @@ -216,6 +252,55 @@ static void partition_handle_reset_done(struct panth=
or_partition_control *pc)
>  		panthor_arbitration_on_stopped(dev_get_drvdata(pc->dev), aw_id);
>  }
> =20
> +static void partition_handle_invalid_cmd(struct panthor_partition_contro=
l *pc)
> +{
> +	bool on_err =3D false;
> +	int aw_id;
> +
> +	gpu_write(pc->iomem, AM_PART_IRQ_CLEAR, PART_INVALID_COMMAND);
> +
> +	scoped_guard(spinlock_irqsave, &pc->lock) {

[Severity: Medium]
Can clearing AM_PART_IRQ_CLEAR outside pc->lock allow a stale
PART_INVALID_COMMAND interrupt to be misattributed to a later command or
the next access window?

partition_irq_raw_handler() reads AM_PART_IRQ_STATUS without pc->lock, and
partition_handle_reset_done() never clears PART_INVALID_COMMAND under
pc->lock when invalidating pc->last_cmd:

CPU0                                  CPU1
                                      window_close()
                                        lock(&pc->lock)
                                        partition_state_get() =3D=3D WINDOW=
_OPEN
partition_irq_raw_handler()
  status =3D PART_RESET_DONE
  partition_handle_reset_done()
    clear PART_RESET_DONE
    lock(&pc->lock) [waits]
                                        partition_command_write()
                                          -> HW latches PART_INVALID_COMMAND
                                        unlock(&pc->lock)
    clear last_cmd, current_aw
    unlock(&pc->lock)
    panthor_arbitration_on_stopped()
      ... -> window_open(pc, aw1)
  <re-enters on stale PART_INVALID_COMMAND>
  partition_handle_invalid_cmd()
    retries OPEN_WINDOW(aw1)          <-- spurious retry mid-open

Similarly, clearing PART_INVALID_COMMAND before taking pc->lock in
partition_handle_invalid_cmd() allows another CPU to submit a new command
for the same AW in that window, causing either a spurious retry of an
accepted command or a second retry from a re-latched interrupt.  Clearing
PART_INVALID_COMMAND under pc->lock in both handlers (and when superseding
pc->last_cmd) would close both races.

[ ... ]

> +		switch (AM_PART_GET_COMMAND(pc->last_cmd.cmd)) {
> +		case PART_CMD_YIELD_IDLE:
> +		case PART_CMD_YIELD_NOW:
> +		case PART_CMD_CLOSE_WINDOW:
> +			if (partition_state_get(pc) !=3D PART_STATE_RESET) {
> +				partition_command_write(pc, pc->last_cmd.cmd,
> +							pc->last_cmd.aw_id);
> +				return;
> +			}
> +			break;
> +		case PART_CMD_OPEN_WINDOW:
> +			if (partition_state_get(pc) !=3D PART_STATE_WINDOW_OPEN) {
> +				partition_command_write(pc, pc->last_cmd.cmd,
> +							pc->last_cmd.aw_id);
> +				return;

[Severity: High]
Can immediately re-issuing rejected commands here cause an unbounded
hard-IRQ storm?

partition_irq_raw_handler() is registered as a non-threaded hard-IRQ
handler on an IRQF_SHARED line and returns IRQ_HANDLED whenever status is
non-zero, so spurious-IRQ throttling will not intervene.  While hardware is
in a transitional state such as PART_STATE_WINDOW_CLOSED (for yield/close)
or PART_STATE_WINDOW_OPENING (for open), the state checks stay true and
every immediate write is rejected again, immediately re-asserting
PART_INVALID_COMMAND.

This pins the CPU at 100% hard-IRQ utilization for the entire transition
(up to PART_STATE_TRANSITION_TIMEOUT_US, 5 s), starving timers, workqueues,
and shared IRQ handlers, and livelocks the CPU if hardware stalls or keeps
rejecting PART_CMD_OPEN_WINDOW in PART_STATE_RESET (where window_close()
returns 0 without clearing pc->last_cmd).  Deferring retries with backoff
and a retry cap (for example via a timer or delayed work) would avoid
spinning in hard-IRQ context.

> +			} else if (partition_aw_get(pc) =3D=3D pc->last_cmd.aw_id) {
> +				return;
> +			}
> +
> +			on_err =3D true;
> +			aw_id =3D pc->last_cmd.aw_id;

[Severity: Medium]
Should AM_PART_STATE be read once here instead of calling
partition_state_get() and partition_aw_get() separately?

Both helpers perform independent gpu_read() calls on AM_PART_STATE even
though the state and window fields live in the same register.  If hardware
transitions out of PART_STATE_WINDOW_OPEN and clears the window field to 0
between the two reads, a non-zero aw_id triggers a spurious scheduler reset
via panthor_arbitration_notify_err(), while aw_id 0 falsely matches and
silently drops the PART_CMD_OPEN_WINDOW retry.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209161518.3540=
772-1-karunika.choo@arm.com?part=3D9
