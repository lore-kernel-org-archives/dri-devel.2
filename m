Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34EF0606A31F
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 09:33:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vgpu.io header.i=@vgpu.io header.a=rsa-sha256 header.s=protonmail2 header.b=D2RZWIBb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 53D3210F1DF;
	Fri, 25 Dec 2026 09:33:30 +0000 (UTC)
X-Greylist: delayed 26022 seconds by postgrey-1.36 at gabe;
 Thu, 24 Dec 2026 06:09:21 UTC
Received: from mail-106105.protonmail.ch (mail-106105.protonmail.ch
 [79.135.106.105])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8867C10E7DA
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:09:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vgpu.io;
 s=protonmail2; t=1798092558; x=1798351758;
 bh=PiQVUDc3BWQhzrQhksl3DxZGWqlaF8QfTnHqbE+OunI=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=D2RZWIBbvKukMeDes+TaqmC1pyL2HD2VUsx5rWBbhfeui9JXhZu9Hkg5e8Hvn0uac
 rmFza6w8C6ur0yfUwBX02WYExI1qlBHlcLA74WIY2AU0BmTAF7A/5XkWjeM4+WweYV
 0IUxrHsiIh63jrCUCqZqlj0+CtaujQYsIb9+RPAqGjXQ2l2EtUsaQr8PRkzBlz9JSj
 FUV/Q85diBjHB61LXhelvg2ad6vBUjYN0hpAcm0OFvep/5imRuYF+5e1iCs039h53f
 PYIuQQeg0c0sIfrP63hWWZLXUgoOcT306SbveOsZyQCZGMuGbKPP/V+rHgxuhaRhlR
 u6jshlqtTOZVA==
Date: Thu, 24 Dec 2026 06:09:12 +0000
To: Alexandre Courbot <acourbot@nvidia.com>
From: Arthur Rasmusson <arthur@vgpu.io>
Cc: =?utf-8?Q?Silas_M=C3=BCller?= <github@silasmueller.de>,
 Danilo Krummrich <dakr@kernel.org>, "alex@shazbot.org" <alex@shazbot.org>,
 "jgg@nvidia.com" <jgg@nvidia.com>,
 "kevin.tian@intel.com" <kevin.tian@intel.com>,
 "kwankhede@nvidia.com" <kwankhede@nvidia.com>,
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
Message-ID: <FF7qWc06EUKtNuXR4Zg5oDfwS4JpH2HAEkxBUZKeaDXawI-32JyjfK9BGzysZ_B8UDV0SwnhY71FiQqRIdDwRxo_lJrwgf9zNmIRlb24ORs=@vgpu.io>
In-Reply-To: <DNSK6003BFIG.FBZX2NJH6V8L@nvidia.com>
References: <ej_U2pF-aqS60dreyWnTAn4m_wJ8RtfHCNK1UkBJ3cdllQDH-qVlbT3psKJkHQ7aGzKEJsbo8W536CjEHUqqwb4H8WzhDsHDjen2NYAwcj8=@vgpu.io>
 <DNOPHV1U3AJ0.2XF7V3PC8J0UT@kernel.org>
 <wREQpYucUfOqJ8m_J8-lQrhQFNlpXLgtfJal3ORcqH3x_MnPOK4bGVO5RcOq57emhOhLjns5E16SsfDOOcx1b-6jaIQoQOEiKLcz2nW1-qA=@vgpu.io>
 <1725902202.211188.1798014227305@webmail.strato.de>
 <dJvMI4I5o5J2-6pnZQMOriQjOIDf7YnXqItGHJVC9rqrQ4UFUq6xu58W_-fWZItSWdRtI3R0F3ajAFnrXJOMM1Fj6iIanCX0ktjK7xIGpfM=@vgpu.io>
 <DNSK6003BFIG.FBZX2NJH6V8L@nvidia.com>
Feedback-ID: 83849675:user:proton
X-Pm-Message-ID: 82ea9da0ef7ff1bc4cf7af47932bead24223c832
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature";
 micalg=pgp-sha512;
 boundary="------ff0677521cbc3ad05fa14a2e075547ba74c245ecf5a3e5f61bb9f30c23c03cb6";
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------ff0677521cbc3ad05fa14a2e075547ba74c245ecf5a3e5f61bb9f30c23c03cb6
Content-Type: multipart/mixed;boundary=---------------------3265a0541d91bab0c9387aad3abb8e15

-----------------------3265a0541d91bab0c9387aad3abb8e15
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;charset=utf-8

On Thu, 24 Dec 2026 10:06:05 +0900, Alexandre Courbot wrote:
> No thanks. I won't entertain any more of that nonsensical LLM word
> salad.
>
> And to be completely clear: firm and final NACK. We won't support an
> in-kernel GSP emulator that targets moving and undocumented firmware
> ABIs for a forever-growing list of proprietary guest drivers. If someone
> wants to do that, that belongs in user-space, as Silas has clearly
> demonstrated is doable.
>
> Please stop wasting maintainer bandwidth with this.

Hi Alexandre, Danilo, and all,

Let's keep this civil and focused on technical merit
(Documentation/process/code-of-conduct.rst).

This is not LLM-generated noise. Open-IOV's effort to liberate GPU
virtualization goes back to 2021 (from OpenMdev / LibVF.IO to vgsp.ko
today, with public monthly community calls [1]) and runs live across
Turing, Ampere, Ada, and Blackwell silicon.

I do take responsibility for packing dense GPU shorthand into my last
note without definitions, at a time when maintainers are rightly tired
of low-effort AI traffic. Every term comes directly from NVIDIA's
public open-gpu-kernel-modules headers [2] and standard kernel APIs
(plain-English definitions are on our Glossary [3]):

- PTE kind / comptag sanitization: stripping guest compression bits
  when no host CBC backing exists to prevent cross-tenant corruption.
- Teardown zero-scrub: Copy Engine (CE) wipe of a tenant's VRAM slice
  before reuse (zero residual leakage).
- TSG preempt / fault containment: preempting and resetting only a
  faulting tenant's Time-Slice Group so peer VMs stay up.
- BAR1 translation & VFN IRQ: confining guest BAR1 access to its own
  VRAM slice and delivering non-stall completion IRQs via irqfd.

On the technical points in your NACK:

1) The interface is neither "undocumented" nor "proprietary-only".
   GSP-RM RPC structs, RM classes, and GMMU VER2/VER3 PTE formats are
   published by NVIDIA under dual MIT/GPLv2 [2] and already used
   in-tree by Nouveau and nova-core (firmware in linux-firmware.git).
   Our guests include open-source Linux drivers (open-gpu-kernel-
   modules, Nouveau, and nova-drm once guest-ready) and open-source
   Windows drivers (nvdriver-windows). Empirically, one 570.144
   physical GSP image mediates R570-R621 guests via small framing
   shims.

2) Userspace mediation is neither simpler for the kernel nor neutral
   for users. As Silas noted, a userspace mediator still requires a
   new, permanent kernel uAPI for GPU page-table validation, VRAM and
   time-slice quotas, per-channel faults, and direct VM interrupts
   (Documentation/process/stable-api-nonsense.rst,
   Documentation/gpu/drm-uapi.rst). An in-kernel 2nd-level nova-core
   driver exposes only standard VFIO/mdev while keeping GPU internals
   refactorable alongside nova-drm. Historically, the userspace split
   (nvidia-vgpud / nvidia-vgpu-mgr) is also the exact tool used to
   enforce license servers and lock GeForce, workstation, and embedded
   GPUs out of hardware virtualization.

Candidly, this also raises a structural conflict of interest.
vfio/nova-vgpu serves enterprise SR-IOV SKUs, while mediated vGPU
unlocks hardware virtualization on consumer and embedded GPUs that
NVIDIA restricts commercially via paid vGPU licensing. Kernel
governance calls for judging architecture on technical merit and
community benefit (Documentation/process/code-of-conduct.rst,
Documentation/process/3.Early-stage.rst), not vendor SKU boundaries.
A blanket refusal from an employee of the vendor enforcing that
restriction warrants open technical review by the broader DRM, VFIO,
and Nova maintainership.

Nor is this wasted effort: personal Linux users want isolated desktop
and gaming VMs on RTX cards they already own, and industry/research
teams need hardware-isolated microVM AI agents and multi-tenant
workloads on workstations and embedded SoCs (such as DGX Spark).

Like any long-term Unix/Linux community project, we are here for the
multi-year haul: pro-open, pro-Linux, and committed to earning trust
through working code, clear documentation, and 5-GPU hardware testing.
I welcome constructive technical discussion with Danilo, Dave, Simona,
Alex, Kevin, Silas, and the broader list - and my door remains open to
you as well, Alexandre.

[1] https://open-iov.org/index.php/Community_and_Events
    (recordings: https://youtube.com/@open-iov-dn9db)
[2] https://github.com/NVIDIA/open-gpu-kernel-modules
[3] https://open-iov.org/index.php/Glossary

Best regards,
Arthur

-----------------------3265a0541d91bab0c9387aad3abb8e15--

--------ff0677521cbc3ad05fa14a2e075547ba74c245ecf5a3e5f61bb9f30c23c03cb6
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

wrsEARYKAG0FgmsstvcJEJZwgIvQZNQcRRQAAAAAABwAIHNhbHRAbm90YXRp
b25zLm9wZW5wZ3Bqcy5vcmc/jWyvear/x/Jmpk+M6dkmoJR6/Dwo2iyxiEF7
HhSldRYhBJ78HALm50On/E8sR5ZwgIvQZNQcAACBNAEAmZUS+L+h5+YnXgeh
7RfG39XdTcFecj3Up7N9bHSdNEkBAJws4keAejL1bBg3s0LA0MZhkrgPgIqZ
7YluwZ23Hw8F
=QNir
-----END PGP SIGNATURE-----


--------ff0677521cbc3ad05fa14a2e075547ba74c245ecf5a3e5f61bb9f30c23c03cb6--

