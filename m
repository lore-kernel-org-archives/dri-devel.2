Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E99B606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 13:54:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O6ZbG0re
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A70FF10E95B;
	Sun, 20 Dec 2026 13:54:46 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D5E3210E8A7;
 Sun, 20 Dec 2026 13:54:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0A3B060F34;
 Sun, 20 Dec 2026 13:54:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BAF31F000D9;
 Sun, 20 Dec 2026 13:54:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797774878;
 bh=NC0FLeuFdJpVa98zyThvLNpUUw51cB3rF0SafeIxasE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=O6ZbG0reqqiOZSkpyxo6O/UptjkXc79I1p/bwOySRBKHC/7oKlQBKaY8W40rFEgsw
 7vuXTWkDKJca+yrfjsvloVah2YSeN0BDTOPbHlFYVH029oQMJ3sHjObnBkN1WI4vYl
 RZ7aBkG5Le11PAY5WlnpCn7Ck8sYRjhazXB9FZ4z2a9L7uWmIryl1Uyci7Sfqs/L+n
 AoMXXQr7jA9C0PQG4UDZwN36bQf6PRVVkEaAjMeYLC1TBUsxl9G7DI8oCpQwACnL6L
 CO6I1WjI+SR9G9mkzSzfkuDf/twqnM0O9P+YZRaEJY+BX0RVpIjpTAL3rloaetEm/q
 tPKq5ac92D1qQ==
Message-ID: <sashiko-outbox-280400@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/i915/gvt: Hold gvt->sched_lock in
 intel_vgpu_queue_workload()
To: "Runyu Xiao" <runyu.xiao@seu.edu.cn>
Cc: intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261220134243.4173531-1-runyu.xiao@seu.edu.cn>
References: <20261220134243.4173531-1-runyu.xiao@seu.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 13:54:38 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/i915/gvt: redundant gvt->sched_lock bounce in
  intel_vgpu_queue_workload()
--

commit 2beaf43d6a34c09d0570008f02a1dec1b7f4cd08
Author: Runyu Xiao <runyu.xiao@seu.edu.cn>

drm/i915/gvt: Hold gvt->sched_lock in intel_vgpu_queue_workload()

This commit acquires gvt->sched_lock around list_add_tail() in
intel_vgpu_queue_workload() so workload queue insertions are serialized
with scheduler traversals.

> diff --git a/drivers/gpu/drm/i915/gvt/scheduler.c b/drivers/gpu/drm/i915/=
gvt/scheduler.c
> index 15fdd514ca836..7c3c1816160e0 100644
> --- a/drivers/gpu/drm/i915/gvt/scheduler.c
> +++ b/drivers/gpu/drm/i915/gvt/scheduler.c
> @@ -1788,8 +1788,12 @@ intel_vgpu_create_workload(struct intel_vgpu *vgpu,
>   */
>  void intel_vgpu_queue_workload(struct intel_vgpu_workload *workload)
>  {
> +	struct intel_gvt *gvt =3D workload->vgpu->gvt;
> +
> +	mutex_lock(&gvt->sched_lock);
>  	list_add_tail(&workload->list,
>  		      workload_q_head(workload->vgpu, workload->engine));
> -	intel_gvt_kick_schedule(workload->vgpu->gvt);
> -	wake_up(&workload->vgpu->gvt->scheduler.waitq[workload->engine->id]);
> +	mutex_unlock(&gvt->sched_lock);
> +	intel_gvt_kick_schedule(gvt);
> +	wake_up(&gvt->scheduler.waitq[workload->engine->id]);
>  }

[Severity: Medium]
Can intel_vgpu_queue_workload() avoid dropping and immediately
re-acquiring gvt->sched_lock here?

intel_gvt_kick_schedule() only locks gvt->sched_lock, calls
intel_gvt_request_service(gvt, INTEL_GVT_REQUEST_EVENT_SCHED), and
unlocks it again.

Because complete_current_workload() holds gvt->sched_lock across a
blocking wait_event(), the extra lock round-trip adds another stall
point on every guest workload submission while vgpu->vgpu_lock is held.

If intel_gvt_schedule() runs in the unlocked gap and already handles the
new workload, the subsequent kick also triggers a redundant
service_thread_wq wakeup.

Since intel_vgpu_queue_workload() is the only caller of
intel_gvt_kick_schedule(), calling intel_gvt_request_service() directly
before mutex_unlock(&gvt->sched_lock) (as complete_current_workload()
already does) avoids both the extra lock bounce and the gap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220134243.4173=
531-1-runyu.xiao@seu.edu.cn?part=3D1
