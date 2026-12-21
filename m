Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4816606A681
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 15:34:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jiz/XeKD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2E24910F749;
	Mon, 21 Dec 2026 15:34:01 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 616CD10E126
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 15:33:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 89171609E2;
 Mon, 21 Dec 2026 15:33:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D0751F000DC;
 Mon, 21 Dec 2026 15:33:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797867234;
 bh=T1TmAQC6kCXMVjyzjVR9xutP/rBTl6d5wxoE6/Cepdc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=jiz/XeKD31KZEkCe2exSW/w3qjuT0QSd3azNGxQez6u0xN/exIw/ql7Xc/BJapqYZ
 COoNFoRc6Rl6N9KgjaHknBVopRolvNmHMrtAHjJmjQk8cWxWUT608naNJtFUcB3+2f
 TcRnN/qQsThL5c07aOT5/7k7OFNbpd2/kKKFhLMwsvAj6McIlokN/cLiwxn+dGqofo
 7QAd4zes7A0Bs91ZxZ5GkhbxARMODvfOXMe+S6BU0OJ0MqPQMrd3Z+sBbAvuJ4xEcA
 3407VkqfovDZM78+ARSPEWGvNCAGSoQKj3cvkA0BGxBAQmQX+xqagu59/1qwd4tcfV
 7bphO110vyCmw==
Message-ID: <sashiko-outbox-281886@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/panthor: Fix CS_TILER_OOM ack handling
To: "Ketil Johnsen" <ketil.johnsen@arm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261221151619.34046-1-ketil.johnsen@arm.com>
References: <20261221151619.34046-1-ketil.johnsen@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 15:33:53 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/panthor: stale group->tiler_oom bits fabricate CS_TILER_OOM
  on resume
- [Medium] drm/panthor: group_process_tiler_oom() ignores non-active
  group state
--

commit 889b23a071e5c919a80b1d74b5f1a6452a2f07ef
Author: Ketil Johnsen <ketil.johnsen@arm.com>

drm/panthor: Fix CS_TILER_OOM ack handling

This commit preserves group->tiler_oom across group suspend/resume under
events_lock so cs_slot_prog_locked() avoids accidentally acknowledging a
pending CS_TILER_OOM on resume, and checks (req ^ ack) & CS_TILER_OOM in
group_process_tiler_oom() to handle the temporary cleared state after
resume.

> diff --git a/drivers/gpu/drm/panthor/panthor_sched.c b/drivers/gpu/drm/pa=
nthor/panthor_sched.c
> index c46f69ade7a06..7b92f46267349 100644
> --- a/drivers/gpu/drm/panthor/panthor_sched.c
> +++ b/drivers/gpu/drm/panthor/panthor_sched.c

[ ... ]

> @@ -1122,13 +1125,19 @@ cs_slot_prog_locked(struct panthor_device *ptdev,=
 u32 csg_id, u32 cs_id)
>  	cs_iface->input->config =3D CS_CONFIG_PRIORITY(queue->priority) |
>  				  CS_CONFIG_DOORBELL(queue->doorbell_id);
>  	cs_iface->input->ack_irq_mask =3D ~0;
> -	panthor_fw_update_reqs(cs_iface, req,
> -			       CS_IDLE_SYNC_WAIT |
> -			       CS_IDLE_EMPTY |
> -			       CS_STATE_START,
> -			       CS_IDLE_SYNC_WAIT |
> -			       CS_IDLE_EMPTY |
> -			       CS_STATE_MASK);
> +
> +	spin_lock(&ptdev->scheduler->events_lock);
> +
> +	/* Make sure we don't accidentally ack any pending tiler OOM events */
> +	if (group->tiler_oom & BIT(cs_id))
> +		req_val |=3D ~cs_iface->output->ack & CS_TILER_OOM;
> +	else
> +		req_val |=3D cs_iface->output->ack & CS_TILER_OOM;
> +
> +	panthor_fw_update_reqs(cs_iface, req, req_val, req_mask);
> +
> +	spin_unlock(&ptdev->scheduler->events_lock);

[Severity: High]
Can a stale bit stay set in group->tiler_oom and later fabricate a
spurious CS_TILER_OOM mismatch on resume?

group_unbind_locked() cancels tiler_oom_work without clearing
group->tiler_oom, and group_tiler_oom_work() no longer clears it either.
When the group resumes, cs_slot_prog_locked() keeps the bit set; if
firmware clears CS_TILER_OOM on resume and does not re-raise it,
tiler_oom_work never runs again and BIT(cs_id) stays set permanently.
The second events_lock else branch in group_process_tiler_oom() also
leaves BIT(cs_id) set if CS_TILER_OOM is gone after panthor_heap_grow().

On a later resume with no pending OOM, cs_slot_prog_locked() sees that
stale bit and forces req opposite to ack for CS_TILER_OOM.  Any later CS
IRQ or OOM on another queue then runs group_process_tiler_oom() against
stale or zeroed cs_iface->output->heap_* fields and marks the queue fatal
in group->fatal_queues, killing a healthy group.  Conversely, if firmware
later toggles ack for a genuine OOM, ack matches the fabricated req bit
and the real OOM is silently dropped until timeout.

[ ... ]

> @@ -1508,22 +1517,40 @@ static int group_process_tiler_oom(struct panthor=
_group *group, u32 cs_id)
>  		struct panthor_fw_cs_iface *cs_iface;
> =20
>  		cs_iface =3D panthor_fw_get_cs_iface(ptdev, csg_id, cs_id);
> -		heaps =3D panthor_vm_get_heap_pool(group->vm, false);
> -		heap_address =3D cs_iface->output->heap_address;
> -		vt_start =3D cs_iface->output->heap_vt_start;
> -		vt_end =3D cs_iface->output->heap_vt_end;
> -		frag_end =3D cs_iface->output->heap_frag_end;
> -		renderpasses_in_flight =3D vt_start - frag_end;
> -		pending_frag_count =3D vt_end - frag_end;
> +
> +		spin_lock(&sched->events_lock);
> +
> +		if ((cs_iface->input->req ^ cs_iface->output->ack) & CS_TILER_OOM) {
> +			heap_address =3D cs_iface->output->heap_address;
> +			vt_start =3D cs_iface->output->heap_vt_start;
> +			vt_end =3D cs_iface->output->heap_vt_end;
> +			frag_end =3D cs_iface->output->heap_frag_end;
> +			renderpasses_in_flight =3D vt_start - frag_end;
> +			pending_frag_count =3D vt_end - frag_end;
> +		} else {

[ ... ]

> @@ -1559,11 +1586,27 @@ static int group_process_tiler_oom(struct panthor=
_group *group, u32 cs_id)
>  		csg_iface =3D panthor_fw_get_csg_iface(ptdev, csg_id);
>  		cs_iface =3D panthor_fw_get_cs_iface(ptdev, csg_id, cs_id);
> =20
> -		cs_iface->input->heap_start =3D new_chunk_va;
> -		cs_iface->input->heap_end =3D new_chunk_va;
> -		panthor_fw_update_reqs(cs_iface, req, cs_iface->output->ack, CS_TILER_=
OOM);
> -		panthor_fw_toggle_reqs(csg_iface, doorbell_req, doorbell_ack, BIT(cs_i=
d));
> -		panthor_fw_ring_csg_doorbells(ptdev, BIT(csg_id));
> +		spin_lock(&sched->events_lock);
> +
> +		if ((cs_iface->input->req ^ cs_iface->output->ack) & CS_TILER_OOM) {
> +			cs_iface->input->heap_start =3D new_chunk_va;
> +			cs_iface->input->heap_end =3D new_chunk_va;
> +			panthor_fw_update_reqs(cs_iface, req,
> +					       cs_iface->output->ack,
> +					       CS_TILER_OOM);
> +
> +			group->tiler_oom &=3D ~BIT(cs_id);
> +
> +			spin_unlock(&sched->events_lock);
> +
> +			panthor_fw_toggle_reqs(csg_iface, doorbell_req,
> +					       doorbell_ack, BIT(cs_id));
> +			panthor_fw_ring_csg_doorbells(ptdev, BIT(csg_id));
> +
> +			new_chunk_va =3D 0;
> +		} else {
> +			spin_unlock(&sched->events_lock);
> +		}

[Severity: Medium]
Should group_process_tiler_oom() also check that group->state is
PANTHOR_CS_GROUP_ACTIVE before acting on CS_TILER_OOM?

If tick_ctx_apply() aborts early on a group_bind_locked() error or a CSG
timeout, tick_ctx_cleanup() leaves already-bound groups with csg_id >=3D 0
and group->state =3D=3D PANTHOR_CS_GROUP_SUSPENDED while releasing
sched->lock before reset work runs:

tick_work()                       group_tiler_oom_work()
mutex_lock(&sched->lock)
  tick_ctx_apply()
    group_bind_locked(G1, ...)
    cs_slot_prog_locked()
      req ^=3D ack (CS_TILER_OOM)
    group_bind_locked(G2, ...) -> err
    panthor_device_schedule_reset()
    return
  tick_ctx_cleanup()
mutex_unlock(&sched->lock)
                                  group_process_tiler_oom(G1, cs_id)
                                    mutex_lock(&sched->lock)
                                    csg_id >=3D 0, (req ^ ack) & CS_TILER_O=
OM
                                    read stale cs_iface->output->heap_*
                                      <-- G1 is still SUSPENDED

In the first lock section, reading stale or zeroed output registers fails
validation and kills the innocent group via group->fatal_queues.  In the
second lock section, it acks CS_TILER_OOM on a non-active slot, drops
new_chunk_va without returning it to the heap, and clears
group->tiler_oom so the post-reset cs_slot_prog_locked() forces req =3D=3D
ack and accidentally acks the suspend buffer's pending OOM.  Checking
group->state =3D=3D PANTHOR_CS_GROUP_ACTIVE alongside csg_id >=3D 0 in both
sections avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221151619.3404=
6-1-ketil.johnsen@arm.com?part=3D1
