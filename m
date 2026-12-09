Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8073C606A32F
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:37:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k2pIKGTt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E8B5010EBF0;
	Wed,  9 Dec 2026 16:37:31 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2354710E875
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:37:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0C4A04161A;
 Wed,  9 Dec 2026 16:37:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D08131F00936;
 Wed,  9 Dec 2026 16:37:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796834244;
 bh=bwVFSTgsAT0kfJlUULK1pCAVehopI0vN6RjNQz5XGeQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=k2pIKGTtm6lyErtSgvO1iVwvH0Gmv3IBTm/khABqO7nw/XAYTvYEGVNaM2Z0oR3jT
 NDIklT9LmIngUh0lyMzOv7BgCq+kI3eDc3VzDh2yXvqlIL0vUY2tWWt+fYzkC2tN6I
 c6Wa0FrJYGyQTQymWmlJe4Zh/c2x73qK69/fx6av6Vt/UqaSTVkxlmYWn7U2KJeIxf
 3v1yxaWf3a+ELYTXS3a+iNDxrlhYj3YH3qpyZcL2vSZ4b+mmCJ565SivKhSd/22CnW
 NkVv2iFjtK5gAhFkv3P98Vfzu9yP5FPmXJkeF5xksWy5LQWWvZDkcjnl2sF1KJVnnd
 w4KxrGbqIrazg==
Message-ID: <sashiko-outbox-259173@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 03/17] drm/panthor: Add AM_PARTITION_CONTROL support
To: "Karunika Choo" <karunika.choo@arm.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261209161518.3540772-4-karunika.choo@arm.com>
References: <20261209161518.3540772-1-karunika.choo@arm.com>
 <20261209161518.3540772-4-karunika.choo@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 16:37:24 +0000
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] drm/panthor: missing linux/irq.h include breaks COMPILE_TEST
  builds
- [Medium] drm/panthor: repeated AM_PART_STATE MMIO reads cause state
  TOCTOU races
- [Medium] drm/panthor: panthor_partition_control_term() skips reset
  wait on -EAGAIN
- [Medium] drm/panthor: panthor_partition_control_init() succeeds with
  zero partitions
- [Low] drm/panthor: orphaned devm allocations and swallowed -ENODEV in
  partition_control_init()
- [Low] drm/panthor: unchecked devm_kasprintf() in
  partition_control_init()
--

commit 38492ac08ac5c2996302df931532c55062f61e99
Author: Karunika Choo <karunika.choo@arm.com>

drm/panthor: Add AM_PARTITION_CONTROL support

This commit adds the Panthor arbitration platform driver and
AM_PARTITION_CONTROL block support for Mali v15 AM GPUs, including
helpers to open, close, and yield partition access windows.

> diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_partition_contro=
l.c b/drivers/gpu/drm/panthor/arbitration/panthor_partition_control.c
> new file mode 100644
> index 0000000000000..330d0bf5fd375
> --- /dev/null
> +++ b/drivers/gpu/drm/panthor/arbitration/panthor_partition_control.c
> @@ -0,0 +1,379 @@
> +// SPDX-License-Identifier: GPL-2.0 or MIT
> +/* Copyright 2026 ARM Limited. All rights reserved. */
> +
> +#include <linux/bitfield.h>
> +#include <linux/interrupt.h>
> +#include <linux/iopoll.h>
> +#include <linux/platform_device.h>
> +#include <linux/pm_runtime.h>
> +#include <linux/property.h>

[Severity: Medium]
As reported by kernel test robot on v2 [1], should this file include
linux/irq.h?

partition_control_init() calls irq_get_irq_data() and
irqd_get_trigger_type(), which are declared in linux/irq.h.  Because
DRM_PANTHOR_ARBITRATION inherits COMPILE_TEST from DRM_PANTHOR, builds
on architectures such as x86 and s390 that do not pull in linux/irq.h
transitively fail with implicit declaration errors.

[ ... ]

> +static int yield_now(struct panthor_partition_control *pc)
> +{
> +	guard(spinlock_irqsave)(&pc->lock);
> +
> +	if (partition_state_get(pc) =3D=3D PART_STATE_RESET)
> +		return 0;
> +
> +	if (partition_state_get(pc) !=3D PART_STATE_WINDOW_OPEN)
> +		return -EAGAIN;

[ ... ]

> +static int window_open(struct panthor_partition_control *pc, u8 aw_id)
> +{
> +	if (aw_id >=3D AM_ARB_MAX_AW_COUNT)
> +		return -EINVAL;
> +
> +	guard(spinlock_irqsave)(&pc->lock);
> +
> +	if (partition_state_get(pc) =3D=3D PART_STATE_WINDOW_OPEN) {
> +		u8 cur_aw =3D partition_aw_get(pc);
> +
> +		if (cur_aw =3D=3D aw_id)
> +			return 0;
> +
> +		dev_warn(pc->dev,
> +			 "%s: OPEN_WINDOW(%u): Already opened for aw=3D%u, state=3D%u. Closin=
g...",
> +			 pc->name, aw_id, cur_aw, partition_state_get(pc));
> +
> +		return -EBUSY;
> +	}

[Severity: Medium]
Can these repeated reads of AM_PART_STATE race with asynchronous hardware
state transitions?

partition_state_get() and partition_aw_get() each issue a separate
gpu_read() of AM_PART_STATE.  In yield_now(), yield_idle(), and
window_close(), a transition to PART_STATE_RESET between the two reads
causes the function to return -EAGAIN instead of 0.

In window_open(), a transition to PART_STATE_RESET between
partition_state_get() and partition_aw_get() makes cur_aw read as 0, so
window_open(pc, 0) returns 0 without issuing PART_CMD_OPEN_WINDOW.
Reading AM_PART_STATE once and decoding both fields avoids these races.

Separately, the dev_warn() in window_open() does a third MMIO read and
still logs "Closing..." even though window_open() returns -EBUSY instead
of closing the window.

[ ... ]

> +void panthor_partition_control_term(struct panthor_arbitration *adev)
> +{
> +	for (int i =3D 0; i < AM_ARB_MAX_PC_COUNT; i++) {
> +		struct panthor_partition_control *pc =3D adev->pc[i];
> +
> +		if (!pc)
> +			continue;
> +
> +		partition_irq_suspend(pc);
> +
> +		if (!pm_runtime_status_suspended(pc->dev))
> +			if (!WARN_ON(window_close(pc) < 0))
> +				WARN_ON(partition_state_wait(pc, PART_STATE_RESET));
> +	}
> +}

[Severity: Medium]
Does panthor_partition_control_term() skip waiting for PART_STATE_RESET
if a partition state transition is still in progress?

Because open, close, and yield commands are asynchronous, teardown can
find the partition in PART_STATE_WINDOW_CLOSED or
PART_STATE_WINDOW_OPENING.  In either state window_close() returns
-EAGAIN, which triggers WARN_ON() and bypasses partition_state_wait().

panthor_arbitration_remove() then calls pm_runtime_set_suspended(),
allowing clocks and power to be cut while the partition is still
mid-transition or an opening access window remains unclosed.

[ ... ]

> +static int partition_control_init(struct panthor_arbitration *adev, int =
i)
> +{

[ ... ]

> +	pc =3D devm_kzalloc(dev, sizeof(*pc), GFP_KERNEL);
> +	if (!pc)
> +		return -ENOMEM;
> +
> +	name =3D devm_kasprintf(dev, GFP_KERNEL, "pc%d", i);
> +	if (!name)
> +		return -ENOMEM;
> +
> +	res =3D platform_get_resource_byname(to_platform_device(dev),
> +					   IORESOURCE_MEM, name);
> +	if (!res)
> +		return -ENODEV;

[Severity: Low]
Will a missing pcN resource leave unused devm allocations attached to dev
for the lifetime of the binding?

partition_control_init() calls devm_kzalloc() and devm_kasprintf() before
platform_get_resource_byname() checks if the memory resource exists.
When panthor_partition_control_init() ignores the -ENODEV return and
probe succeeds, those allocations remain until driver unbind.

Also, because panthor_partition_control_init() treats any -ENODEV as an
absent slot, an -ENODEV returned later by devm_request_irq() (for
example from __setup_irq() when try_module_get() fails) is silently
swallowed after devm_ioremap_resource() has already mapped MMIO.

Formatting the lookup name into a stack buffer before any devm
allocations and distinguishing a missing resource from later errors
avoids both problems.

[ ... ]

> +	ret =3D devm_request_irq(
> +		dev, irq, partition_irq_raw_handler, irq_flags | IRQF_SHARED,
> +		devm_kasprintf(dev, GFP_KERNEL, "panthor-%s-irq", name), pc);
> +	if (ret)
> +		return ret;

[Severity: Low]
Should the devm_kasprintf() result for the IRQ name be checked for NULL
before passing it to devm_request_irq()?

While __devm_request_threaded_irq() falls back to dev_name(dev) when
devname is NULL, ignoring the allocation failure silently loses the
per-block name in /proc/interrupts instead of returning -ENOMEM as the
earlier devm_kasprintf() in this function does.

[ ... ]

> +int panthor_partition_control_init(struct panthor_arbitration *adev)
> +{
> +
> +	for (int i =3D 0; i < AM_ARB_MAX_PC_COUNT; i++) {
> +		int ret =3D partition_control_init(adev, i);
> +
> +		if (ret =3D=3D -ENODEV)
> +			continue;
> +
> +		if (ret)
> +			return ret;
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Should panthor_partition_control_init() fail with -ENODEV if no partition
control blocks were initialized?

If a device tree node omits pc0 (for example exposing only pc1..pc3,
which the binding allows), the loop skips the -ENODEV from
partition_control_init() and returns 0 with all adev->pc[] entries NULL.

panthor_arbitration_probe() then succeeds silently and still populates
child GPU devices via of_platform_populate(), leaving them with no
partition control block to grant access windows.

[1] https://lore.kernel.org/r/202611111301.KUTVMgUg-lkp@intel.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209161518.3540=
772-1-karunika.choo@arm.com?part=3D3
