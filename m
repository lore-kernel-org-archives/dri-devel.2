Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3726606A336
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 10:27:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yqs0xMvj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2FD1610E06F;
	Thu, 10 Dec 2026 10:27:27 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5B61110E06F
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 10:27:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8D08B60E51;
 Thu, 10 Dec 2026 10:27:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28B4B1F00A07;
 Thu, 10 Dec 2026 10:27:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796898439;
 bh=J7aJy6GK3YxWrdF5jS8mvhbo0bF46HX6TA2oLwxUAno=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Yqs0xMvjrjvT5oAnquLHVkQrV4Dtq8PLUjB5jtBv3V3K6LKw5chIOfzbr1NDkiZyB
 axShxLbnIhdzCvGyaCmoJKq30zxXwEcOyurLx2UMllRc+kfXrRVZRo2/OtwhvE+c9q
 +RBHdC9PmF0FAV9Wq5Hg31i3vWQVibQRRG5joDyMcz1T9HWjkRb50bAjTIFGBKkmfs
 bo57D371Gr32wOIy0uRcaBF/9PgcKdQw0dErrUWUjowo/ws4EA6xEIsnXk+6zMT02b
 HB776qXx8QitLKaH777mqYCGvzrqzVJa+IMpt7pazWr07fRIKTmq08kWYS/GOd79EP
 JoSFSmzh8C0ew==
Message-ID: <sashiko-outbox-260808@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] misc: fastrpc: add multi-domain context manage ioctl
To: "Anandu Krishnan E" <anandu.e@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261210-b4-fastrpc-mdctx-v1-fixed-v1-2-6f6e56bac731@oss.qualcomm.com>
References: <20261210-b4-fastrpc-mdctx-v1-fixed-v1-0-6f6e56bac731@oss.qualcomm.com>
 <20261210-b4-fastrpc-mdctx-v1-fixed-v1-2-6f6e56bac731@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 10:27:18 +0000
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

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] misc: fastrpc: cross-fd file pinning allows permanent reference
  cycle leaks
- [Medium] misc: fastrpc: owner DSP process released before mdctx
  teardown on close
- [Medium] misc: fastrpc: missing duplicate session check in
  single-domain mdctx
- [Medium] misc: fastrpc: fastrpc_create_context() accepts single-member
  context
- [Medium] misc: fastrpc: ABA race on copy_to_user() rollback in
  fastrpc_mdctx_manage()
- [Medium] misc: fastrpc: unbounded fastrpc_create_context() exhausts
  global ID pool
- [Medium] misc: fastrpc: unskipped RPC timeouts stall
  fastrpc_device_release()
- [Low] misc: fastrpc: unused forward declaration of
  fastrpc_get_dsp_type()
- [Low] misc: fastrpc: uninitialized trailing stack padding in
  fastrpc_mdctx_rpc()
--

commit 49decc09664feac5c8aabbd7317bbd4c589752ed
Author: Anandu Krishnan E <anandu.e@oss.qualcomm.com>

misc: fastrpc: add multi-domain context manage ioctl

This commit adds the FASTRPC_IOCTL_MDCTX_MANAGE ioctl to create and destroy
multi-domain contexts across FastRPC sessions, tracking owned contexts on
each open file descriptor and tearing them down on close.

> diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
> index b5acc37c83c27..8a44882d35b07 100644
> --- a/drivers/misc/fastrpc.c
> +++ b/drivers/misc/fastrpc.c

[ ... ]

> @@ -375,6 +379,38 @@ struct fastrpc_user {
>  	struct kref refcount;
>  };
> =20

[ ... ]

> +static u32 fastrpc_get_dsp_type(const char *domain);
> +static int fastrpc_mdctx_destroy(struct fastrpc_mdctx *mdctx);

[Severity: Low]
Is this forward declaration of fastrpc_get_dsp_type() still needed?  Its
only caller in the file is fastrpc_rpmsg_probe(), which appears after its
definition.

[ ... ]

> @@ -1863,6 +1899,21 @@ static int fastrpc_device_release(struct inode *in=
ode, struct file *file)
>  	}
>  	spin_unlock(&fl->lock);
> =20
> +	/* Tear down any multi-domain contexts this fd still owns. */
> +	do {
> +		struct fastrpc_mdctx *mdctx;
> +
> +		spin_lock(&fl->lock);
> +		mdctx =3D list_first_entry_or_null(&fl->mdctxs,
> +						 struct fastrpc_mdctx, node);
> +		if (mdctx)
> +			list_del(&mdctx->node);
> +		spin_unlock(&fl->lock);
> +		if (!mdctx)
> +			break;
> +		fastrpc_mdctx_destroy(mdctx);
> +	} while (1);

[Severity: Medium]
Should this loop run before fastrpc_release_current_dsp_process(fl)?

Right now, closing an fd that still owns a multi-domain context sends
FASTRPC_RMID_INIT_RELEASE to tear down the owner's remote DSP process first,
and only then sends FASTRPC_MDCTX_REMOVE referencing that already released
client_id.  This inverts the teardown order used for explicit
FASTRPC_MDCTX_REMOVE and for pinned peer members (whose fput() runs in
fastrpc_mdctx_free() after deregistration).

[ ... ]

> @@ -2464,6 +2521,327 @@ static const struct file_operations fastrpc_fops =
=3D {
>  	.compat_ioctl =3D fastrpc_device_ioctl,
>  };
> =20
> +/*
> + * Register or deregister a multi-domain context on one DSP. The context=
 id and
> + * the peer info (instance, physical and client ids of every session in =
the
> + * context) are handed to the root PD, which registers them with the sec=
ure
> + * resource manager. Sent on the member's own session @fl (the caller ho=
lds
> + * its fd).
> + */
> +static int fastrpc_mdctx_rpc(struct fastrpc_user *fl, u32 req, u64 ctx,
> +			     u32 id, u32 *instance_ids, u32 *phys_ids,
> +			     s32 *client_ids, u32 num)
> +{
> +	struct fastrpc_invoke_args args[5] =3D { 0 };
> +	struct {
> +		u32 req;
> +		u32 pad;
> +		u64 ctx;
> +		u32 id;
> +		u32 num_domains;
> +		u32 num_phy_ids;
> +		u32 num_tgids;
> +		u32 rsvd_len;
> +	} inargs =3D { 0 };
> +
> +	inargs.req =3D req;
> +	inargs.ctx =3D ctx;
> +	inargs.id =3D id;
> +	inargs.num_domains =3D num;
> +	inargs.num_phy_ids =3D num;
> +	inargs.num_tgids =3D num;
> +
> +	args[0].ptr =3D (u64)(uintptr_t)&inargs;
> +	args[0].length =3D sizeof(inargs);

[Severity: Low]
Can inargs leak 4 bytes of uninitialized kernel stack padding to the DSP?

The fields of inargs end at offset 36, while the 8-byte alignment of u64 ctx
pads sizeof(inargs) to 40 bytes.  Without CONFIG_INIT_STACK_ALL_ZERO or
-fzero-init-padding-bits=3Dall, the =3D { 0 } initializer is not guaranteed=
 to
zero unnamed trailing padding, which fastrpc_get_args() then copies into the
DMA buffer.  Adding an explicit trailing u32 pad2 field or zeroing inargs
with memset() would avoid this.

[ ... ]

> +static int fastrpc_mdctx_destroy(struct fastrpc_mdctx *mdctx)
> +{
> +	int err =3D 0, ret;
> +	u32 i;
> +
> +	for (i =3D 0; i < mdctx->num_members; i++) {
> +		ret =3D fastrpc_mdctx_rpc(fastrpc_mdctx_member_fl(mdctx, i),
> +					FASTRPC_MDCTX_REMOVE, mdctx->ctx, i,
> +					mdctx->instance_ids, mdctx->phys_ids,
> +					mdctx->client_ids, mdctx->num_members);
> +		if (ret && !err)
> +			err =3D ret;
> +		if (mdctx->single_domain)
> +			break;
> +	}

[Severity: Medium]
Can an unresponsive DSP stall fastrpc_device_release() for many minutes when
an fd owns multiple contexts?

Each fastrpc_mdctx_rpc() call uses kernel=3Dtrue and waits uninterruptibly =
for
10 * HZ in fastrpc_wait_for_response() while cctx->rpdev is still non-NULL.
Because neither fastrpc_device_release() nor fastrpc_mdctx_destroy() skips a
channel that already returned -ETIMEDOUT, closing an fd with M contexts (up
to 1023) stalls in uninterruptible sleep for M * 10 seconds per hung DSP
while holding session slots and delaying teardown of healthy peers.
Tracking timed-out channels across the teardown loop in
fastrpc_device_release() would cap the wait to one timeout per unresponsive
DSP.

[ ... ]

> +static int fastrpc_create_context(struct fastrpc_user *fl,
> +				  struct fastrpc_ioctl_mdctx_manage *manage)
> +{
> +	struct fastrpc_mdctx *mdctx;
> +	s32 *fds;
> +	u32 i, num;
> +	int err, id, registered =3D 0;
> +
> +	/*
> +	 * Each member is a distinct session; the most a context can group is
> +	 * every domain contributing a full session table. Bound the count by
> +	 * that to cap the array allocations below, without a magic maximum.
> +	 */
> +	if (!manage->num_client_fds || manage->num_client_fds > FASTRPC_MDCTX_M=
AX_MEMBERS)
> +		return -EINVAL;

[Severity: Medium]
Should this reject manage->num_client_fds < 2 instead of only 0?

Both the UAPI comment and the comment later in fastrpc_create_context()
state that a context groups multiple sessions and that the DSP resource
manager distinguishes single-domain from cross-domain contexts by comparing
the first two members.  Passing num_client_fds =3D=3D 1 sends 1-element arr=
ays
to the DSP, which risks misregistration or an out-of-bounds read if firmware
indexes [0] and [1].

[ ... ]

> +		/*
> +		 * Pin every member except the owning fd. Pinning the owner would
> +		 * keep its refcount above zero, so its release -- which drains and
> +		 * tears this context down -- could never run, leaking the context.
> +		 * The owner stays live on its own while the context is operated on.
> +		 */
> +		if (mfl =3D=3D fl)
> +			fput(file);
> +		else
> +			mdctx->files[i] =3D file;
> +	}

[Severity: High]
Can two open fastrpc fds pin each other in a reference cycle and leak
permanently until reboot?

Skipping fget() when mfl =3D=3D fl only prevents a self-reference.  If a cl=
ient
opens fd_A and fd_B, creates a context on fd_A referencing fd_B, and creates
a second context on fd_B referencing fd_A, then closes both fds (or is
killed), both struct file refcounts stay at 1.  Because fastrpc_fops has no
.flush callback and fl->mdctxs is only drained in fastrpc_device_release(),
neither release can ever run, permanently leaking both files, contexts, IDA
slots, and scarce hardware session slots (repeating this 7 times exhausts
all 14 sessions on a channel and fails all later open() calls with -EBUSY).
Representing a context as an anon_inode fd (which cannot be passed back as a
member) would keep the reference graph acyclic.

> +
> +	/*
> +	 * A context groups either several sessions on one domain or one session
> +	 * on each of several distinct domains, never a mix: the DSP resource
> +	 * manager tells the two apart by comparing the first two members, so
> +	 * reject anything else here rather than let it misregister.
> +	 */
> +	mdctx->single_domain =3D true;
> +	for (i =3D 1; i < num; i++)
> +		if (fastrpc_mdctx_member_cctx(mdctx, i) !=3D
> +		    fastrpc_mdctx_member_cctx(mdctx, 0))
> +			mdctx->single_domain =3D false;
> +	if (!mdctx->single_domain) {
> +		u32 j;
> +
> +		for (i =3D 0; i < num; i++)
> +			for (j =3D i + 1; j < num; j++)
> +				if (fastrpc_mdctx_member_cctx(mdctx, i) =3D=3D
> +				    fastrpc_mdctx_member_cctx(mdctx, j)) {
> +					err =3D -EINVAL;
> +					goto err_free;
> +				}
> +	}

[Severity: Medium]
Does single-domain validation allow duplicate sessions in the same context?

When mdctx->single_domain is true, the pairwise uniqueness loop is skipped
entirely.  A caller can pass the same fd (or a dup() of it) repeatedly -- up
to FASTRPC_MDCTX_MAX_MEMBERS (70) copies on a DSP with 14 session slots --
sending duplicate client_id entries to the DSP resource manager.  Checking
pairwise uniqueness of fastrpc_mdctx_member_fl() when single_domain is true
would prevent this.

> +
> +	id =3D ida_alloc_range(&fastrpc_mdctx_ida, 1, FASTRPC_MDCTX_ID_MAX - 1,
> +			     GFP_KERNEL);
> +	if (id < 0) {
> +		err =3D id;
> +		goto err_free;
> +	}

[Severity: Medium]
Can a single client on a non-secure device node exhaust fastrpc_mdctx_ida
for the entire system?

fastrpc_mdctx_ida is a single global 1023-entry pool shared across all DSP
domains and both non-secure and secure device nodes, with no per-fd or
per-domain quota on fl->mdctxs.  An untrusted client with access to
/dev/fastrpc-cdsp can allocate all 1023 IDs (without even attaching or
creating a PD) and cause FASTRPC_MDCTX_SETUP to fail with -ENOSPC for
privileged clients on unrelated secure domains such as
/dev/fastrpc-adsp-secure.

[ ... ]

> +	spin_lock(&fl->lock);
> +	list_add_tail(&mdctx->node, &fl->mdctxs);
> +	spin_unlock(&fl->lock);

[ ... ]

> +	switch (manage.req) {
> +	case FASTRPC_MDCTX_SETUP:
> +		err =3D fastrpc_create_context(fl, &manage);
> +		if (!err && copy_to_user(argp, &manage, sizeof(manage))) {
> +			/*
> +			 * Userspace never received the context id and so can never
> +			 * remove it; tear it down here rather than leak it until
> +			 * this fd is closed.
> +			 */
> +			fastrpc_delete_context(fl, manage.ctx);
> +			err =3D -EFAULT;
> +		}
> +		break;

[Severity: Medium]
Can the copy_to_user() error path destroy a different, live context on the
same fd?

fastrpc_create_context() publishes mdctx on fl->mdctxs before copy_to_user()
runs, and fastrpc_device_ioctl() does not serialize concurrent ioctls on the
same fd.  Because ida_alloc_range() immediately recycles freed IDs, a
concurrent REMOVE and SETUP can reuse manage.ctx before rollback runs:

CPU0                                CPU1
fastrpc_mdctx_manage(SETUP)
  fastrpc_create_context()
    id =3D ida_alloc_range(...) /* 1 */
    list_add_tail(mdctx_A, &fl->mdctxs)
  copy_to_user() /* fails */
                                    fastrpc_mdctx_manage(REMOVE, 1)
                                      fastrpc_delete_context(fl, 1)
                                        ida_free(..., 1)
                                    fastrpc_mdctx_manage(SETUP)
                                      ida_alloc_range(...) /* 1 */
                                      list_add_tail(mdctx_C, ...)
  fastrpc_delete_context(fl, 1)  <-- destroys live mdctx_C

Deferring list_add_tail(&mdctx->node, &fl->mdctxs) until after
copy_to_user() succeeds and calling fastrpc_mdctx_destroy(mdctx) directly on
failure avoids both premature visibility and this ABA race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-b4-fastrpc=
-mdctx-v1-fixed-v1-0-6f6e56bac731@oss.qualcomm.com?part=3D2
