Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4709B606A335
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:37:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IyaY0ZJT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B940C10EB7E;
	Wed,  9 Dec 2026 16:36:54 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 40FDD11246D
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:36:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5682860CDE;
 Wed,  9 Dec 2026 16:36:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA1B51F0092B;
 Wed,  9 Dec 2026 16:36:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796834207;
 bh=6iH+tL8X4LaZc4fSPT/9qJFI44Y7KB3+ozP4Qop0Rs8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=IyaY0ZJThi2Txo2ti6fnok5Xk98aNaZjOhC7AbmjNEktcOHC+6d3nfIGM3TMigBM8
 hBzEcjXQeAJdiWUQ1HF0lBJfE/ven6Fe2MKO2MBJpV5elBkt0BxG7hhYN2QO/nrC55
 1w/m2zm4LClmhfYDe2bzXC0FmtVz7GLuiEBQFj8FpNb1Or/VETrWHprgeN4WlQekJG
 pRZTzaQPL64QZSHAuAblGC8WNICFbLjjr96yxv20SbqTPJlmpnK4PXHCVKJod/uWbZ
 6H3bd/DuQho6/8JFdCXRkYR1CcvEcLPZShTgF7VW0ggvPvvaEeS3qFS8swsQuQowpQ
 ua2kjRauQ/Y+w==
Message-ID: <sashiko-outbox-259171@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 05/17] drm/panthor: Add AM_RESOURCE_GROUP support
To: "Karunika Choo" <karunika.choo@arm.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261209161518.3540772-6-karunika.choo@arm.com>
References: <20261209161518.3540772-1-karunika.choo@arm.com>
 <20261209161518.3540772-6-karunika.choo@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 16:36:46 +0000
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

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [High] drm/panthor: unbounded 1-jiffy retry in rg_retry_messages()
  blocks suspend
- [Medium] drm/panthor: missing linux/irq.h include in
  panthor_resource_group.c
- [Medium] drm/panthor: missing linux/irq.h include in
  panthor_partition_control.c
- [Medium] drm/panthor: probe error unwind drains messages after RG
  teardown
- [Medium] drm/panthor: unratelimited hardirq logs on guest messages in
  resource group
- [Medium] drm/panthor: mod_delayed_work() and 10 us delay starve RG
  message retries
- [Medium] drm/panthor: panthor_resource_group_suspend() queues work
  before power-off
- [Medium] drm/panthor: late AM_RG_IRQ_CLEAR write can drop AW message
  IRQs
- [Medium] drm/panthor: panthor_resource_group_init() silently succeeds
  with no RG
- [Medium] drm/panthor: panthor_resource_group_init() succeeds with no
  resource groups
- [Low] drm/panthor: resource_group_init() leaks devm memory on absent
  RG resource
- [Low] drm/panthor: unchecked devm_kasprintf() in resource_group_init()
--

commit 5e0d4ad8905a2ea5dfcd47abf8b0692b4713bcbc
Author: Karunika Choo <karunika.choo@arm.com>

drm/panthor: Add AM_RESOURCE_GROUP support

This commit adds AM_RESOURCE_GROUP probing, MMIO and IRQ handling, per-AW
messaging, protocol handshake negotiation, and deferred message retry work
to the Panthor arbitration driver, and hooks resource groups into init,
teardown, and runtime PM.

> diff --git a/drivers/gpu/drm/panthor/arbitration/Makefile b/drivers/gpu/d=
rm/panthor/arbitration/Makefile
> index b0b6b2e3edf8d..2d2684321d978 100644
> --- a/drivers/gpu/drm/panthor/arbitration/Makefile
> +++ b/drivers/gpu/drm/panthor/arbitration/Makefile
> @@ -4,7 +4,8 @@
>  obj-$(CONFIG_DRM_PANTHOR_ARBITRATION) +=3D panthor_arbitration.o
>  panthor_arbitration-y :=3D \
>  	panthor_arbitration_drv.o \
> -	panthor_partition_control.o
> +	panthor_partition_control.o \
> +	panthor_resource_group.o

[Severity: Medium]
Is linux/irq.h also missing from panthor_partition_control.c, introduced in
commit "drm/panthor: Add AM_PARTITION_CONTROL support"?

partition_control_init() calls irq_get_irq_data() and irqd_get_trigger_type=
(),
which are only pulled in transitively on ARM/ARM64 via asm-generic/hardirq.=
h.
On x86 and s390 under CONFIG_COMPILE_TEST, this fails to build with implicit
declaration errors.

> diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration.h b/=
drivers/gpu/drm/panthor/arbitration/panthor_arbitration.h
> index fc3610aefae29..9612bfc6c4417 100644
> --- a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration.h
> +++ b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration.h
> @@ -9,8 +9,10 @@
> =20
>  struct device;
>  struct panthor_partition_control;
> +struct panthor_resource_group;
> =20
>  #define AM_ARB_MAX_PC_COUNT			1
> +#define AM_ARB_MAX_RG_COUNT			1
>  #define AM_ARB_MAX_AW_COUNT			16

[Severity: Medium]
With AM_ARB_MAX_RG_COUNT set to 1, does panthor_resource_group_init() silen=
tly
skip binding-compliant DT nodes that expose rg1..rg3 without rg0?

arm,mali-gen5-am-arbitration.yaml allows rg0..rg3 and includes an example n=
ode
with only rg1.  Because only index 0 is probed and -ENODEV is ignored, probe
succeeds with no active resource group and downstream access-window probes
hang until the 5-second handshake timeout expires with -ETIMEDOUT.

> diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.=
c b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c
> index a27d24c3679fa..0e8ffd3c1e6da 100644
> --- a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c
> +++ b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c

[ ... ]

> @@ -81,6 +94,7 @@ static int panthor_arbitration_probe(struct platform_de=
vice *pdev)
>  	of_platform_depopulate(dev);
> =20
>  err_term:
> +	panthor_resource_group_term(adev);
>  	panthor_partition_control_term(adev);
>  	pm_runtime_put_sync_suspend(dev);

[Severity: Medium]
Can this error path run panthor_resource_group_suspend() on already-termina=
ted
resource groups?

panthor_resource_group_term() disables msg_retry_work and suspends IRQs but
leaves adev->rg[i] populated.  If probe fails after panthor_resource_group_=
init()
succeeds (for example in of_platform_populate()), pm_runtime_put_sync_suspe=
nd()
runs panthor_arbitration_runtime_suspend() while the device is in
RPM_SUSPENDING, so rg_drain_pending_messages() still reads AM_RG_IRQ_RAWSTAT
and dispatches rg_handle_message() on terminated state.  Clearing adev->rg[=
i]
on teardown or suspending runtime PM before calling the term helpers would
avoid this.

> diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.c=
 b/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.c
> new file mode 100644
> index 0000000000000..e413cfd9e6d25
> --- /dev/null
> +++ b/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.c
> @@ -0,0 +1,373 @@
> +// SPDX-License-Identifier: GPL-2.0 or MIT
> +/* Copyright 2026 ARM Limited. All rights reserved. */
> +
> +#include <linux/interrupt.h>
> +#include <linux/iopoll.h>
> +#include <linux/platform_device.h>
> +#include <linux/pm_runtime.h>
> +#include <linux/property.h>
> +#include <linux/workqueue.h>

[Severity: Medium]
As reported by kernel test robot on v2 [1], is linux/irq.h missing here?

resource_group_init() uses struct irq_data, irq_get_irq_data(), and
irqd_get_trigger_type(), which fails to compile under CONFIG_COMPILE_TEST on
architectures like x86 and s390 whose headers do not transitively include
linux/irq.h.

[ ... ]

> +static void rg_retry_messages(struct work_struct *work)
> +{
> +	struct panthor_resource_group *rg =3D container_of(
> +		work, struct panthor_resource_group, msg_retry_work.work);
> +	bool retry =3D false;
> +	int ret;
> +
> +	ret =3D pm_runtime_resume_and_get(rg->dev);
> +	if (ret) {
> +		dev_warn(rg->dev, "Failed to resume to retry messages");
> +		return;
> +	}
> +
> +	for (u8 aw_id =3D 0; aw_id < AM_ARB_MAX_AW_COUNT; aw_id++) {
> +		struct panthor_am_msg *msg =3D &rg->aw_data[aw_id].msg;
> +		int ret;
> +
> +		ret =3D panthor_am_msg_retry(msg);
> +		if (ret =3D=3D -EBUSY || ret =3D=3D -EAGAIN)
> +			retry =3D true;
> +
> +		if (ret =3D=3D -EINVAL)
> +			dev_warn(rg->dev, "AW%u send FIFO unexpectedly empty", aw_id);
> +	}
> +
> +	if (retry)
> +		mod_delayed_work(rg->wq, &rg->msg_retry_work,
> +				 usecs_to_jiffies(AM_RG_RETRY_DELAY_US));
> +
> +	pm_runtime_put_autosuspend(rg->dev);
> +}

[Severity: High]
Can a single stalled or malicious guest VM keep the GPU powered on
indefinitely and wake the host at HZ rate via rg_retry_messages()?

If any guest VM leaves its incoming mailbox unread and sends VM_ARB_INIT
(ack=3D0), rg_send_msg() queues the reply in send_fifo and schedules
msg_retry_work.  Because rg_retry_messages() has no retry limit, timeout, or
backoff, it reschedules itself every usecs_to_jiffies(10) (1 jiffy, 1 to
10 ms) and refreshes runtime PM last_busy on every run.  That is far shorter
than PANTHOR_PM_AUTOSUSPEND_DELAY_MS (100 ms), so panthor_arbitration and i=
ts
parent panthor_system can never autosuspend, keeping GPU clocks and regulat=
ors
enabled indefinitely.

[ ... ]

> +	if (ret =3D=3D -EBUSY) {
> +		dev_dbg(rg->dev, "AW%u has pending messages, scheduling retry work", a=
w_id);
> +		mod_delayed_work(rg->wq, &rg->msg_retry_work,
> +				 usecs_to_jiffies(AM_RG_RETRY_DELAY_US));
> +	}
> +}

[Severity: Medium]
Can calling mod_delayed_work() here starve message retries for all 16 access
windows?

msg_retry_work is shared across all AWs, and usecs_to_jiffies(10) rounds up=
 to
a full jiffy (1 to 10 ms instead of 10 us).  Unlike queue_delayed_work(),
mod_delayed_work() cancels an already-armed timer or pulls a queued work it=
em
back out of rg->wq and restarts the full 1-jiffy delay.  A single guest VM
triggering -EBUSY at sub-jiffy intervals can continuously push back the sha=
red
timer and starve retries for all other AWs until a >1 jiffy idle gap occurs.
Using queue_delayed_work() here and in rg_retry_messages() avoids postponing
an already-scheduled retry.

[ ... ]

> +	default:
> +		dev_warn(rg->dev, "Invalid message (0x%llx)", message);
> +		break;
> +	}
> +}

[Severity: Medium]
Should this dev_warn() (along with the dev_err() in rg_send_msg() and the
dev_warn() in rg_respond_to_handshake()) be ratelimited?

All three run in hardirq context from rg_irq_raw_handler() in response to
untrusted guest VM messages, unlike the dev_warn_ratelimited() just above i=
t.
A guest VM sending unknown message IDs, unsupported versions, or flooding
VM_ARB_INIT(ack=3D0) to fill the 4-entry send_fifo can flood the host kerne=
l log
at interrupt rate and cause hardirq latency spikes or softlockups on slow
serial consoles.

[ ... ]

> +	message_mask =3D status;
> +	for_each_set_bit(aw_id, &message_mask, AM_ARB_MAX_AW_COUNT) {
> +		u64 message =3D panthor_am_msg_read(&rg->aw_data[aw_id].msg);
> +
> +		rg_handle_message(rg, aw_id, message);
> +	}
> +
> +	gpu_write(rg->iomem, AM_RG_IRQ_CLEAR, status);

[Severity: Medium]
Can clearing AM_RG_IRQ_CLEAR after the for_each_set_bit() loop drop a
follow-up AW message interrupt?

rg_handle_message() synchronously sends replies (such as ARB_VM_INIT with
ack=3D1), so the peer AW can react and assert a new message before the loop
finishes:

CPU0                              Peer AW (CPU1 / VM)
rg_irq_raw_handler()
  panthor_am_msg_read()
  rg_handle_message()
    panthor_am_msg_write(INIT)
                                  receives ARB_VM_INIT(ack=3D1)
                                  sends VM_ARB_GPU_REQUEST
                                    -> re-asserts BIT(aw_id)
  gpu_write(..., AM_RG_IRQ_CLEAR,
            status)               <-- clears new IRQ unread

The same post-loop clear happens in rg_drain_pending_messages().  When a
follow-up VM_ARB_GPU_REQUEST is dropped, GPU access acquisition stalls until
the 5-second timeout expires.  Clearing BIT(aw_id) immediately after
panthor_am_msg_read() and before rg_handle_message() avoids this.

[ ... ]

> +int panthor_resource_group_suspend(struct panthor_arbitration *adev)
> +{
> +	for (int i =3D 0; i < AM_ARB_MAX_RG_COUNT; i++) {
> +		struct panthor_resource_group *rg =3D adev->rg[i];
> +
> +		if (!rg)
> +			continue;
> +
> +		rg_irq_suspend(rg);
> +		rg_drain_pending_messages(rg);
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Should panthor_resource_group_suspend() return -EBUSY instead of 0 when
rg_drain_pending_messages() sends a reply or queues retry work?

If VM_ARB_INIT(ack=3D0) is drained here, rg_handle_message() either writes =
a new
outgoing reply right before parent panthor_system_suspend() disables clocks
and cuts the GPU regulator (risking loss of the reply before the AW reads i=
t),
or queues msg_retry_work and still returns 0 so the hardware powers off only
to resume 1 jiffy later.

[ ... ]

> +	rg =3D devm_kzalloc(dev, sizeof(*rg), GFP_KERNEL);
> +	if (!rg)
> +		return -ENOMEM;
> +
> +	name =3D devm_kasprintf(dev, GFP_KERNEL, "rg%d", i);
> +	if (!name)
> +		return -ENOMEM;
> +
> +	res =3D platform_get_resource_byname(to_platform_device(dev),
> +					   IORESOURCE_MEM, name);
> +	if (!res)
> +		return -ENODEV;

[Severity: Low]
Does this leak devm-managed memory for the lifetime of the bound device when
the named MMIO resource is absent?

panthor_resource_group_init() treats -ENODEV as non-fatal and lets probe
succeed, so devres retains the unused rg (including 16 panthor_am_msg kfifo=
s)
and name allocations until device detach.  Formatting the lookup name on the
stack and checking platform_get_resource_byname() before allocating avoids
this.

[ ... ]

> +	ret =3D devm_request_irq(
> +		dev, irq, rg_irq_raw_handler, irq_flags | IRQF_SHARED,
> +		devm_kasprintf(dev, GFP_KERNEL, "panthor-%s-irq", name), rg);
> +	if (ret)
> +		return ret;

[Severity: Low]
Is the return value of devm_kasprintf() checked here?

Although __devm_request_threaded_irq() falls back to dev_name(dev) on NULL =
so
this will not crash, an allocation failure will fail to propagate -ENOMEM a=
nd
silently lose the per-RG IRQ name in /proc/interrupts.

[ ... ]

> +int panthor_resource_group_init(struct panthor_arbitration *adev)
> +{
> +	for (int i =3D 0; i < AM_ARB_MAX_RG_COUNT; i++) {
> +		int ret =3D resource_group_init(adev, i);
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
Should panthor_resource_group_init() fail if no resource group was
initialized?

When rg0 is absent from the DT, resource_group_init() returns -ENODEV and t=
his
function returns 0 anyway.  panthor_arbitration_probe() then succeeds with =
all
adev->rg[] entries NULL and populates child GPU devices, leaving the
arbitration device non-functional (no IRQ handler or AW messaging) while al=
so
retaining the unused devm allocations from resource_group_init().  Tracking
whether at least one resource group was initialized and returning -ENODEV if
none was found would fail probe cleanly.

[1] https://lore.kernel.org/r/202611111629.kkrg6syk-lkp@intel.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209161518.3540=
772-1-karunika.choo@arm.com?part=3D5
