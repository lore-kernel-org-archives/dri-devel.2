Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9F4A606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 21:03:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIIktiEk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 107F110ECB8;
	Fri,  4 Dec 2026 21:03:30 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CC5F710ECB8
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 21:03:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B9ED160A77;
 Fri,  4 Dec 2026 21:03:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 851A41F00936;
 Fri,  4 Dec 2026 21:03:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796418202;
 bh=sRO5/kQGEI0EKsLM+L+5ZUTcgqy0KntpWcvfLDzV39s=;
 h=Date:Subject:Cc:To:From:References:In-Reply-To;
 b=GIIktiEk/VJVtyqPjiH8s5Iv0yw08C8E/pL9u4o5k5v+uEwvmYPkbdlM2eXtN4mLC
 CcTyzxMCRfl3fhDwpa31+te2rZ/zqmans8B+C3FQJk77hh6Z9W7M7Rd6DlJJ/wtp0E
 7y7UD6RXCay1/gz4hLl7qhSuqRToxKf+AIAm3Iw0R+SwCTXRzLmwqPQZBVF81N3Lhl
 N0ifHnoEIJsPTKUFKwB9crKBd4IjbTgnswUUvlLBbSJsZOrWIxaPF2m2waMcoWxM4/
 VMitZmMkYDQCz4fglM7IjwW7uSCLsy749JvK8Bcrma3JdEfG1UdsWJf1OfXu56UN4Q
 NSaxONBVrif6g==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 22:03:11 +0100
Message-Id: <DNC93OIE132Q.SO7BIP559JLG@kernel.org>
Subject: Re: [PATCH v6 21/34] gpu: nova-core: vgpu: query VF assignments and
 properties
Cc: <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
 <linux-pci@vger.kernel.org>, <alex@shazbot.org>, <jgg@nvidia.com>,
 <yishaih@nvidia.com>, <skolothumtho@nvidia.com>, <kevin.tian@intel.com>,
 <airlied@gmail.com>, <simona@ffwll.ch>, <ojeda@kernel.org>,
 <alex.gaynor@gmail.com>, <boqun.feng@gmail.com>, <gary@garyguo.net>,
 <bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
 <aliceryhl@google.com>, <tmgross@umich.edu>, <markus.probst@posteo.de>,
 <jhubbard@nvidia.com>, <apopple@nvidia.com>, <joelagnelf@nvidia.com>,
 <ecourtney@nvidia.com>, <cjia@nvidia.com>, <smitra@nvidia.com>,
 <kjaju@nvidia.com>, <ankita@nvidia.com>, <aniketa@nvidia.com>,
 <kwankhede@nvidia.com>, <targupta@nvidia.com>,
 <linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <zhiw@nvidia.com>,
 <boqun@kernel.org>, <daniel.almeida@collabora.com>, <tamird@kernel.org>,
 <work@onurozkan.dev>, <jgg@ziepe.ca>, <bhelgaas@google.com>,
 <kwilczynski@kernel.org>, <dri-devel@lists.freedesktop.org>,
 <peter@colberg.org>, <xinmengs@nvidia.com>
To: "Alok Kumar" <alkumar@nvidia.com>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <cover.1796191007.git.alkumar@nvidia.com>
 <3c007bb2a13cd7120a30a03e40007b1902b4e527.1796191007.git.alkumar@nvidia.com>
In-Reply-To: <3c007bb2a13cd7120a30a03e40007b1902b4e527.1796191007.git.alkumar@nvidia.com>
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
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed Dec 2, 2026 at 9:28 AM CET, Alok Kumar wrote:
> +struct QueryAssignedVfVgpuType(Dbdf);
> +
> +impl CommandToGsp for QueryAssignedVfVgpuType {
> +    const COMMAND: GmcCommandId =3D GmcCommandId::QueryAssignedVfVgpuTyp=
e;
> +    type Command =3D u64;
> +    type Reply =3D AssignedVfVgpuType;
> +    const MAX_REPLY_SIZE: u32 =3D cv!(size_of::<AssignedVfVgpuType>());
> +    type InitError =3D Infallible;
> +
> +    fn init(&self) -> impl Init<Self::Command, Self::InitError> {
> +        u64::from(self.0.into_raw()).to_le()
> +    }
> +}
> +
> +impl MessageFromGsp for AssignedVfVgpuType {
> +    type InitError =3D Error;
> +
> +    fn read(payload: &mut MessagePayload<'_>) -> Result<Self, Self::Init=
Error> {
> +        payload.read()
> +    }
> +}
> +
> +/// Query the vGPU type assigned to a VF by its DBDF.
> +#[expect(dead_code)]
> +pub(super) fn query_assigned_vf_type(
> +    _dev: &device::Device,
> +    cmdq: &Cmdq<'_>,
> +    dbdf: Dbdf,
> +) -> Result<u32> {
> +    let reply =3D cmdq
> +        .send_gmc_command(QueryAssignedVfVgpuType(dbdf), |_| Ok(()))?
> +        .map_err(|_| EIO)?;
> +
> +    Ok(reply.vgpu_type_id)
> +}
> +
> +struct QueryVgpuProperties(u32);

Please don't use freestanding functions for this, this should instead be

	struct QueryAssignedVfVgpuType(Dbdf);

	impl QueryAssignedVfVgpuType {
	    pub(super) fn new(dbdf: Dbdf) -> Self {
	        Self(dbdf)
	    }

	    pub(super) fn send(self, cmdq: &Cmdq<'_>) -> Result<u32> {
	        let reply =3D cmdq
	            .send_gmc_command(QueryAssignedVfVgpuType(dbdf), |_| Ok(()))?
	            .map_err(|_| EIO)?;

	        Ok(reply.vgpu_type_id)
	    }
	}

Such that this can be called as

	let type_id =3D QueryAssignedVfVgpuType::new(dbdf).send(cmdq)?;

> +/// Query and decode the firmware properties of one vGPU type.
> +#[expect(dead_code)]
> +pub(super) fn query_vgpu_properties(
> +    _dev: &device::Device,
> +    cmdq: &Cmdq<'_>,
> +    type_id: u32,
> +) -> Result<KBox<VgpuProperties>> {
> +    let properties =3D cmdq
> +        .send_gmc_command(QueryVgpuProperties(type_id), |_| Ok(()))?
> +        .map_err(|_| EIO)?;
> +
> +    if properties.type_id !=3D type_id || properties.max_instance =3D=3D=
 0 {
> +        Err(EINVAL)
> +    } else {
> +        Ok(properties)
> +    }
> +}

Same here.
