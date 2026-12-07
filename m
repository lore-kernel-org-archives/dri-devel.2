Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74678606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 19:51:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oy5eLw+y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E16A910F619;
	Mon,  7 Dec 2026 19:51:18 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 71C4C10F619
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 19:51:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3788C44E2F;
 Mon,  7 Dec 2026 19:51:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41CC91F00936;
 Mon,  7 Dec 2026 19:51:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796673072;
 bh=+IoJGGDvs6cnBzeHtD2lPY/9zhFO8bCJkq0xmlSdH00=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=oy5eLw+yCJeKH88wccoetQux+EBJwqJmT86Kv8RVBRlMJziWsK+9xYLIOQQCwPe/l
 K4dD1cINBbNkhvQ9XiOBRgE35i+zjFdHT3Xbp2vatSMy1lSGIsecVUp176UemmPUpG
 /ebib5Lo3Q5ZM5qu6qDfOBINNapni6BD3ILUmw9PF7Ohn1iAVk5r8GHYJkXqPdhOHw
 t4AepMh8X/MaBkqKK2Go+zNqSDkeiUeUfGd8T/l+VFGSzP3HUEuxlfr+DM5DKxLvM5
 gjmu9n1za0YaM/fows7D0+ZoMmEYmHRmFTkL872vhMR+baEI3sV/5ZrYGISBB+3urs
 TXOdJ1YMApmgw==
Message-ID: <sashiko-outbox-254941@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 07/34] gpu: nova-core: vgpu: reserve the 48-VM WPR2 heap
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
In-Reply-To: <1a6a038e50554d25c0550c7ed07fe17d720c841b.1796642647.git.alkumar@nvidia.com>
References: <cover.1796642647.git.alkumar@nvidia.com>
 <1a6a038e50554d25c0550c7ed07fe17d720c841b.1796642647.git.alkumar@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:51:09 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] gpu: nova-core: bypass bindings alias in
  LibosParams::vgpu_wpr_heap_size()
--

commit 1ea9eb4843c0812d7d5a3d96fe9de527a8cc0fac
Author: Zhi Wang <zhiw@nvidia.com>

gpu: nova-core: vgpu: reserve the 48-VM WPR2 heap

This commit adds the 48-VM vGPU WPR2 heap size binding and selects it in
LibosParams::vgpu_wpr_heap_size() when more than 32 VFs are configured,
keeping the default size for 2 through 32 VFs.

> diff --git a/drivers/gpu/nova-core/gsp/fw.rs b/drivers/gpu/nova-core/gsp/=
fw.rs
> index 39cbb740b8af4..fa2600b0ebeb8 100644
> --- a/drivers/gpu/nova-core/gsp/fw.rs
> +++ b/drivers/gpu/nova-core/gsp/fw.rs
> @@ -145,8 +145,11 @@ pub(crate) fn from_chipset(chipset: Chipset) -> &'st=
atic LibosParams {
>      }
> =20
>      /// Returns the WPR heap size to reserve when vGPU is enabled.
> -    pub(crate) fn vgpu_wpr_heap_size() -> u64 {
> -        u64::from(bindings::GSP_FW_HEAP_SIZE_VGPU_DEFAULT)
> +    pub(crate) fn vgpu_wpr_heap_size(total_vfs: u16) -> u64 {
> +        u64::from(match total_vfs {
> +            2..=3D32 =3D> bindings::GSP_FW_HEAP_SIZE_VGPU_DEFAULT,
> +            _ =3D> r000_00::GSP_FW_HEAP_SIZE_VGPU_48VMS,
> +        })
>      }

[Severity: Low]
Should this use bindings::GSP_FW_HEAP_SIZE_VGPU_48VMS instead of referencing
r000_00 directly?  gsp/fw.rs aliases r000_00 as bindings so that firmware
version updates only need to change that single import, and the arm right
above uses bindings::GSP_FW_HEAP_SIZE_VGPU_DEFAULT.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796642647.gi=
t.alkumar@nvidia.com?part=3D7
