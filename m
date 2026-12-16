Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33DA4606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 11:41:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=OMR6Y3VV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 930341127C6;
	Wed, 16 Dec 2026 11:40:58 +0000 (UTC)
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F4F61127C1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 11:40:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de; 
 s=gloria202408;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:
 References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
 bh=wtRyFuAXUISHZ/djkCbkdGqLIFJUBzQ2AJ1VqhVWr/U=; b=OMR6Y3VVE+3wuFycbrRJeDweXt
 Wmyo9Kpvums9kY2TQIFUSgm+6N5TAZHTI/VnNnJD/wFxLf7mriX+l8rsRzimHe8nWBciVmfXi/3NT
 yfA8PUBT1s21EbtDwclF6/IGQArhIoHEnGNVYr4BkddZPG7AX6SnpY5H4Kqls2dK3Kl3wZobDa9iA
 ZDPTMXXXRl61myu4XwAoFfbbwiIV9fMIYNY3/ke6bTLNeVEGN+GiN/TLcjKLQMatwA8ENakbGxWDr
 JRvPv2/EY7KMIXgm8GxoMJrJ7K8wA34fBbT4iYqjFxdOkzmYueTOgn1TeuJdx+XfzmKN595RhengX
 dR+x7bnQ==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, Midgy BALON <midgy971@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>,
 Joerg Roedel <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Midgy BALON <midgy971@gmail.com>
Subject: Re: [PATCH 00/13] RK3568 NPU support for the rocket accelerator (RFC
 v7)
Date: Wed, 16 Dec 2026 12:40:43 +0100
Message-ID: <agl_FpiYQ3OMdbkjMNVSjA@sntech.de>
In-Reply-To: <20261216095343.2504526-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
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

Hi,

Am Mittwoch, 16. Dezember 2026, 10:53:30 Mitteleurop=C3=A4ische Normalzeit =
schrieb Midgy BALON:
> RFC v7 of the RK3568 NPU support for the mainline rocket accelerator,
> addressing the sashiko review of v6, same base (v7.4-rc4).
>=20
> Patches are ordered by subsystem (dt-bindings, dts, accel driver, iommu) =
so
> each maintainer can pick theirs; happy to split into separate series if
> preferred.
>
> Changes since v6 (series-id 20261216081143.2332759-1-midgy971@gmail.com):

this v7 has broken threading though. v6 had that still working.

Please also try to have the vX in the individual patch subject, i.e.

	"[PATCH v6 02/13] foo bar"

this helps identifying things even in the case threading has broken.


Heiko

> - 01: single if/then/else with "sram-supply: false" in the else branch
>   instead of a second if + "not: required:".
> - 03: regulator-enable-ramp-delay is an enable time in microseconds, not
>   a slew rate like regulator-ramp-delay: set to 500 us (RK809 enable
>   ramp) instead of copying the 6001 uV/us value, which added ~6 ms of
>   synchronous latency on every PD_NPU power-on.  NPU phandle overrides
>   moved into alphabetical order; trailing blank line at EOF removed.
> - 08: rocket_core_reset() now runs with a runtime PM reference held, so
>   autosuspend cannot gate the clocks while the reset lines are asserted,
>   and rocket_ioctl_create_bo() fails with -EAGAIN while a reset is
>   pending on any core, so a concurrent iommu_map_sgtable() cannot issue
>   IOMMU MMIO while the AHB/AXI reset is asserted.
> - 09: all detach sites go through the new rocket_core_detach_vm();
>   rocket_core_fini() stops the scheduler first, then resumes the device
>   (which also resumes the IOMMU through the device link), masks and
>   synchronizes the IRQ and resets the core before detaching, so no DMA or
>   IRQ can race the detach.  rocket_postclose() detaches the closing fd's
>   VM from any core still holding it, so its page tables are not pinned
>   until the next job on that core.  (The remaining sashiko notes on this
>   patch -- the stall handshake now only happening on VM switch, and
>   TLB zaps under IRQ-off on BO map/unmap -- are the inherent cost of
>   keeping the domain attached and are left as-is.)
> - 11: GFP_DMA32 requires CONFIG_ZONE_DMA32 (the page allocator BUG_ONs
>   otherwise): fall back to GFP_DMA when only ZONE_DMA exists, and
>   fail with -ENOMEM when the kernel has no low-memory zone at all.
> - 12 (Jiaxing Hu's patch, kept as author with his Signed-off-by): map
>   -EINTR/-ERESTARTSYS from drm_gem_lock_reservations() to -EAGAIN, so the
>   DRM core does not restart the ioctl with unchanged parameters and
>   replay the jobs already queued in the batch.
> - 13: ops selection moved from a probe-time of_device_is_compatible()
>   override to the match table: "rockchip,rk3576-iommu" and
>   "rockchip,rk3588-iommu" are listed explicitly (plain v2 ops) ahead of
>   "rockchip,rk3568-iommu" (GFP_DMA32 + 32-bit DMA mask), because the
>   RK3576/RK3588 DT nodes list "rockchip,rk3568-iommu" as a fallback
>   compatible and would otherwise have been downgraded too.  The RK3568
>   DMA mask is 32 bits since the DTE address field is 32-bit; the PTEs
>   themselves can still carry a 40-bit PA (rk_mk_pte_v2).
>=20
> Verified on a Radxa ROCK 3B (RK3568, 8 GiB), booted as extlinux l19 with =
this
> series (branch v7) plus the Ethernet PHY LED dtb pick: conv2d-cal int8 ma=
xdiff=3D1
> (computes), MobileNetV1 int8 top1 match (class 550), maxdiff=3D1, exact=
=3D99.2%,
> 122.5 ms NPU vs 156.6 ms CPU (single run incl. delegate setup; NPU clock =
is the
> DT-assigned 200 MHz), 20x open/close of /dev/accel/accel0 after submits: 0
> WARNING/BUG in dmesg, no BUS_ERROR, no job timeouts.
>=20
> Tooling disclosure: drafted with AI assistance (Mistral Vibe), then
> reviewed, modified and verified by the author on a ROCK 3B board; the
> submit-error patch and the PC_DATA_AMOUNT / clock / IOMMU-compatible
> changes are Jiaxing Hu's own work (Armbian build PR #11860).
>=20
> *** BLURB HERE ***
>=20




