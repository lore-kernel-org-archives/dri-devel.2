Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 478E3606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 11:04:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vgpu.io header.i=@vgpu.io header.a=rsa-sha256 header.s=protonmail2 header.b=Xnj63ucZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CE00910E68F;
	Sun, 20 Dec 2026 11:04:23 +0000 (UTC)
Received: from mail-244102.protonmail.ch (mail-244102.protonmail.ch
 [109.224.244.102])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BBAFF10E180
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 08:27:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vgpu.io;
 s=protonmail2; t=1797668852; x=1797928052;
 bh=72rB/2UgGBH7EUprCGdvxBzxGVklJw9YrUhUJmZd1CY=;
 h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=Xnj63ucZzQotDp7lYzm0XKIKn8CbIMplHgd/+n7+qG9QR5bMQUX4cOnfCqjJ1jDq7
 vqirmaP/rUrYSot6RVo8r6Xr7SjBtsDTch9hlHFe3bRklS2Nr333YpFy4/LJDEG30Z
 dWik7C6lwzZHf4Hlwtv0d6x489le6VY8CFllgymlcAsFTkwiGXfcvctwm/F3MweiqR
 t56n3Arg6LRu8dWQ++lF3d4CCjpDX896lXWS8Bw7c5sgDktEGpqkXBg9qLQ/BsPOVt
 QyG418T9E+QkKeCZoDV0VaKyOodrqpHkZtZwWrf4mxINyiksIptUvmHuJl5j9wlat7
 x7mQCIJOPz7Jg==
Date: Sat, 19 Dec 2026 08:27:29 +0000
To: "alex@shazbot.org" <alex@shazbot.org>, "jgg@nvidia.com" <jgg@nvidia.com>,
 "kevin.tian@intel.com" <kevin.tian@intel.com>,
 "kwankhede@nvidia.com" <kwankhede@nvidia.com>,
 "dakr@kernel.org" <dakr@kernel.org>,
 "acourbot@nvidia.com" <acourbot@nvidia.com>,
 "airlied@redhat.com" <airlied@redhat.com>,
 "simona.vetter@ffwll.ch" <simona.vetter@ffwll.ch>
From: Arthur Rasmusson <arthur@vgpu.io>
Cc: "aliceryhl@google.com" <aliceryhl@google.com>,
 "lyude.paul@maintainer.cc" <lyude.paul@maintainer.cc>,
 "bhelgaas@google.com" <bhelgaas@google.com>,
 "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
 "nova-gpu@lists.linux.dev" <nova-gpu@lists.linux.dev>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "nouveau@lists.freedesktop.org" <nouveau@lists.freedesktop.org>,
 "linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [RFC] vfio/vgsp: mediated vGPU driver for GSP-capable NVIDIA GPUs
Message-ID: <ej_U2pF-aqS60dreyWnTAn4m_wJ8RtfHCNK1UkBJ3cdllQDH-qVlbT3psKJkHQ7aGzKEJsbo8W536CjEHUqqwb4H8WzhDsHDjen2NYAwcj8=@vgpu.io>
Feedback-ID: 83849675:user:proton
X-Pm-Message-ID: 479bb146a62227eeb3726bbad76777f45d3ec6a0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature";
 micalg=pgp-sha512;
 boundary="------bcfe5ed8ad7f1e93978225c988a7157ec0d7222c7294d3c148db02e52515e92b";
 charset=utf-8
X-Mailman-Approved-At: Sun, 20 Dec 2026 11:04:04 +0000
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
--------bcfe5ed8ad7f1e93978225c988a7157ec0d7222c7294d3c148db02e52515e92b
Content-Type: multipart/mixed;boundary=---------------------253c876048c89a37bbab3ecd3d36dfcb

-----------------------253c876048c89a37bbab3ecd3d36dfcb
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;charset=utf-8

Hi all,

I am writing to gather early architectural feedback before preparing a
patch series to upstream vgsp, a GPL-2.0 pure-C VFIO mediated device
(mdev) host driver (proposed at drivers/vfio/pci/vgsp/) for GSP-capable
NVIDIA GPUs (Turing TU10x and newer).

vgsp allows multiple Linux and Windows KVM guests to share a single
physical GPU using unmodified stock guest drivers (Linux NVIDIA open/
proprietary drivers, Windows 10/11 WHQL WDDM drivers, and open-source
nvdriver) without requiring SR-IOV VFs or proprietary license servers.

This RFC proposes upstreaming the standalone pure-C driver currently on
our master branch (v1.0.6), which loads all NVIDIA GSP and Falcon
firmware through request_firmware() from standard linux-firmware paths.
Because upstream nova-core is also being developed for GSP-based NVIDIA
GPUs, we have additionally prototyped a nova-core auxiliary-bus version
(linked below) and would appreciate maintainer guidance on the preferred
upstream path before we split the code into a reviewable [PATCH v1]
series.

1. Architecture and Isolation Model
-----------------------------------

Modern NVIDIA GPUs offload Resource Manager (RM) control to an on-die
RISC-V GPU System Processor (GSP). vgsp separates mediation from
execution:

=C2=A0 a) Mediated control plane (host):
=C2=A0 =C2=A0 =C2=A0- Each mdev exposes a virtual PCIe function through VF=
IO (config
=C2=A0 =C2=A0 =C2=A0 =C2=A0space, BAR0 shadow, MSI-X via eventfd, demand-p=
aged BAR1 GMMU,
=C2=A0 =C2=A0 =C2=A0 =C2=A0and a strict per-mdev VRAM quota).
=C2=A0 =C2=A0 =C2=A0- Guest GSP boot handshakes and GSP-RM message-queue R=
PCs are
=C2=A0 =C2=A0 =C2=A0 =C2=A0terminated on the host. vgsp validates guest-su=
pplied headers,
=C2=A0 =C2=A0 =C2=A0 =C2=A0handles, sizes, and page-table apertures before=
 allocating
=C2=A0 =C2=A0 =C2=A0 =C2=A0physical GPU resources via its own physical GSP=
-RM session.

=C2=A0 b) Execution plane (physical silicon):
=C2=A0 =C2=A0 =C2=A0- Guest channels (GR0, Copy Engine, Compute) and GMMU =
page tables
=C2=A0 =C2=A0 =C2=A0 =C2=A0(4-level VER2 on Turing/Ampere; 5-level VER3 wi=
th 2 MiB huge
=C2=A0 =C2=A0 =C2=A0 =C2=A0leaves on Blackwell) are mirrored onto disjoint=
 physical VRAM
=C2=A0 =C2=A0 =C2=A0 =C2=A0slices and hardware runlist channels.
=C2=A0 =C2=A0 =C2=A0- Teardown runs a mandatory Copy Engine zero-scrub of =
released
=C2=A0 =C2=A0 =C2=A0 =C2=A0VRAM (verified leaked_words=3D0) and GPU fault =
containment; when
=C2=A0 =C2=A0 =C2=A0 =C2=A0the last mdev is removed, the physical GPU clea=
nly rebinds back
=C2=A0 =C2=A0 =C2=A0 =C2=A0to the host driver without a reboot.

2. Reference Implementations (C Master and Nova-Core Version)
-------------------------------------------------------------

=C2=A0 - Proposed C driver (master branch, v1.0.6):
=C2=A0 =C2=A0 =C2=A0 https://github.com/arthurrasmusson/open-iov
=C2=A0 =C2=A0 =C2=A0 https://github.com/arthurrasmusson/open-iov/tree/mast=
er/kernel
=C2=A0 =C2=A0 =C2=A0 https://github.com/arthurrasmusson/open-iov/blob/mast=
er/docs/upstream.md

=C2=A0 - Nova-Core 2nd-level auxiliary-bus version (non-fork prototype,
=C2=A0 =C2=A0 "nova-core.vgsp" over drivers/gpu/nova-core/ + C ABI proposa=
l):
=C2=A0 =C2=A0 =C2=A0 https://github.com/arthurrasmusson/open-iov/pull/12

=C2=A0 - Stacked optional #![no_std] Rust isolation core prototype
=C2=A0 =C2=A0 (CONFIG_VFIO_VGSP_RUST for RPC/GMMU/VRAM validation):
=C2=A0 =C2=A0 =C2=A0 https://github.com/arthurrasmusson/open-iov/pull/13

=C2=A0 - Design comparison (standalone C vs. nova-core adoption):
=C2=A0 =C2=A0 =C2=A0 https://open-iov.org/index.php/Nova-Core_Adoption_Deb=
ate

3. Current Hardware Testing and Build State (master, v1.0.6)
------------------------------------------------------------

=C2=A0 - Turing TU104 (x86_64, Linux 6.8):
=C2=A0 =C2=A0 * 2-VM multi-tenant suite: sysfs VRAM quota enforcement, tea=
rdown
=C2=A0 =C2=A0 =C2=A0 GDDR6 zero-scrub (leaked_words=3D0), concurrent compu=
te fairness,
=C2=A0 =C2=A0 =C2=A0 noisy-neighbor containment, 0 GPU faults, clean host =
rebind.
=C2=A0 =C2=A0 * 3-hour simultaneous 3-OS mixed-API soak (Linux host + Wind=
ows 10
=C2=A0 =C2=A0 =C2=A0 WHQL 621.47 running D3D11/D3D12/Vulkan/OpenGL/CUDA + =
Linux guest
=C2=A0 =C2=A0 =C2=A0 620.85.02 running CUDA/Vulkan/OpenGL): 2.7M GSP RPCs,=
 flat VRAM
=C2=A0 =C2=A0 =C2=A0 and ioremap accounting, 0 GPU faults, 0 unexpected ke=
rnel warnings.
=C2=A0 - Blackwell GB10 (2x DGX Spark, aarch64, Linux 7.0, Secure Boot):
=C2=A0 =C2=A0 * 2-VM multi-tenant isolation (leaked_words=3D0, 0 faults) a=
nd
=C2=A0 =C2=A0 =C2=A0 sustained multi-node TP=3D2 inference soaks over RoCE=
 (0 faults).
=C2=A0 - Build and firmware hygiene on master:
=C2=A0 =C2=A0 * All firmware blobs loaded via request_firmware() with
=C2=A0 =C2=A0 =C2=A0 MODULE_FIRMWARE() declarations (zero embedded firmwar=
e or registry
=C2=A0 =C2=A0 =C2=A0 hex arrays).
=C2=A0 =C2=A0 * W=3D1 clean on x86_64 and aarch64, 0 errors under checkpat=
ch.pl
=C2=A0 =C2=A0 =C2=A0 across kernel/, and release builds (CONFIG_VFIO_VGSP_=
DEBUG=3Dn)
=C2=A0 =C2=A0 =C2=A0 strip all debugfs and fault-injection hooks.

4. Planned Cleanup Before [PATCH v1]
------------------------------------

Before posting actual patches against linux-next, we plan to complete
the remaining readiness items tracked in docs/upstream.md:

=C2=A0 1) Strip all out-of-tree LINUX_VERSION_CODE / mdev_compat shims.
=C2=A0 2) Run and resolve sparse (C=3D1) endianness and __iomem/__user che=
cks.
=C2=A0 3) Decompose the large C compilation units into bisectable patches
=C2=A0 =C2=A0 =C2=A0(<2,500 lines per patch) for a focused Turing v1 serie=
s, with
=C2=A0 =C2=A0 =C2=A0Documentation/driver-api/vfio-vgsp.rst, sysfs ABI docs=
, and a
=C2=A0 =C2=A0 =C2=A0MAINTAINERS entry.

5. Questions for Maintainers
----------------------------

=C2=A0 1) Subsystem placement: Is drivers/vfio/pci/vgsp/ (as a VFIO mdev
=C2=A0 =C2=A0 =C2=A0parent driver) the right home, or would VFIO/DRM maint=
ainers
=C2=A0 =C2=A0 =C2=A0prefer another location?

=C2=A0 2) Standalone C vs. nova-core coordination: We are proposing to
=C2=A0 =C2=A0 =C2=A0upstream the pure-C driver (master) first so it does n=
ot block on
=C2=A0 =C2=A0 =C2=A0upcoming nova-core RM/FIFO/GR/CE APIs and works on non=
-SR-IOV
=C2=A0 =C2=A0 =C2=A0consumer GPUs. Would maintainers prefer this standalon=
e C v1 path,
=C2=A0 =C2=A0 =C2=A0or would DRM/nova-core maintainers prefer that we targ=
et the
=C2=A0 =C2=A0 =C2=A02nd-level nova-core auxiliary-bus model prototyped in =
PR #12
=C2=A0 =C2=A0 =C2=A0instead?

=C2=A0 3) Recommended [PATCH v1] scope: Would a Turing-only v1 series
=C2=A0 =C2=A0 =C2=A0covering core VFIO/mdev lifecycle, GSP-RM mediation, G=
MMU
=C2=A0 =C2=A0 =C2=A0mirroring, and execution (leaving Ampere/Blackwell/GB1=
0, VFIO
=C2=A0 =C2=A0 =C2=A0migration v2, and host-video acceleration for follow-o=
n series)
=C2=A0 =C2=A0 =C2=A0be the right initial review unit?

=C2=A0 4) uAPI / sysfs review: Are there specific VFIO mdev type, VRAM
=C2=A0 =C2=A0 =C2=A0quota sysfs, or security boundary expectations we shou=
ld design
=C2=A0 =C2=A0 =C2=A0into v1 from the start?

Thank you for your time and feedback.

Best regards,
Arthur Hanson Rasmusson <arthur@vgpu.io>
-----------------------253c876048c89a37bbab3ecd3d36dfcb--

--------bcfe5ed8ad7f1e93978225c988a7157ec0d7222c7294d3c148db02e52515e92b
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

wrsEARYKAG0FgmsmP+EJEJZwgIvQZNQcRRQAAAAAABwAIHNhbHRAbm90YXRp
b25zLm9wZW5wZ3Bqcy5vcme81gfpXcLalUSrgcIUUIlq50IVeg7mGsk0+6cn
Chvk+xYhBJ78HALm50On/E8sR5ZwgIvQZNQcAABmSwD/ZLLcgbvjfTrAYvGN
pscin4mP8E7KegXwTwYp97+ohUEBAIoCz8Aqht19Fs1VePMpTIHVrubweFPZ
vhX00UZw450C
=icq9
-----END PGP SIGNATURE-----


--------bcfe5ed8ad7f1e93978225c988a7157ec0d7222c7294d3c148db02e52515e92b--

