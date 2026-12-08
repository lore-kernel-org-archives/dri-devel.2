Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C11A606A330
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 02:19:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jBA00GaD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7A92410EC3B;
	Tue,  8 Dec 2026 02:19:46 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CFA7510EB03
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 02:19:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6668B4465B;
 Tue,  8 Dec 2026 02:19:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 723A21F0092B;
 Tue,  8 Dec 2026 02:19:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796696379;
 bh=da+jgFMyV3Fw15Lg684MmujsFhyey/Rka+rAyFKB8jw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=jBA00GaD6t4hXW9R0CC/6VzTqsbI6gqopjAssjrHXo0UDdthLv5ANNCwMByliKb2a
 OIdofO9ureoDnXOp8YoNuMEqh/UE8J1S9Abzb/RtLCTX4pVDIzoJIMmGdU8rw56f5Y
 VFectAilcJJWyvqGKYilR7N41OYHHMywNYYilnYT+7rq9MO58xOftR8EBe74pDxamv
 xNuxG2idCMff2annLMY59JvHQbnONr1KOFjINB1Bf1XYAS8yJE9j9GlQrKXQpc9vmH
 9LrU3klyaGyQTRd3eNVGwLAIAtI9IFfmY4yt84Dg0m+9c5GTc06lXbd0Cp+bkhjf1C
 VQiXc7kSQJ8qQ==
Message-ID: <sashiko-outbox-255602@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 29/34] gpu: nova-core: vgpu: send GSP plugin
 configuration parameters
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
In-Reply-To: <592f60fdf24cc2c1097ffa0b1065f1466cd89d19.1796642647.git.alkumar@nvidia.com>
References: <cover.1796642647.git.alkumar@nvidia.com>
 <592f60fdf24cc2c1097ffa0b1065f1466cd89d19.1796642647.git.alkumar@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 02:19:37 +0000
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
- [High] gpu: nova-core: missing BAR1 readback before BAR0 doorbell in
  rpc_call()
--

commit 0c9ca314fbfa6f9c083bef137fd1fc6175570c6d
Author: Zhi Wang <zhiw@nvidia.com>

gpu: nova-core: vgpu: send GSP plugin configuration parameters

This commit encodes vGPU plugin configuration parameters as a
word-count-prefixed NVKV stream and sends SETUP_CONFIG_PARAMS_AND_INIT
over PluginRpc during instance activation.

> diff --git a/drivers/gpu/nova-core/vgpu/gsp_plugin_rpc.rs b/drivers/gpu/n=
ova-core/vgpu/gsp_plugin_rpc.rs
> index df074c91e4ebc..6944459fc1a08 100644
> --- a/drivers/gpu/nova-core/vgpu/gsp_plugin_rpc.rs
> +++ b/drivers/gpu/nova-core/vgpu/gsp_plugin_rpc.rs

[ ... ]

> @@ -105,6 +107,21 @@ pub(super) fn rpc_call(
>          self.wait_response(dev, sequence)
>      }
> =20
> +    /// Send an NVKV stream prefixed by its word count.
> +    pub(super) fn rpc_call_nvkv(
> +        &mut self,
> +        dev: &device::Device,
> +        message_type: RpcMessage,
> +        encoded: &[u64],
> +    ) -> Result {
> +        let word_count =3D usize_as_u64(encoded.len());
> +        let mut payload =3D KVec::new();
> +        payload.extend_from_slice(&word_count.to_le_bytes(), GFP_KERNEL)=
?;
> +        payload.extend_from_slice(AsBytes::as_bytes(encoded), GFP_KERNEL=
)?;
> +
> +        self.rpc_call(dev, message_type, &payload)
> +    }

[Severity: High]
Can the GSP plugin wake on the BAR0 doorbell before the posted BAR1 writes
from rpc_call_nvkv() drain to VRAM?

rpc_call() calls CommBufferRegion::submit() and immediately rings the BAR0
doorbell via NV_VIRTUAL_FUNCTION_PRIV_DOORBELL::ring_gsp_plugin().
submit() writes CommBuffer.message and CommBuffer.control over BAR1 with no
BAR1 readback, and the BAR0 doorbell access does not flush BAR1 writes.

With arm64 support enabled in this commit (where pci_iomap uses nGnRE
mappings), firmware can observe a stale sequence number and stall
wait_response() until the 120s timeout, or read partially written NVKV
configuration bytes and fail SetupConfigParamsAndInit.

Reading back control.message_seq_num at the end of
CommBufferRegion::submit() (as CommBufferRegion::clear_plugin_ready()
already does for its BAR1 write) would flush the posted writes before the
doorbell is rung.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796642647.gi=
t.alkumar@nvidia.com?part=3D29
