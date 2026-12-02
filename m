Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49CD5606A32A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 03:01:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hquQjH8E
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AEE7F10E1F1;
	Wed,  2 Dec 2026 03:01:11 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0307810E1F1
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 03:01:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B8CE740787;
 Wed,  2 Dec 2026 03:01:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 445841F00893;
 Wed,  2 Dec 2026 03:01:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796180465;
 bh=nOQhYsOo8wtbNOOZLxrHJlq4bou5mLzC6rSvcb//5HA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=hquQjH8EPwnvF80J5ZFnrAfXH60NsYHPebDCN4DlUAGXoMBxgfimYaZqmgjYJvlVZ
 rqpN5WA/OIWoIEP0jnODQv4fH5FX/8bOc3bOJ3hiVo/DA+4hZ9APi4gWass5N0Ry06
 sZ5oFT6EZSQKfcApeCgZWxLt5dQhm1ypM+GqD0rV5myPm3DAwzfXB3ILcMfDvLQFBt
 AoB90HV/wO3cX8QwKcBwdWCnTJU36Vv8An2GzO8USjUdlbxEhgbEVUQ02fcXA7jpdW
 cvcDdn0JXqVvZJ6NS5wxL6J9gmnWfoRDuRA/5vYi4ZTynr5Q/WeIjqqFsX9a0KSbGl
 tLqARA+DkOfAQ==
Message-ID: <sashiko-outbox-244740@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2] gpu: nova-core: gsp: add RM alloc/control/free
 RPCs and client/device API
To: =?utf-8?b?QWd1c3TDrW4gUGVyZWlyYQ==?= <agustin.pereira.ro@gmail.com>,
 "Danilo
 Krummrich" <dakr@kernel.org>, "Alexandre Courbot" <acourbot@nvidia.com>
Cc: "David Airlie" <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>,
 "Miguel Ojeda" <ojeda@kernel.org>, nova-gpu@lists.linux.dev,
 dri-devel@lists.freedesktop.org, gary@garyguo.net
In-Reply-To: <20261202025028.43497-2-agustin.pereira.ro@gmail.com>
References: <20261202025028.43497-1-agustin.pereira.ro@gmail.com>
 <20261202025028.43497-2-agustin.pereira.ro@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 03:01:04 +0000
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] gpu: nova-core: gsp: alloc_object() does not tie RmObject to
  parent lifetime
- [Low] gpu: nova-core: gsp: unaligned buffer in
  rm_control_roundtrip_and_error()
--

commit 3fa3eea017ee1413da688a66f0c79d30aaad55dc
Author: Agust=C3=ADn Pereira <agustin.pereira.ro@gmail.com>

gpu: nova-core: gsp: add RM alloc/control/free RPCs and client/device API

This commit implements the GSP-RM object allocation, control, and free RPC
commands along with RAII handle wrappers for RM clients, devices,
subdevices, and child objects.

> diff --git a/drivers/gpu/nova-core/gsp/rm.rs b/drivers/gpu/nova-core/gsp/=
rm.rs
> new file mode 100644
> index 0000000000000..29bddfb699de8
> --- /dev/null
> +++ b/drivers/gpu/nova-core/gsp/rm.rs
> @@ -0,0 +1,640 @@

[ ... ]

> +    /// Allocates an arbitrary RM child object under `parent` using type=
d parameters `P`.
> +    #[expect(dead_code)]
> +    pub(crate) fn alloc_object<P: AsBytes + FromBytes>(
> +        &self,
> +        parent: RmHandle,
> +        object: RmHandle,
> +        class: u32,
> +        params: &P,
> +    ) -> Result<RmObject<'_, 'gsp>> {
> +        self.cmdq.send_command(RmAlloc::new(
> +            self.handle.raw(),
> +            parent.raw(),
> +            object.raw(),
> +            class,
> +            params,
> +        ))?;
> +
> +        Ok(RmObject {
> +            cmdq: self.cmdq,
> +            client_handle: self.handle,
> +            handle: object,
> +        })
> +    }

[Severity: Low]
Can an RmObject returned by RmClient::alloc_object() outlive its parent
RmDevice, RmSubdevice, or RmObject?

Unlike RmClient::alloc_device() and RmDevice::alloc_subdevice(),
alloc_object() takes parent by value as a Copy RmHandle and ties the
returned RmObject's lifetime only to &self (the RmClient).  If the parent
object is dropped first, GSP-RM frees the child in its resource database,
and later RmObject::control() or Drop::drop() calls on the surviving
RmObject will operate on an already-freed handle.

[ ... ]

> +        // Simulate a non-zero NV_STATUS error in reply header (`NV_ERR_=
NO_MEMORY`).
> +        let mut err_hdr_bytes =3D [0u8; size_of::<GspRmControlHeader>()];
> +        err_hdr_bytes.copy_from_slice(hdr.as_bytes());
> +        // `status` is the 4th `u32` field (byte offset 12) in `rpc_gsp_=
rm_control_v03_00`.
> +        err_hdr_bytes[12..16].copy_from_slice(&0x51u32.to_le_bytes());
> +        let err_hdr =3D GspRmControlHeader::from_bytes(&err_hdr_bytes).o=
k_or(EIO)?;

[Severity: Low]
Can GspRmControlHeader::from_bytes(&err_hdr_bytes) fail spuriously with EIO
when err_hdr_bytes is not 4-byte aligned on the stack?

err_hdr_bytes is a [u8; 24] array with 1-byte alignment, whereas
GspRmControlHeader requires 4-byte alignment and FromBytes::from_bytes()
returns None when slice_ptr.is_aligned() is false:

rust/kernel/transmute.rs:FromBytes::from_bytes() {
    ...
        if bytes.len() =3D=3D size && slice_ptr.is_aligned() {
            // SAFETY: Size and alignment were just checked.
            unsafe { Some(&*slice_ptr) }
        } else {
            None
        }
}

Using GspRmControlHeader::from_bytes_copy(&err_hdr_bytes) or mutating the
aligned KBox<GspRmControlHeader> in place avoids depending on stack
alignment.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202025028.4349=
7-2-agustin.pereira.ro@gmail.com?part=3D1
