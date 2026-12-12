Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C80606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 05:42:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m9BdfBVd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 14DD910E796;
	Sat, 12 Dec 2026 05:42:53 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B9DA810E78C
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 05:42:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3DF61601CC;
 Sat, 12 Dec 2026 05:42:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5F8F1F00936;
 Sat, 12 Dec 2026 05:42:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797054165;
 bh=93/nHk8G/vSooy8lvS3RqWzfsQRBo4MYTNhVIqbJ1RA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=m9BdfBVdgpgxFXoy3LXdsHz1jvNgasgqFFRHoXQITBrJqugMYV+cybDe/n4IfodVI
 7+soC3zQT2V0T2UM+4ownseeuT+9TPGq6Q/5pMO0mx9y2Tw5HnPruFkEe6xhCnDCEk
 tx1qbuVNbVvyZHN4qXI+OkSAk8sViMThtCo62lMk01YSBXOTkjtJ3oeX37eoXArM8Q
 EBTeBK4a6j6lxDr645cjgzxEFWdgZYnq+YA+LlF1iJahqrA/7AMg6TnM1VF4ONHqoB
 yjypVH0P+XcqYwNJmj04kjZFahWSh17pcLDChaWJIKr2BhyeOerEAGE05hHAYFApKr
 cd7pzyNRmOOBA==
Message-ID: <sashiko-outbox-265104@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] misc: fastrpc: expose unsigned PD node for
 compute-capable ADSP
To: "Anandu Krishnan E" <anandu.e@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261212-master-v2-2-b839181438ec@oss.qualcomm.com>
References: <20261212-master-v2-0-b839181438ec@oss.qualcomm.com>
 <20261212-master-v2-2-b839181438ec@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 05:42:45 +0000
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
- [High] misc: fastrpc: unsigned ADSP node bypasses
  is_session_rejected() on attach
- [Medium] misc: fastrpc: double misc_deregister() on
  fastrpc_register_devices() error
- [Medium] misc: fastrpc: failed probe query permanently omits ADSP
  unsigned PD node
- [Medium] misc: fastrpc: duplicated ADSP CBs shared with untrusted
  unsigned-PD node
--

commit 0f1d0905e15f87f2a7e9bd072db5a1f363e3b3ee
Author: Anandu Krishnan E <anandu.e@oss.qualcomm.com>

misc: fastrpc: expose unsigned PD node for compute-capable ADSP

This commit checks the cached DSP image configuration attribute during
device registration and routes ADSP to the CDSP/GDSP unsigned and signed
registration path when it reports FASTRPC_DSP_COMPUTE_LITE.

> diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
> index 2c662d463196f..db4da8d954e96 100644
> --- a/drivers/misc/fastrpc.c
> +++ b/drivers/misc/fastrpc.c

[ ... ]

> @@ -2641,8 +2649,17 @@ static int fastrpc_register_devices(struct fastrpc=
_channel_ctx *cctx,
>  				    struct rpmsg_device *rpdev)
>  {
>  	struct device *rdev =3D &rpdev->dev;
> +	bool compute_capable =3D false;
>  	int err, i;
> =20
> +	/*
> +	 * ADSP running a compute-capable firmware image also needs an
> +	 * unsigned PD node, same as CDSP/GDSP.
> +	 */
> +	if (cctx->domain_id =3D=3D ADSP_DOMAIN_ID && cctx->valid_attributes &&
> +	    cctx->dsp_attributes[DSP_IMAGE_CONFIG_ATTR_IDX] =3D=3D FASTRPC_DSP_=
COMPUTE_LITE)
> +		compute_capable =3D true;

[Severity: Medium]
Can a transient failure in the probe-time capability query permanently
prevent the unsigned PD node from being registered?

If fastrpc_cap_query_work() fails (for example, on a timeout in
fastrpc_wait_for_response() or an allocation error), it logs that it will
retry on demand and falls through to fastrpc_register_devices() with
cctx->valid_attributes still false.

When a later FASTRPC_IOCTL_GET_DSP_INFO call retries through
fastrpc_get_info_from_kernel() and caches FASTRPC_DSP_COMPUTE_LITE, nothing
updates cctx->unsigned_support or registers the missing /dev/fastrpc-adsp
node, leaving unsigned offload unavailable until a full DSP restart.

> =20
>  	/*
>  	 * Duplicate the ADSP sessions before any device node is registered
>  	 * below: misc_register() lets userspace open() and allocate a

[Severity: Medium]
Should ADSP still duplicate its last session context bank when
compute_capable is true and the untrusted unsigned PD node is exposed?

fastrpc_register_devices() copies the last ADSP session (the same IOMMU
domain and SID) into FASTRPC_DUP_SESSIONS extra slots, and
fastrpc_session_alloc() allocates from that single cctx->session[] array for
both /dev/fastrpc-adsp-secure and /dev/fastrpc-adsp.

An unprivileged client opening /dev/fastrpc-adsp repeatedly can exhaust the
dedicated slots and share the same SMMU context bank and SID in
fastrpc_buf_alloc() and fastrpc_map_attach() with a privileged signed-PD
client or another user.

Unlike CDSP and GDSP, this removes Linux-side SMMU isolation between
co-resident sessions, leaving cross-session DMA isolation dependent on DSP
firmware enforcement.

[ ... ]

> @@ -2667,6 +2684,9 @@ static int fastrpc_register_devices(struct fastrpc_=
channel_ctx *cctx,
> =20
>  	switch (cctx->domain_id) {
>  	case ADSP_DOMAIN_ID:
> +		if (compute_capable)
> +			goto unsigned_capable;
> +		fallthrough;

[Severity: High]
Does exposing /dev/fastrpc-adsp on a secure ADSP channel let an untrusted
client bypass is_session_rejected() and attach to privileged PDs?

Only fastrpc_init_create_process() calls is_session_rejected();
fastrpc_init_create_static_process() and fastrpc_init_attach() do not.
Because fastrpc_init_reserved_mem() only sets remote_heap_addr and
remote_heap_size for ADSP, static-PD creation is newly reachable here.

An unprivileged /dev/fastrpc-adsp client can invoke
FASTRPC_IOCTL_INIT_CREATE_STATIC to attach to the static Audio PD and
consume the one-shot cctx->audio_init_mem handoff, or invoke
FASTRPC_IOCTL_INIT_ATTACH to attach to ROOT_PD or SENSORS_PD.

Calling is_session_rejected(fl, false) in
fastrpc_init_create_static_process() and fastrpc_init_attach() would enforce
the same secure-channel boundary on those paths.

[ ... ]

> @@ -2677,6 +2697,7 @@ static int fastrpc_register_devices(struct fastrpc_=
channel_ctx *cctx,
>  		break;
>  	case CDSP_DOMAIN_ID:
>  	case GDSP_DOMAIN_ID:
> +unsigned_capable:
>  		cctx->unsigned_support =3D true;
>  		/* Create both device nodes so that we can allow both Signed and Unsig=
ned PD */
>  		err =3D fastrpc_device_register(rdev, cctx, true, cctx->domain);

[Severity: Medium]
Can a failure in the second fastrpc_device_register() call cause a double
misc_deregister() when the rpmsg channel is later removed?

If the first fastrpc_device_register() succeeds and the second fails,
err_deregister_fdev calls misc_deregister() on cctx->secure_fdevice without
clearing it to NULL.  Because fastrpc_cap_query_work() runs after
fastrpc_rpmsg_probe() has already returned 0, the rpmsg device stays bound.

When fastrpc_rpmsg_remove() later runs, it calls misc_deregister() again on
the stale cctx->secure_fdevice, passing the reset MISC_DYNAMIC_MINOR (255)
to ida_free() and triggering a WARN() in lib/idr.c.  Clearing cctx->fdevice
and cctx->secure_fdevice to NULL in err_deregister_fdev would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-master-v2-=
0-b839181438ec@oss.qualcomm.com?part=3D2
