Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 257A5606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 03:25:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l88OeGC9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 82E0710E70E;
	Tue,  8 Dec 2026 03:25:07 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8743110E70E
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 03:25:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2A9D2433ED;
 Tue,  8 Dec 2026 03:25:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26EB11F0092B;
 Tue,  8 Dec 2026 03:24:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796700300;
 bh=e9Ekw4QKljrbWTfAp4FyOz1PDOWM+YcncqXPnX48DOc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=l88OeGC9NM0tblupOAIHR5Icamv94A0ah2r7CCL7PyyDgEJNUH22RSj27Ag8RPWM9
 e/Vavao0HAsrPvSNixlGqRTLghvUBu3ySO3p/XzXSPvK5RnIRWgsFIjVpvXnv0+al/
 JjIKGT9ihX2ZlE0WBCfQSpFGODMPZTGCFFYUI0UqwBB5XSIquzPzPz2BIRd8Y6BP6Y
 4cYiBiUGrMAJI9b9nT5XDP57gjJhdnnmymA2OunhP5r63ePAV9q0gtPm8LZI7FNrpP
 fapN3d03MfDs1/rP088iXOLzswx8FWA+KSdVUne9wI0yy2SNDVgkIpMwjAb6ISH6fK
 MgVsRVJYYioiA==
Message-ID: <sashiko-outbox-255692@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 33/34] gpu: nova-core: vgpu: introduce SR-IOV PF APIs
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
In-Reply-To: <4f5f9de551a750c034d094ddeaee40dde69aaeb5.1796642647.git.alkumar@nvidia.com>
References: <cover.1796642647.git.alkumar@nvidia.com>
 <4f5f9de551a750c034d094ddeaee40dde69aaeb5.1796642647.git.alkumar@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 03:24:57 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] nova-core: VgpuInstance::bootload() overlaps CeUtils channel ID
- [High] gpu: nova-core: missing BAR1 readback before BAR0 doorbell in
  submit()
- [Medium] gpu: nova-core: PF-wide mutex held across VF RPC polling and
  VRAM scrubbing
--

commit c412971d18469c4dc6211f888f07afbbf1751e61
Author: Zhi Wang <zhiw@nvidia.com>

gpu: nova-core: vgpu: introduce SR-IOV PF APIs

This patch adds the NovaCoreVfApi SR-IOV PF interface for querying vGPU
availability and opening, closing, and resetting VF instances, along with
the plugin reset RPC and instance reset path.

> diff --git a/drivers/gpu/nova-core/vgpu/commands.rs b/drivers/gpu/nova-co=
re/vgpu/commands.rs
> index 9ba6bc8e7ea81..a1a2ab137980e 100644
> --- a/drivers/gpu/nova-core/vgpu/commands.rs
> +++ b/drivers/gpu/nova-core/vgpu/commands.rs

[ ... ]

> @@ -264,6 +262,14 @@ pub(super) fn set_plugin_bme(
>      rpc.rpc_call_nvkv(dev, RpcMessage::UpdateBmeState, &bme)
>  }
> =20
> +/// Reset an active GSP plugin.
> +pub(super) fn reset_plugin(
> +    dev: &device::Device<device::Bound>,
> +    rpc: &mut PluginRpc<'_, '_>,
> +) -> Result {
> +    rpc.rpc_call(dev, RpcMessage::Reset, &[])
> +}
> +

[Severity: High]
Can PluginRpc::rpc_call() ring the BAR0 doorbell before the posted BAR1
writes in CommBufferRegion::submit() reach VRAM?

CommBufferRegion::submit() writes the payload and control fields to BAR1
without a BAR1 readback, and PluginRpc::rpc_call() then rings and reads back
only the BAR0 doorbell.  Because BAR0 takes the PRIV path, that readback
does not flush posted BAR1 writes to FBHUB/L2.

If the doorbell reaches the plugin first, firmware can read stale control
fields or incomplete payload bytes, causing EIO or a 120-second timeout.  On
reset_instance(), that marks the instance failed and retains its VRAM slot
and channel IDs until device removal.

Reading back control.message_seq_num on BAR1 at the end of
CommBufferRegion::submit(), as CommBufferRegion::clear_plugin_ready() does,
would flush the posted writes before the doorbell is rung.

> diff --git a/drivers/gpu/nova-core/vgpu/instance.rs b/drivers/gpu/nova-co=
re/vgpu/instance.rs
> index 986beac40964c..0750763b055a3 100644
> --- a/drivers/gpu/nova-core/vgpu/instance.rs
> +++ b/drivers/gpu/nova-core/vgpu/instance.rs

[ ... ]

> @@ -554,11 +565,60 @@ fn create_instance(&mut self, vgpu: &VgpuManagerInn=
er<'res>, info: InstanceInfo)
> =20
>          result
>      }
> +
> +    fn reset_instance(&mut self, vgpu: &VgpuManagerInner<'res>, gfid: Gf=
id) -> Result {
> +        let instance =3D self
> +            .instances
> +            .iter_mut()
> +            .find(|instance| instance.gfid =3D=3D gfid)
> +            .ok_or(ENOENT)?;
> +        if instance.failure.is_some() || !instance.active {
> +            return Err(EBUSY);
> +        }
> +
> +        let result =3D (|| {
> +            reset_plugin(vgpu.dev, &mut instance.plugin_rpc)?;
> +            instance.ceutils.as_ref().ok_or(EINVAL)?.scrub_guest_fb(
> +                vgpu.dev,
> +                vgpu.cmdq,
> +                vgpu.bar_user,
> +                vgpu.mm,
> +                &instance.vram_slot.fbmem,
> +            )
> +        })();
> +        if let Err(error) =3D result {
> +            instance.failure =3D Some(error);
> +            instance.active =3D false;
> +        }
> +        result
> +    }
> +}

[ ... ]

>  impl VgpuManagerInner<'_> {
> -    #[expect(dead_code)]
>      fn create_instance(&self, info: InstanceInfo) -> Result {
>          self.instances.lock().create_instance(self, info)
>      }
> +
> +    fn close_instance(&self, gfid: Gfid) -> Result {
> +        self.instances.lock().destroy_instance(self, gfid)
> +    }
> +
> +    fn reset_instance(&self, gfid: Gfid) -> Result {
> +        self.instances.lock().reset_instance(self, gfid)
> +    }
>  }

[Severity: Medium]
Should the PF-wide VgpuManagerInner::instances mutex stay held across per-VF
plugin RPC polling and guest VRAM scrubbing?

reset_instance() leaves registry membership and pool layout unchanged, yet
holds self.instances across PluginRpc::wait_response() (120-second timeout)
and CeUtils::scrub_guest_fb() (5 seconds per 4 GiB chunk).  create_instance=
()
and close_instance() hold the same lock across their RPC waits and scrubs.

This serializes VF lifecycle calls on the PF and lets one stalled VF plugin
block healthy sibling VFs from opening, resetting, or closing for 120 secon=
ds
or more.

Using a per-instance lock or in-flight state transition for RPC polling and
VRAM scrubbing would allow independent VFs to make progress concurrently.

> diff --git a/drivers/gpu/nova-core/vgpu/vgpu_api.rs b/drivers/gpu/nova-co=
re/vgpu/vgpu_api.rs
> new file mode 100644
> index 0000000000000..af88407178fa2
> --- /dev/null
> +++ b/drivers/gpu/nova-core/vgpu/vgpu_api.rs

[ ... ]

> +    pub fn open_instance(&self, gfid: u32, sbdf: u32, vm_pid: u32) -> Re=
sult<VgpuTypeInfo> {

[ ... ]

> +        vgpu.create_instance(InstanceInfo::new(gfid, dbdf, &vgpu_propert=
ies, vm_pid))?;
> +
> +        Ok(VgpuTypeInfo::from(&*vgpu_properties))
> +    }

[Severity: High]
Does VgpuInstance::bootload() advertise the host CeUtils channel ID to the
vGPU plugin on every open_instance()?

open_instance() calls vgpu.create_instance() -> VgpuInstance::initialize(),
which allocates self.chids.end - 1 to host CeUtils for VRAM scrubbing.
VgpuInstance::configure_plugin() accordingly passes self.chids.len() - 1,
but VgpuInstance::bootload() still passes the full self.chids.len():

drivers/gpu/nova-core/vgpu/instance.rs:VgpuInstance::bootload() {
    ...
            num_channels: u32::try_from(self.chids.len()).map_err(|_| EOVER=
FLOW)?,
            num_plugin_channels: self.num_plugin_channels,
            channel_mapping: channel_mapping(
                fifo_engine_list,
                u32::try_from(self.chids.start).map_err(|_| EOVERFLOW)?,
            )?,
    ...
}

That overlaps the host CeUtils channel ID on every VF creation, risking a
channel conflict during plugin bootload or colliding with the host scrubber
channel used on reset and teardown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796642647.gi=
t.alkumar@nvidia.com?part=3D33
