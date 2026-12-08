Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A8E7606A32D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 00:58:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kmAxuVQd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 981DD10F75E;
	Tue,  8 Dec 2026 00:58:37 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 504DB10F75E
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 00:58:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4BC7160D54;
 Tue,  8 Dec 2026 00:58:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 254F81F0092B;
 Tue,  8 Dec 2026 00:58:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796691510;
 bh=+Q567KIvp4yj9VX17Gy48A3NQTB458CBJ/jqlvx0jKM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=kmAxuVQdc0qrQC+6R9dMJZLolpsiygjUVWPrFhde+Azp57RBu4BGUaRTKEMPBSsgB
 7kosGAjpCy9Sdxkbk0xCiEfiox/0/IkYUrW8vlYaOIcXZUg8vrJrpeiwz6lz8FrMJc
 XBJ/p7Cv9gDVgByQKIhqxt8qYh6subVfYstMu3Jp3Xp2Gb5oY4ZkXtkSgtb2mwxqSQ
 8jO6yGC5OD9gd328Dnc0zsv4iTpCv5Sb36LvEavaDJXSry++AQVf1h1qkd7JqxudE8
 +/+kK7sz/6GyCu5VLUz3K1qIHBMVNUvSVRiRXW10+daVARJfcaHI7lBLZz5voEUpr1
 TYVnMjV5jwYdA==
Message-ID: <sashiko-outbox-255504@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 26/34] gpu: nova-core: vgpu: add instance shutdown
To: "Alok Kumar" <alkumar@nvidia.com>, dakr@kernel.org, acourbot@nvidia.com,
 kvm@vger.kernel.org, nova-gpu@lists.linux.dev, linux-pci@vger.kernel.org
Cc: alex@shazbot.org, jgg@nvidia.com, yishaih@nvidia.com,
 skolothumtho@nvidia.com, kevin.tian@intel.com, airlied@gmail.com,
 simona@ffwll.ch, ojeda@kernel.org, alex.gaynor@gmail.com, boqun.feng@gmail.com,
 gary@garyguo.net, bjorn3_gh@protonmail.com, lossin@kernel.org,
 a.hindborg@kernel.org, aliceryhl@google.com, tmgross@umich.edu,
 markus.probst@posteo.de, jhubbard@nvidia.com, apopple@nvidia.com,
 joelagnelf@nvidia.com, ecourtney@nvidia.com, cjia@nvidia.com,
 smitra@nvidia.com, kjaju@nvidia.com, ankita@nvidia.com, aniketa@nvidia.com,
 kwankhede@nvidia.com, targupta@nvidia.com, zhiwang@kernel.org, zhiw@nvidia.com,
 boqun@kernel.org, daniel.almeida@collabora.com, tamird@kernel.org,
 work@onurozkan.dev, jgg@ziepe.ca, bhelgaas@google.com, kwilczynski@kernel.org,
 dri-devel@lists.freedesktop.org, peter@colberg.org, xinmengs@nvidia.com
In-Reply-To: <69bed514b73c383967486c719b53f80cb81a8fe6.1796642647.git.alkumar@nvidia.com>
References: <cover.1796642647.git.alkumar@nvidia.com>
 <69bed514b73c383967486c719b53f80cb81a8fe6.1796642647.git.alkumar@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 08 Dec 2026 00:58:27 +0000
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
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] gpu: nova-core: vgpu: premature needs_teardown in
  VgpuInstance::bootload()
- [Medium] gpu: nova-core: release_all() repeats busy-wait timeouts
  across instances
--

commit 0c3bf20f33b8d7a4f11b1cc9f8bb8df72d51de1b
Author: Zhi Wang <zhiw@nvidia.com>

gpu: nova-core: vgpu: add instance shutdown

This commit adds vGPU instance shutdown and cleanup commands, tears down
instances on destruction or failed creation before unmapping the communicat=
ion
buffer, and releases all active instances when VgpuManagerInner is dropped.

> diff --git a/drivers/gpu/nova-core/vgpu/instance.rs b/drivers/gpu/nova-co=
re/vgpu/instance.rs
> index 607a3d02a4a7b..b03604213caf6 100644
> --- a/drivers/gpu/nova-core/vgpu/instance.rs
> +++ b/drivers/gpu/nova-core/vgpu/instance.rs

[ ... ]

> @@ -196,6 +222,7 @@ fn bootload(
>          );
> =20
>          self.comm.clear_plugin_ready()?;
> +        self.needs_teardown =3D true;
>          send_bootload(dev, cmdq, &payload)?;
> =20
>          wait_plugin_ready(dev, &self.comm)?;

[Severity: Medium]
Should needs_teardown only be set once send_bootload() has actually queued =
the
command without an explicit firmware rejection?

send_bootload() collapses pre-send errors in send_command_element() and
explicit non-OK status replies from the GSP into a plain Result.  When eith=
er
happens, create_instance() runs teardown(), which calls send_shutdown() for=
 a
plugin task that was never started.

Because no completion event arrives, send_shutdown() spins for 10 seconds
while holding the instances and cmdq mutexes, times out with ETIMEDOUT, and
skips self.comm.unmap().  create_instance() then retains the unbooted
instance, leaking its GFID, VRAM slot, and channel IDs until device removal.

[ ... ]

> +    /// Release the registry while the manager's MM and firmware depende=
ncies remain available.
> +    pub(super) fn release_all(&mut self, vgpu: &VgpuManagerInner<'res>) {
> +        for instance in &mut self.instances {
> +            // Failed operations retain their resources until this final=
 device removal.
> +            // Do not resubmit commands whose firmware outcome was uncer=
tain.
> +            if instance.failure.is_none() {
> +                if let Err(error) =3D instance.teardown(vgpu) {
> +                    dev_err!(
> +                        vgpu.dev,
> +                        "vGPU teardown failed for gfid=3D{}: {:?}\n",
> +                        instance.gfid.get(),
> +                        error,
> +                    );
> +                }
> +            }
> +        }
> +        self.instances.clear();
> +    }

[Severity: Medium]
Can release_all() trigger softlockups or multi-minute stalls on device remo=
val
when the GSP is unresponsive or the GPU is disconnected with multiple active
instances?

After a send_shutdown() timeout, the loop continues calling teardown() for
every remaining instance instead of aborting.  Each timeout spins for 10
seconds in CmdqInner::wait_for_msg() via read_poll_timeout() with a 1us
fsleep() (udelay(1)) and no cond_resched().

Because teardown() returns before self.comm.unmap(), self.instances.clear()
then drops every still-mapped BarMapping, adding another 2 seconds per
instance of Delta::ZERO busy-spinning in Tlb::flush() when a disconnected G=
PU
reads 0xffffffff from NV_TLB_FLUSH_CTRL.

Even two or three active instances exceed the 20-second softlockup watchdog
while holding the instances and cmdq mutexes, even though GspResources::dro=
p()
unloads the GSP right afterward.  Aborting the firmware teardown loop on
ETIMEDOUT would avoid multiplying the timeout across all instances.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796642647.gi=
t.alkumar@nvidia.com?part=3D26
