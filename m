Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6DA1606A335
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 02:31:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VGaU+cPg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3AEB210E68B;
	Tue,  8 Dec 2026 02:31:11 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4635B10E68B
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 02:31:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6D0E562110;
 Tue,  8 Dec 2026 02:31:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40B4F1F00936;
 Tue,  8 Dec 2026 02:31:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796697063;
 bh=V93pr2xjqzl4Wx2o1z8/uLefkazHVwIhtoVrVKoDjaY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=VGaU+cPgulo86RMxbgwpCmHXqcTFrs/oyV7q4WoMmzHHY/OCGWAwIje/NnYramE/F
 E6RjPaqpujgDO9abrWJ1QfczQaYMiM8pd8OQZ9huPv8NR15lrmzgRpGscogzQH4BYZ
 b1f3WI1fzwYLOA+vBINYPun7CKoYvl04gD6+1o6N2czrtBCdcTO5ArTQ5cBb0G7he2
 kklvAGDVugXS76XWaT1iI66teZiwJKKs0Xw7rQQoFO0mBHUBoC/MjRENglSwErhC87
 Aik30D2a1pltkBFR4Jlo07zLOwtFDrXokRePjYMRCO146GNC3UeHEuLkU+X5pA4WDX
 HOHSylrZBbdpQ==
Message-ID: <sashiko-outbox-255642@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 30/34] gpu: nova-core: vgpu: update the GSP plugin
 BME state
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
In-Reply-To: <d87751284e0ffe7ec3f2c39bc0d231a63eca1f04.1796642647.git.alkumar@nvidia.com>
References: <cover.1796642647.git.alkumar@nvidia.com>
 <d87751284e0ffe7ec3f2c39bc0d231a63eca1f04.1796642647.git.alkumar@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 02:31:00 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] gpu: nova-core: missing BAR1 readback in submit() before BAR0
  doorbell
--

commit 28a008364cdb4c066d8cb7ee7f6d02fdda3cac2c
Author: Zhi Wang <zhiw@nvidia.com>

gpu: nova-core: vgpu: update the GSP plugin BME state

This commit adds the UpdateBmeState plugin RPC message and its NVKV encoder,
and calls set_plugin_bme() to report enabled bus mastering to the GSP plugin
after initial configuration succeeds.

> diff --git a/drivers/gpu/nova-core/vgpu/commands.rs b/drivers/gpu/nova-co=
re/vgpu/commands.rs
> index 0b08eab900063..1a5cc1a35433c 100644
> --- a/drivers/gpu/nova-core/vgpu/commands.rs
> +++ b/drivers/gpu/nova-core/vgpu/commands.rs
[ ... ]
> @@ -245,3 +246,13 @@ pub(super) fn send_plugin_config(
>  ) -> Result {
>      rpc.rpc_call_nvkv(dev, RpcMessage::SetupConfigParamsAndInit, config)
>  }
> +
> +/// Update the bus-mastering state reported to the GSP plugin.
> +pub(super) fn set_plugin_bme(
> +    dev: &device::Device,
> +    rpc: &mut PluginRpc<'_, '_>,
> +    enable: bool,
> +) -> Result {
> +    let bme =3D encode_plugin_set_bme(enable)?;
> +    rpc.rpc_call_nvkv(dev, RpcMessage::UpdateBmeState, &bme)
> +}

[Severity: Medium]
Does CommBufferRegion::submit() need a BAR1 readback before
PluginRpc::rpc_call() rings the BAR0 doorbell?

set_plugin_bme() calls PluginRpc::rpc_call_nvkv() -> PluginRpc::rpc_call(),
which runs CommBufferRegion::submit() and immediately rings the BAR0 VF
doorbell.  submit() writes the payload, control.message_type, and
control.message_seq_num via posted BAR1 MMIO without a BAR1 readback.

Because BAR0 and posted BAR1 writes take separate paths, the doorbell can
wake the GSP plugin before the BAR1 writes drain to VRAM.  If the plugin
reads a stale message_seq_num, it ignores the doorbell and wait_response()
stalls for 120 seconds before failing with ETIMEDOUT.

CommBufferRegion::clear_plugin_ready() in gsp_plugin_comm.rs already reads
back message_seq_num to flush a posted BAR1 write.  Adding an
io_read!(control, .message_seq_num) at the end of CommBufferRegion::submit()
would drain prior BAR1 writes before ringing the BAR0 doorbell.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796642647.gi=
t.alkumar@nvidia.com?part=3D30
