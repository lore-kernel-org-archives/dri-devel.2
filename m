Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEBDC606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 00:22:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mks1yvTv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1E0A610E5B1;
	Sat, 12 Dec 2026 00:22:51 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6932410E438;
 Sat, 12 Dec 2026 00:22:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1BB8444117;
 Sat, 12 Dec 2026 00:22:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C346C1F00936;
 Sat, 12 Dec 2026 00:22:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797034962;
 bh=LMlcTZtmwvkhmpoklyIjFxESQeAH7NBvf+2+hxhQrvs=;
 h=Date:Cc:To:From:Subject:References:In-Reply-To;
 b=mks1yvTv6o/HwoKcLrUTnW8izdFF8EhLt+ZqLYa8LKZ96snzJjg0CJRtY34+r0/s9
 LOfbXZJSbgE7dUeDITehoNLhJUguPSCfbNl+QPVxIYGPIRaf784EavLALI3CRXzMWi
 rKlrmKBCozgxyPWiTZxeNUvcClPqEPtQeO9B1mCzmRroYEAwmXeSjDBwq8ZGVNfy+O
 3e3qTbBQDGKMhMSu574Oytxe2oeTIml93X/yRQlKA8j+SsBdf6sEWEDF7wC/gUv5Jk
 XWqeZDdaZfDTXOUUkCBDn/B/MYxbMPgpsg4yQKYpyqTdXqoU6opXYaHD4esFix0fnt
 R2XeTiflYUL/w==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 12 Dec 2026 01:22:39 +0100
Message-Id: <DNIBQ7DQ8FPN.5NB0VFMM4NPQ@kernel.org>
Cc: <dri-devel@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>,
 "Matthew Brost" <matthew.brost@intel.com>,
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 "Alice Ryhl" <aliceryhl@google.com>
To: "Sanjay Yadav" <sanjay.kumar.yadav@intel.com>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH v4 1/3] drm/gpuvm: Allow deferring the final free to a
 driver workqueue
References: <cover.1797012992.git.sanjay.kumar.yadav@intel.com>
 <7979d6ed47577ae278e6ad965ed15d0e575dcca6.1797012992.git.sanjay.kumar.yadav@intel.com>
In-Reply-To: <7979d6ed47577ae278e6ad965ed15d0e575dcca6.1797012992.git.sanjay.kumar.yadav@intel.com>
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Dec 11, 2026 at 8:41 PM CET, Sanjay Yadav wrote:
> drm_gpuvm_free() calls &drm_gpuvm_ops.vm_free and then drops the
> &drm_device reference taken in drm_gpuvm_init(), both in the context of
> the last drm_gpuvm_put(). That put may come from atomic context, or from
> a driver worker that the &drm_device release path waits for, in which
> case dropping the last device reference there deadlocks.

GPUVM should not outlive driver unbind, there's no value in having a GPU vi=
rtual
address space manager after the hardware is gone.

I don't see why the final drm_gpuvm_put() should come from atomic context, =
it
should come from IOCTL context (e.g. VM_DESTROY) once the VM is idle or whe=
n the
device is unbound (i.e. remove()).

Now, a driver may defer the destruction through a worker, e.g. from VM_DEST=
ROY
for some reason, but it should never come from a worker that DRM device rel=
ease
waits for. It should be a worker that driver unbind (i.e. remove()) waits f=
or.

The lifetime model of GPUVM (despite being reference counted due to the lac=
k of
alternatives) is *not* shared ownership as in N entities own a GPUVM and it
lives as long as there are entities.

It is a bounded lifetime model; it lives from VM_CREATE until either an exp=
licit
VM_DESTROY or driver unbind.

This is true for almost every driver private data structure; drivers have a
bounded lifetime model that goes from probe() until remove().

Now, I know about the lifetime model of Xe, and that it keeps everything al=
ive
beyond driver unbind and therefore has to synchronize access of device reso=
urces
at the leaves of the call graph and that it certainly can't be changed over
night.

We discussed this, both on the mailing list and at LPC (see also my talk [1=
]),
and the correct approach for subsystems and drivers in the kernel is to pre=
vent
further calls into the driver after driver unbind and destroy driver privat=
e
data.

That said, I am aware that we have to find a solution that works for Xe tod=
ay,
but this patch goes in the opposite direction of how the lifetime model of
drivers in the kernel works and I don't want this in the core infrastructur=
e.

We should look for workable options to deal with this within Xe.

IIUC, currently you have this:

	BO worker:
	  drm_gpuvm_put()
	    xe_vm_free() =E2=86=92 queue destroy_work
	    drm_dev_put() =E2=86=92 device teardown =E2=86=92 wait for BO worker

But if you put your own reference count on struct xe_vm, you can do this
instead:

	BO worker:
	  last xe_vm_put() =E2=86=92 queue destroy_work
=09
	destroy_work:
	  drm_gpuvm_put()
	    xe_vm_free() =E2=86=92 perform cleanup synchronously
	    drm_dev_put()

In this case, Xe retains the initial GPUVM reference until destroy_work run=
s.

[1] https://youtu.be/3A2vGbc_rxs?t=3D672
