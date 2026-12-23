Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A000606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 09:33:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vgpu.io header.i=@vgpu.io header.a=rsa-sha256 header.s=protonmail2 header.b=AARdxOYD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0234710ECED;
	Fri, 25 Dec 2026 09:33:21 +0000 (UTC)
Received: from mail-244102.protonmail.ch (mail-244102.protonmail.ch
 [109.224.244.102])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9149910E32B
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 22:55:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vgpu.io;
 s=protonmail2; t=1798066536; x=1798325736;
 bh=Hr0S52kM1wbsk9NIi5zd8DbAG8DSLaahZmLybBl1fLE=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=AARdxOYDAE+USq8u1zqEibNSbdWa5nZpJWd5ClpujHdP89ZLUadn/nps5DZzBHR5m
 VHSk/YzP3Qhia+JnXbSU0/yEwhFp8jUb/JKjpRmb4sUGZZS+WsML5wq8HAm2+jGx3b
 9+0xM92qlfTOzPPDGnUIeQ1L1fiPfkF8LYHmwsvlRYXcQQlR+Ph2aT24O0APegQ6H0
 F24qQqUH2a1mt3EZ9Ae4eM2RM050DJzNBKSgErzioHaGG0I8ad+FkIEqM1gg6/+RCS
 CsX25dLCPgMUXew7zIN1Og01bBEtGQ7b4GCalDSA0040cyDBnDgPHDymSgbx5FHDPf
 oAcuO1IufRvag==
Date: Wed, 23 Dec 2026 22:55:31 +0000
To: =?utf-8?Q?Silas_M=C3=BCller?= <github@silasmueller.de>
From: Arthur Rasmusson <arthur@vgpu.io>
Cc: Danilo Krummrich <dakr@kernel.org>, "alex@shazbot.org" <alex@shazbot.org>,
 "jgg@nvidia.com" <jgg@nvidia.com>,
 "kevin.tian@intel.com" <kevin.tian@intel.com>,
 "kwankhede@nvidia.com" <kwankhede@nvidia.com>,
 "acourbot@nvidia.com" <acourbot@nvidia.com>,
 "airlied@redhat.com" <airlied@redhat.com>,
 "simona.vetter@ffwll.ch" <simona.vetter@ffwll.ch>,
 "aliceryhl@google.com" <aliceryhl@google.com>,
 "lyude.paul@maintainer.cc" <lyude.paul@maintainer.cc>,
 "bhelgaas@google.com" <bhelgaas@google.com>,
 "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
 "nova-gpu@lists.linux.dev" <nova-gpu@lists.linux.dev>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "nouveau@lists.freedesktop.org" <nouveau@lists.freedesktop.org>,
 "linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "zhiw@nvidia.com" <zhiw@nvidia.com>
Subject: Re: [RFC] vfio/vgsp: mediated vGPU driver for GSP-capable NVIDIA GPUs
Message-ID: <dJvMI4I5o5J2-6pnZQMOriQjOIDf7YnXqItGHJVC9rqrQ4UFUq6xu58W_-fWZItSWdRtI3R0F3ajAFnrXJOMM1Fj6iIanCX0ktjK7xIGpfM=@vgpu.io>
In-Reply-To: <1725902202.211188.1798014227305@webmail.strato.de>
References: <ej_U2pF-aqS60dreyWnTAn4m_wJ8RtfHCNK1UkBJ3cdllQDH-qVlbT3psKJkHQ7aGzKEJsbo8W536CjEHUqqwb4H8WzhDsHDjen2NYAwcj8=@vgpu.io>
 <DNOPHV1U3AJ0.2XF7V3PC8J0UT@kernel.org>
 <wREQpYucUfOqJ8m_J8-lQrhQFNlpXLgtfJal3ORcqH3x_MnPOK4bGVO5RcOq57emhOhLjns5E16SsfDOOcx1b-6jaIQoQOEiKLcz2nW1-qA=@vgpu.io>
 <1725902202.211188.1798014227305@webmail.strato.de>
Feedback-ID: 83849675:user:proton
X-Pm-Message-ID: 45d857e476c1bcbf64815dff0a5983561d5b4bb1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature";
 micalg=pgp-sha512;
 boundary="------9161364bffadefae01415b4916f6c970f5695181cd67b2e6c52888a4717d991f";
 charset=utf-8
X-Mailman-Approved-At: Fri, 25 Dec 2026 09:33:16 +0000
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------9161364bffadefae01415b4916f6c970f5695181cd67b2e6c52888a4717d991f
Content-Type: multipart/mixed;boundary=---------------------efcd4e89542132451677f573907bf294

-----------------------efcd4e89542132451677f573907bf294
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;charset=utf-8

On Wed, 23 Dec 2026 09:23:47 +0100, Silas Mueller wrote:
> The approach to emulate the GSP for a full guest without driver
> modification is also the right path in my opinion. But I am not sure if
> such a thing should happen in kernelspace.

Hi Silas, Danilo, and all,

Thank you both for taking the time to review the RFC and give candid
feedback. We want to be constructive long-term contributors here and
align our work cleanly with nova-core, DRM, and VFIO from the start.

First, on Danilo's feedback: we fully accept nova-core as the single
upstream PCI and GSP owner, and we are not asking to merge our
out-of-tree C driver as-is or duplicate PCI/GSP boot code in linux-next.
One correction on our earlier nova-core auxbus prototype (PR #12): it
passed raw GSP command-queue RPCs across the 2nd-level boundary, which
conflicts with Documentation/gpu/nova/core/guidelines.rst (no firmware
version leakage through the driver API). Any upstream vgsp driver should
sit strictly behind typed, firmware-independent nova-core interfaces,
built incrementally in Rust per Documentation/gpu/nova/guidelines.rst
(using the planned nova-core C wrapper only where VFIO/mdev glue needs
it) as the base primitives in Documentation/gpu/nova/core/todo.rst
mature.

To ground the architectural discussion, our project goals are published
at [1]:

  1) Unmodified guest compatibility: run stock Linux
     (open-gpu-kernel-modules, and nova-drm once guest-ready), Windows
     WHQL, and open-source drivers (nvdriver-windows) over PCIe/GSP-RM,
     with no driver patches or license servers.
  2) Real hardware execution: native GPU virtual addresses on physical
     channels at near bare-metal performance, not API remoting.
  3) Strict multi-tenant isolation: disjoint VRAM slices, validated GMMU
     tables, teardown zero-scrub, and per-channel fault containment.
  4) Broad hardware and version portability: consumer GeForce,
     workstation, embedded, and datacenter GPUs across generations and
     driver releases.
  5) Predictable operations and durable user freedom: clean host PCI
     rebind and a long-term GPLv2 in-kernel virtualization stack.

Within those goals, we believe keeping mediated vGPU in-kernel under
GPLv2 on top of nova-core is the best path for both users and long-term
kernel maintainability, rather than splitting GSP-RM mediation into a
userspace daemon. Here is the five-point framework we use to evaluate
that tradeoff:

  1) Security and isolation boundary: VRAM slice bounds, mandatory Copy
     Engine teardown zero-scrub, PTE kind/comptag sanitization, VER2/
     VER3 GMMU validation, BAR1 aperture translation, and per-channel
     fault containment (TSG preempt + single-tenant reset) cannot be
     trusted to userspace.
  2) Avoiding a permanent custom uAPI burden: exposing raw GPU page
     tables, channel/TSG lifecycles, and fault handling to a userspace
     mediator forces the kernel to freeze a large custom uAPI before
     nova-core and nova-drm have finalized their internal abstractions.
     Keeping vgsp as an in-kernel 2nd-level nova-core auxiliary driver
     exposes only standard VFIO/mdev to QEMU, while every GPU primitive
     stays kernel-internal and freely refactorable alongside nova-drm.
  3) Shared infrastructure and bounded churn: the low-level primitives
     vgsp needs (VRAM buddy allocator, BAR2/instmem, GMMU/PT, FIFO/GR/
     CE, VFN IRQ, and vGPU manager API) are already on nova-core's
     todo.rst. On the guest-facing side, a single 570.144 physical GSP
     release (in linux-firmware.git for tu102/ga102, plus matching
     570.144 on Blackwell) already mediates unmodified guests from R570
     through R621 (Linux 570.144..620.85.02, Windows WHQL 572.83..
     621.47, and nvdriver-windows) across Turing, Ampere, Ada, and
     Blackwell. Guest branch deltas have been narrow framing shims that
     map well onto nova-core's planned versioned trait model.
  4) Hot-path performance: physical channel submission, USERD/doorbells,
     and non-stall IRQ delivery (eventfd/irqfd) belong directly on the
     in-kernel path without userspace round-trips.
  5) Durable GPLv2 user freedom (avoiding VGX/GRID lock-in): NVIDIA's
     VGX/GRID stack placed vGPU mediation in userspace (nvidia-vgpud,
     nvidia-vgpu-mgr, libnvidia-vgpu.so) over a thin kernel stub. That
     split enabled license servers, SKU allowlists, and locking GeForce
     and embedded GPUs out of hardware virtualization. On CPUs, keeping
     core virtualization in the GPLv2 kernel (kvm.ko, Xen) gave users
     durable hypervisor support across generations; repeating a
     userspace split for GPUs risks bringing those same limits back.

Just as with KVM and QEMU, we see userspace owning hypervisor policy and
orchestration: VM lifecycle, PCI topology, sysfs mdev profile selection
and sizing, and display frontends (SPICE, Looking Glass, etc.), while
device access, isolation, hardware execution, and virtual GSP-RM
mediation stay together in-kernel on nova-core (overview at [2]).

We would love to start contributing usefully right away. We have live
test hardware across Turing (TU104), Ampere (GA102), Ada (AD102), and
Blackwell (GB202, GB10) running multi-VM VFIO workloads, and we are
happy to help with review, hardware testing, and multi-VM VFIO test
coverage (aligned with the CI pipeline task in todo.rst) as nova-core
brings up VRAM allocation, MMU/PT, FIFO/GR/CE, VFN IRQ, and the vGPU
manager API.

To make sure our work aligns cleanly with your roadmap:

1) As nova-core designs the base API and vGPU manager API in todo.rst,
   what typed, firmware-independent traits should we align on so an
   in-kernel 2nd-level mediated vGPU driver (for non-SR-IOV GeForce,
   workstation, and embedded GPUs) and SR-IOV vfio/nova-vgpu share one
   clean foundation?

2) Internally within an in-kernel vgsp driver, what module boundary
   between the nova-core-backed isolation/execution core and the
   versioned guest GSP-RM mediation layer would make upstream review
   and long-term maintenance cleanest for DRM and VFIO maintainers?

3) Where can our testing, hardware validation, or incremental patches
   add the most value to nova-core right now without adding review load
   or slowing down nova-core and nova-drm?

[1] https://open-iov.org/index.php/Project_Goals
[2] https://open-iov.org/index.php/System_Overview

Best regards,
Arthur

-----------------------efcd4e89542132451677f573907bf294--

--------9161364bffadefae01415b4916f6c970f5695181cd67b2e6c52888a4717d991f
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

wrsEARYKAG0FgmssUVQJEJZwgIvQZNQcRRQAAAAAABwAIHNhbHRAbm90YXRp
b25zLm9wZW5wZ3Bqcy5vcmfnNml0tKmx6pI5Dmd7/7FXP8WjQBwlP7Fsh2j9
XNGtVhYhBJ78HALm50On/E8sR5ZwgIvQZNQcAABAMwD/f4/7HsAOJFmbHUCR
sqAGqWzxNoXdhpHb09Nm8O5XosUBAKCeIrKNZTtuTG9bx39DWkVcp1KiVkna
2b1a1z1q/sYB
=ctW4
-----END PGP SIGNATURE-----


--------9161364bffadefae01415b4916f6c970f5695181cd67b2e6c52888a4717d991f--

