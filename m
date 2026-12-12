Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B8F2606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 05:42:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FDiq0GVJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B96D710E349;
	Sat, 12 Dec 2026 05:41:55 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D086D10E44B
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 05:41:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 33887601CC;
 Sat, 12 Dec 2026 05:41:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBC891F01562;
 Sat, 12 Dec 2026 05:41:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797054107;
 bh=v/nWEY6nco9zc0Y4GhxvUydufws5ikT/76yJbKjcrsg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=FDiq0GVJXQISNJyLyjuAYlvIy2534gQtjXm1iJRSgTz81FQs5/7etHpe04IJw3eNT
 y2d3tZfXodfNHiqG+sTn/wUgH0I60+c9/HK0zyD+72Dq6dySvPd15sa8/VZ0tyabgx
 /VXUseECNEeXt0Yn671h/i10Cv3lB4lz1Nye5IGnn3uBo6NoBof6sWczBBl5apmC2s
 CKCaJ3xXGeHPM1PL/nL8cdBMHbGbPi87w/BsIYBjNA0dzGEcGoixcLEE2Pxh26Zuck
 tFYC/U5CaOJAtuv7svdtaKztFdXvjTTS/flgYAFXtyGz+/h00T/qk08VR3kB0yRMPF
 iY6xOUfr92VXg==
Message-ID: <sashiko-outbox-265101@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] misc: fastrpc: query the dsp capabilities during
 probe time
To: "Anandu Krishnan E" <anandu.e@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261212-master-v2-1-b839181438ec@oss.qualcomm.com>
References: <20261212-master-v2-0-b839181438ec@oss.qualcomm.com>
 <20261212-master-v2-1-b839181438ec@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 05:41:47 +0000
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
- [High] misc: fastrpc: NULL cctx->rpdev deref racing cap_query_work()
  and remove()
- [Medium] misc: fastrpc: double misc_deregister() on
  fastrpc_register_devices() error
- [Low] misc: fastrpc: persistent WQ_HIGHPRI workqueue for one-shot
  probe work
--

commit 18893c19e89eceb0f4effe32f5a6d5c15cb3f3de
Author: Anandu Krishnan E <anandu.e@oss.qualcomm.com>

misc: fastrpc: query the dsp capabilities during probe time

This commit moves FastRPC device node registration out of
fastrpc_rpmsg_probe() into a per-channel workqueue that first queries and
caches the DSP attributes.  It also updates fastrpc_device_open() and
fastrpc_rpmsg_remove() to coordinate channel teardown with the asynchronous
work.

> diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
> index ea0adc8f8d750..2c662d463196f 100644
> --- a/drivers/misc/fastrpc.c
> +++ b/drivers/misc/fastrpc.c

[ ... ]

> @@ -2604,6 +2637,196 @@ static int fastrpc_device_register(struct device =
*dev, struct fastrpc_channel_ct
>  	return err;
>  }
> =20
> +static int fastrpc_register_devices(struct fastrpc_channel_ctx *cctx,
> +				    struct rpmsg_device *rpdev)
> +{

[ ... ]

> +err_deregister_fdev:
> +	if (cctx->fdevice)
> +		misc_deregister(&cctx->fdevice->miscdev);
> +	if (cctx->secure_fdevice)
> +		misc_deregister(&cctx->secure_fdevice->miscdev);
> +
> +	return err;
> +}

[Severity: Medium]
Does err_deregister_fdev leave cctx->fdevice and cctx->secure_fdevice
non-NULL after calling misc_deregister()?

Because fastrpc_rpmsg_probe() now returns 0 and fastrpc_cap_query_work()
only logs registration failures, a failed second fastrpc_device_register()
leaves the rpmsg device bound with a stale pointer.  fastrpc_rpmsg_remove()
then calls misc_deregister() a second time on the same device.

Since the first misc_deregister() resets misc->minor to MISC_DYNAMIC_MINOR
(255), the second call runs ida_free() on an unallocated ID and triggers a
WARN in ida_free().  Clearing both pointers to NULL after misc_deregister()
would prevent this.

[ ... ]

> +	/*
> +	 * Linked into cctx->users so fastrpc_rpmsg_remove() can abort us
> +	 * via fastrpc_notify_users() instead of waiting out the timeout.
> +	 */
> +	spin_lock_irqsave(&cctx->lock, flags);
> +	if (!cctx->rpdev) {
> +		spin_unlock_irqrestore(&cctx->lock, flags);
> +		kfree(dsp_attributes);
> +		fastrpc_session_free(cctx, fl->sctx);
> +		fl->sctx =3D NULL;
> +		fastrpc_user_put(fl);
> +		return;
> +	}
> +	list_add_tail(&fl->user, &cctx->users);
> +	spin_unlock_irqrestore(&cctx->lock, flags);
> +
> +	err =3D fastrpc_get_info_from_dsp(fl, dsp_attributes, FASTRPC_MAX_DSP_A=
TTRIBUTES);

[Severity: High]
Can fastrpc_cap_query_work() race with fastrpc_rpmsg_remove() and
dereference a NULL cctx->rpdev?

fastrpc_rpmsg_remove() clears cctx->rpdev before calling
cancel_work_sync().  Inside fastrpc_internal_invoke(), the check on
fl->cctx->rpdev is unlocked and followed by sleeping allocations before
the send, so remove() can clear cctx->rpdev in between:

CPU0 (kworker)                    CPU1 (remove)
fastrpc_cap_query_work()
  list_add_tail(&fl->user, ...)
  fastrpc_get_info_from_dsp()
    fastrpc_internal_invoke()
      if (!fl->cctx->rpdev)
                                  fastrpc_rpmsg_remove()
                                    cctx->rpdev =3D NULL
                                    fastrpc_notify_users(fl)
                                    cancel_work_sync(...)
      fastrpc_context_alloc()
      fastrpc_get_args()
      fastrpc_invoke_send()
        cctx->rpdev->ept          <-- NULL pointer dereference

Because ctx is not yet on fl->pending when fastrpc_notify_users() runs,
the invocation is not aborted and proceeds to dereference cctx->rpdev in
fastrpc_invoke_send() (or pass a NULL device from
fastrpc_remote_heap_alloc() when sctx->sid =3D=3D 0).

[ ... ]

> @@ -2792,57 +3015,25 @@ static int fastrpc_rpmsg_probe(struct rpmsg_devic=
e *rpdev)

[ ... ]

> +	data->cap_wq =3D alloc_ordered_workqueue("fastrpc_cap_wq_%s", WQ_HIGHPR=
I,
> +					       domain);
> +	if (!data->cap_wq) {
> +		err =3D -ENOMEM;
>  		goto err_depopulate;
>  	}
> +	INIT_WORK(&data->cap_query_work, fastrpc_cap_query_work);

[Severity: Low]
Does this need a dedicated persistent WQ_HIGHPRI workqueue per channel?

cap_query_work is a single one-shot probe item that blocks up to 10 * HZ
in fastrpc_wait_for_response() and calls misc_register(), and
fastrpc_rpmsg_remove() cancels it directly with cancel_work_sync().

Queueing it on system_dfl_long_wq would avoid keeping idle per-channel
workqueues allocated for the lifetime of the device and running slow init
work on high-priority kworkers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-master-v2-=
0-b839181438ec@oss.qualcomm.com?part=3D1
